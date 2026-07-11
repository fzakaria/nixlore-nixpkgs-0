From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dart.rive_native: init package-source-builder
Date: Sat, 11 Jul 2026 12:27:26 +0000
Message-ID: <540737.patch.1a12431333ee@nixpkgs.nixlore.dev>
In-Reply-To: <540737@nixpkgs.nixlore.dev>
References: <540737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540737/commits/1a12431333ee104b01ca1f5d2d2acd614c31e8c2
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Grok Build (xAI Grok)
---
 .../dart/package-source-builders/default.nix  |  1 +
 .../rive_native/default.nix                   | 50 +++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/compilers/dart/package-source-builders/rive_native/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index a24eae957027..d8f42eba0b8c 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -17,6 +17,7 @@
   pdfrx = callPackage ./pdfrx { };
   printing = callPackage ./printing { };
   rhttp = callPackage ./rhttp { };
+  rive_native = callPackage ./rive_native { };
   sentry_flutter = callPackage ./sentry_flutter { };
   sqlcipher_flutter_libs = callPackage ./sqlcipher_flutter_libs { };
   sqlite3 = callPackage ./sqlite3 { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/rive_native/default.nix b/pkgs/development/compilers/dart/package-source-builders/rive_native/default.nix
new file mode 100644
index 000000000000..2ab6c8d3ed78
--- /dev/null
+++ b/pkgs/development/compilers/dart/package-source-builders/rive_native/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchzip,
+}:
+
+{ version, src, ... }:
+
+let
+  # Pub version -> prebuilt artifact version (from version.txt) and hash.
+  # Artifacts: https://rive-flutter-artifacts.rive.app/rive_native_versions/<ver>/rive_native_artifacts_linux.zip
+  artifactMeta =
+    {
+      "0.1.5" = {
+        artifactVersion = "0.1.5+1";
+        hash = "sha256-83zml7i4XmW3PaTI3VY74YcBt4bnmgGguWPA3KNhEoI=";
+      };
+    }
+    .${version} or (throw ''
+      Unsupported version of pub 'rive_native': '${version}'
+      Please add artifactVersion/hash for Linux prebuilts in
+      pkgs/development/compilers/dart/package-source-builders/rive_native.
+    '');
+
+  artifacts = fetchzip {
+    url = "https://rive-flutter-artifacts.rive.app/rive_native_versions/${
+      builtins.replaceStrings [ "+" ] [ "%2B" ] artifactMeta.artifactVersion
+    }/rive_native_artifacts_linux.zip";
+    inherit (artifactMeta) hash;
+    stripRoot = false;
+  };
+in
+src.overrideAttrs (old: {
+  buildCommand = ''
+    ${old.buildCommand or ""}
+    chmod -R u+w "$out"
+    # layout expected by linux/CMakeLists.txt: linux/bin/lib/release/*.a
+    mkdir -p "$out/linux/bin"
+    cp -r ${artifacts}/. "$out/linux/bin/"
+    # Skip `dart run rive_native:setup` (network) during CMake; libs are vendored.
+    touch "$out/linux/rive_marker_linux_development"
+  '';
+
+  meta = (old.meta or { }) // {
+    description = "Rive native runtime prebuilts for Flutter (Linux)";
+    homepage = "https://pub.dev/packages/rive_native";
+    # Vendored static libraries from rive-flutter-artifacts.rive.app
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.mit;
+  };
+})
