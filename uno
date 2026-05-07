import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'screens/pantalla_acceso.dart';
import 'screens/pantalla_principal.dart';

void main() {
  runApp(const GestoHogarApp());
}

class GestoHogarApp extends StatelessWidget {
  const GestoHogarApp({super.key});

  static final GoRouter _router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const PantallaAcceso(),
      ),
      GoRoute(
        path: '/inicio',
        builder: (context, state) => const PantallaPrincipal(),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}
