From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dart.flutter_vodozemac: add 0.8.1 version
Date: Mon, 19 Oct 2026 12:44:58 +0000
Message-ID: <575985.patch.42d89922c793@nixpkgs.nixlore.dev>
In-Reply-To: <575985@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985/commits/42d89922c793c775bb471596b1b51870eb96ad19
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/famedly/dart-vodozemac/compare/0.7.1...0.8.1
---
 .../flutter_vodozemac/default.nix             | 33 +++++++------------
 .../nixed-lib-path_post-0.8.patch             | 22 +++++++++++++
 .../nixed-lib-path_pre-0.8.patch              | 22 +++++++++++++
 3 files changed, 55 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/nixed-lib-path_post-0.8.patch
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/nixed-lib-path_pre-0.8.patch

diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/default.nix
index d17a582f4153..01215c77888b 100644
--- a/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/default.nix
@@ -21,6 +21,7 @@ let
         _0_4_1 = "sha256-eKKrcroV2yl/FV2WmgZWFPO5MPAGz0xCvpr0fgIuGZ4=";
         _0_5_0 = "sha256-eKKrcroV2yl/FV2WmgZWFPO5MPAGz0xCvpr0fgIuGZ4=";
         _0_7_1 = "sha256-KsOyQyz9TqcmkHwuf3iA0NQU+pOOtoBVKv1AxZCjxnw=";
+        _0_8_1 = "sha256-F2p3kD0MbBaT3Mc/aKoIYP1tfX/DxHuZSY3Z8EPco0k=";
       }
       .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version)} or (throw ''
         Unsupported version of pub 'flutter_vodozemac': '${version}'
@@ -36,19 +37,6 @@ let
       set("''${target}_cargokit_lib" ${rustDep}/${rustDep.passthru.libraryPath} PARENT_SCOPE)
     endfunction()
   '';
-
-  getLibraryPath = ''
-    String _getLibraryPath() {
-      if (kIsWeb) {
-        return './';
-      }
-      try {
-        return Platform.resolvedExecutable + '/../lib/libvodozemac_bindings_dart.so';
-      } catch (_) {
-        return './';
-      }
-    }
-  '';
 in
 stdenv.mkDerivation {
   pname = "flutter_vodozemac";
@@ -58,18 +46,19 @@ stdenv.mkDerivation {
     inherit (rustDep) cargoDeps;
   };
 
+  patches =
+    [ ]
+    ++ (lib.optional (lib.versionOlder version "0.8") ./nixed-lib-path_pre-0.8.patch)
+    ++ (lib.optional (lib.versionAtLeast version "0.8") ./nixed-lib-path_post-0.8.patch);
+
+  postPatch = ''
+    cp ${fakeCargokitCmake} cargokit/cmake/cargokit.cmake
+  '';
+
   installPhase = ''
     runHook preInstall
 
-    cp -r "$src" "$out"
-    pushd $out
-      chmod +rwx cargokit/cmake/cargokit.cmake
-      cp ${fakeCargokitCmake} cargokit/cmake/cargokit.cmake
-      chmod +rw lib/flutter_vodozemac.dart
-      substituteInPlace lib/flutter_vodozemac.dart \
-        --replace-warn "libraryPath: './'" "libraryPath: _getLibraryPath()"
-      echo "${getLibraryPath}" >> lib/flutter_vodozemac.dart
-    popd
+    cp -r ./ "$out"
 
     runHook postInstall
   '';
diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/nixed-lib-path_post-0.8.patch b/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/nixed-lib-path_post-0.8.patch
new file mode 100644
index 000000000000..acda9171f5d9
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/nixed-lib-path_post-0.8.patch
@@ -0,0 +1,22 @@
+--- a/lib/flutter_vodozemac.dart
++++ b/lib/flutter_vodozemac.dart
+@@ -8,13 +8,12 @@ import 'package:vodozemac/vodozemac.dart' as vod;
+ /// The directory [init] loads the native library from when no `libraryPath`
+ /// is given.
+ String defaultLibraryPath() {
+-  if (kIsWeb || !Platform.isMacOS) return './';
+-  final parts = Platform.resolvedExecutable.split('/');
+-  final bundle = parts.lastIndexWhere((part) => part.endsWith('.app'));
+-  if (bundle == -1) return './';
+-  return Uri.directory(
+-    '${parts.sublist(0, bundle + 1).join('/')}/Contents/Frameworks',
+-  ).toString();
++  if (kIsWeb) return './';
++  try {
++    return Platform.resolvedExecutable + '/../lib/libvodozemac_bindings_dart.so';
++  } catch (_) {
++    return './';
++  }
+ }
+ 
+ Future<void> init({String wasmPath = './pkg/', String? libraryPath}) =>
diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/nixed-lib-path_pre-0.8.patch b/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/nixed-lib-path_pre-0.8.patch
new file mode 100644
index 000000000000..f9282a731877
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/flutter_vodozemac/nixed-lib-path_pre-0.8.patch
@@ -0,0 +1,22 @@
+--- a/lib/flutter_vodozemac.dart
++++ b/lib/flutter_vodozemac.dart
+@@ -5,9 +5,18 @@ import 'dart:io';
+ import 'package:flutter/foundation.dart';
+ import 'package:vodozemac/vodozemac.dart' as vod;
+ 
++String _getLibraryPath() {
++  if (kIsWeb) return './';
++  try {
++    return Platform.resolvedExecutable + '/../lib/libvodozemac_bindings_dart.so';
++  } catch (_) {
++    return './';
++  }
++}
++
+ Future<void> init({String wasmPath = './pkg/'}) => vod.init(
+       wasmPath: wasmPath,
+-      libraryPath: './',
++      libraryPath: _getLibraryPath(),
+       stem: !kIsWeb && (Platform.isIOS || Platform.isMacOS)
+           ? 'flutter_vodozemac'
+           : 'vodozemac_bindings_dart',
