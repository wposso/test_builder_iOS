import 'package:flutter/material.dart';

import '../models/user_model.dart';

class LoginController extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;
  bool isLoading = false;
  String? errorMessage;
  UserModel? authenticatedUser;

  static final RegExp _emailPattern = RegExp(
    r'^[\w.\-]+@([\w\-]+\.)+[\w\-]{2,4}$',
  );

  void toggleObscurePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  String? validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'Ingresa tu correo electrónico';
    }
    if (!_emailPattern.hasMatch(email)) {
      return 'Ingresa un correo válido';
    }
    return null;
  }

  String? validatePassword(String? value) {
    final password = value ?? '';
    if (password.isEmpty) {
      return 'Ingresa tu contraseña';
    }
    if (password.length < 6) {
      return 'Debe tener al menos 6 caracteres';
    }
    return null;
  }

  Future<bool> submit() async {
    errorMessage = null;
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) {
      return false;
    }

    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 900));

    final email = emailController.text.trim();
    final password = passwordController.text;
    final success = password.length >= 6 && _emailPattern.hasMatch(email);

    if (success) {
      authenticatedUser = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        fullName: email.split('@').first,
      );
    } else {
      errorMessage = 'No pudimos validar tus credenciales';
    }

    isLoading = false;
    notifyListeners();
    return success;
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
