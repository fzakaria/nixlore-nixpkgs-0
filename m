From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart.onenote_parser: init
Date: Mon, 28 Sep 2026 12:41:42 +0000
Message-ID: <567861.patch.8b0d80bbdc98@nixpkgs.nixlore.dev>
In-Reply-To: <567861@nixpkgs.nixlore.dev>
References: <567861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567861/commits/8b0d80bbdc985a61241de847fa8e74a6255e6031
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/default.nix  |  1 +
 .../onenote_parser/default.nix                | 58 +++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/onenote_parser/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index 44e83d9a4017..ee269b84b37a 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -14,6 +14,7 @@
   media_kit = callPackage ./media_kit { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
   olm = callPackage ./olm { };
+  onenote_parser = callPackage ./onenote_parser { };
   pdfium_dart = callPackage ./pdfium_dart { };
   pdfium_flutter = callPackage ./pdfium_flutter { };
   pdfrx = callPackage ./pdfrx { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/onenote_parser/default.nix b/pkgs/development/compilers/dart/package-source-builders/onenote_parser/default.nix
new file mode 100644
index 000000000000..5370ac00c2ef
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/onenote_parser/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  rustPlatform,
+  stdenvNoCC,
+  writeText,
+}:
+
+{ version, src, ... }:
+
+let
+  rustDep = rustPlatform.buildRustPackage {
+    pname = "onenote_parser-rs";
+    inherit version src;
+
+    sourceRoot = "${src.name}/${src.passthru.packageRoot}/rust";
+
+    cargoHash =
+      {
+        _0_0_1 = "sha256-bM+WAuUIWQIj7n/yqWrSRkeXsH8U3ek2jSsFvR6WWrc=";
+      }
+      .${"_" + (lib.replaceStrings [ "." ] [ "_" ] version)} or (throw ''
+        Unsupported version of pub 'onenote_parser': '${version}'
+        Please add cargoHash here. If the cargoHash
+        is the same with existing versions, add an alias here.
+      '');
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "onenote_parser";
+  inherit version src;
+  inherit (src) passthru;
+
+  setupHook = writeText "onenote_parser-setup-hook" ''
+    onenoteParserFixupHook() {
+      runtimeDependencies+=('${rustDep}')
+    }
+
+    preFixupHooks+=(onenoteParserFixupHook)
+  '';
+
+  postPatch = ''
+    cp ${(writeText "build.dart" ''
+      import 'package:hooks/hooks.dart';
+
+      void main(List<String> args) async {
+        await build(args, (input, output) async {});
+      }
+    '')} ${src.passthru.packageRoot}/hook/build.dart
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . $out
+
+    runHook postInstall
+  '';
+}
