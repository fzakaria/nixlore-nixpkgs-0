From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] saber: meta.platforms add darwin
Date: Sun, 16 Aug 2026 13:03:39 +0000
Message-ID: <553314.patch.3336c3bb8c1f@nixpkgs.nixlore.dev>
In-Reply-To: <553314@nixpkgs.nixlore.dev>
References: <553314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553314/commits/3336c3bb8c1f8e60faf32fc9fbf81dc144471e30
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saber/package.nix             | 16 ++--
 .../pdfium_dart/build-darwin.dart             | 74 +++++++++++++++++++
 .../pdfium_dart/default.nix                   | 18 ++++-
 3 files changed, 99 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/pdfium_dart/build-darwin.dart

diff --git a/pkgs/by-name/sa/saber/package.nix b/pkgs/by-name/sa/saber/package.nix
index 975a24e829fe..986ecf29d317 100644
--- a/pkgs/by-name/sa/saber/package.nix
+++ b/pkgs/by-name/sa/saber/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   flutter344,
   fetchFromGitHub,
   gst_all_1,
@@ -41,9 +42,9 @@ flutter344.buildFlutterApplication {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     libunwind
@@ -61,16 +62,20 @@ flutter344.buildFlutterApplication {
 
   flutterBuildFlags = [ "--dart-define=DIRTY=false" ];
 
-  env.ZLIB_ROOT = zlib-root;
+  # PDF rendering bundles its own zlib; the env var only matters on Linux
+  # where libpdfrx is linked against the system copy.
+  env = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    ZLIB_ROOT = zlib-root;
+  };
 
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     install -Dm0644 flatpak/com.adilhanney.saber.desktop $out/share/applications/saber.desktop
     install -Dm0644 assets/icon/icon.svg $out/share/icons/hicolor/scalable/apps/com.adilhanney.saber.svg
     install -Dm0644 flatpak/com.adilhanney.saber.metainfo.xml -t $out/share/metainfo
   '';
 
   # Remove libpdfrx.so's reference to the /build/ directory
-  preFixup = ''
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" $out/app/saber/lib/lib*.so
   '';
 
@@ -112,6 +117,7 @@ flutter344.buildFlutterApplication {
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
     platforms = [
+      "aarch64-darwin"
       "aarch64-linux"
       "x86_64-linux"
     ];
diff --git a/pkgs/development/compilers/dart/package-source-builders/pdfium_dart/build-darwin.dart b/pkgs/development/compilers/dart/package-source-builders/pdfium_dart/build-darwin.dart
new file mode 100644
index 000000000000..fb3f7a7784e4
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/pdfium_dart/build-darwin.dart
@@ -0,0 +1,74 @@
+import 'dart:io';
+
+import 'package:code_assets/code_assets.dart';
+import 'package:hooks/hooks.dart';
+
+const _assetName = 'libpdfium';
+// pdfium-binaries ships the library under lib/ on both platforms; only the
+// shared-library suffix differs.
+const _linuxPdfium = '@pdfium-binaries@/lib/libpdfium.so';
+const _macosPdfium = '@pdfium-binaries@/lib/libpdfium.dylib';
+
+void main(List<String> args) async {
+  await build(args, (input, output) async {
+    if (!input.config.buildCodeAssets) return;
+    if (input.config.code.targetOS == OS.iOS) return;
+
+    final target = _PdfiumTarget.fromCodeConfig(input.config.code);
+    final outputFile = input.outputDirectory.resolve(target.libraryFileName);
+
+    if (target.targetOS == OS.linux || target.targetOS == OS.macOS) {
+      final pdfiumPath = target.targetOS == OS.linux
+          ? _linuxPdfium
+          : _macosPdfium;
+      final source = File(pdfiumPath);
+      if (!await source.exists()) {
+        throw Exception('nixpkgs PDFium library not found at $pdfiumPath');
+      }
+      await File.fromUri(outputFile).parent.create(recursive: true);
+      await File.fromUri(outputFile).writeAsBytes(await source.readAsBytes());
+    } else {
+      throw UnsupportedError(
+        'pdfium_dart is patched for linux/macos offline builds in nixpkgs',
+      );
+    }
+
+    output.assets.code.add(
+      CodeAsset(
+        package: input.packageName,
+        name: _assetName,
+        linkMode: DynamicLoadingBundled(),
+        file: outputFile,
+      ),
+    );
+  });
+}
+
+final class _PdfiumTarget {
+  const _PdfiumTarget({required this.targetOS, required this.libraryFileName});
+
+  final OS targetOS;
+  final String libraryFileName;
+
+  static _PdfiumTarget fromCodeConfig(CodeConfig config) {
+    return switch (config.targetOS) {
+      OS.linux => const _PdfiumTarget(
+        targetOS: OS.linux,
+        libraryFileName: 'libpdfium.so',
+      ),
+      OS.android => const _PdfiumTarget(
+        targetOS: OS.android,
+        libraryFileName: 'libpdfium.so',
+      ),
+      OS.windows => const _PdfiumTarget(
+        targetOS: OS.windows,
+        libraryFileName: 'pdfium.dll',
+      ),
+      OS.macOS => const _PdfiumTarget(
+        targetOS: OS.macOS,
+        libraryFileName: 'libpdfium.dylib',
+      ),
+      _ => throw UnsupportedError('Unsupported PDFium platform'),
+    };
+  }
+}
diff --git a/pkgs/development/compilers/dart/package-source-builders/pdfium_dart/default.nix b/pkgs/development/compilers/dart/package-source-builders/pdfium_dart/default.nix
index d8682577748a..c611d25b26ea 100644
--- a/pkgs/development/compilers/dart/package-source-builders/pdfium_dart/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/pdfium_dart/default.nix
@@ -11,10 +11,20 @@ stdenv.mkDerivation {
   inherit version src;
   inherit (src) passthru;
 
-  postPatch = lib.optionalString (lib.versionAtLeast version "0.2.0") ''
-    substitute ${./build.dart} hook/build.dart \
-      --replace-fail "@pdfium-binaries@" "${pdfium-binaries}"
-  '';
+  # The darwin variant also serves OS.macOS from libpdfium.dylib; the linux
+  # variant stays byte-identical to the one already in nixpkgs so linux
+  # derivations keep their old hashes.
+  postPatch =
+    if stdenv.hostPlatform.isDarwin then
+      lib.optionalString (lib.versionAtLeast version "0.2.0") ''
+        substitute ${./build-darwin.dart} hook/build.dart \
+          --replace-fail "@pdfium-binaries@" "${pdfium-binaries}"
+      ''
+    else
+      lib.optionalString (lib.versionAtLeast version "0.2.0") ''
+        substitute ${./build.dart} hook/build.dart \
+          --replace-fail "@pdfium-binaries@" "${pdfium-binaries}"
+      '';
 
   installPhase = ''
     runHook preInstall
