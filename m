From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openjpeg: add version check
Date: Sun, 27 Jul 2025 21:43:13 +0000
Message-ID: <428932.patch.73115333e1a6@nixpkgs.nixlore.dev>
In-Reply-To: <428932@nixpkgs.nixlore.dev>
References: <428932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428932/commits/73115333e1a6b34856cc12b39d7f5b01323b3584
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Catch version mismatch (e.g., because of wrong source hash) with
versionCheckHook and custom versionCheckProgram
that greps from CMakeLists.txt
---
 pkgs/by-name/op/openjpeg/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
index 00feceed9031..572424d73215 100644
--- a/pkgs/by-name/op/openjpeg/package.nix
+++ b/pkgs/by-name/op/openjpeg/package.nix
@@ -3,8 +3,10 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
+  buildPackages,
   cmake,
   pkg-config,
+  versionCheckHook,
   libpng,
   libtiff,
   zlib,
@@ -91,6 +93,36 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = lib.optional (
+    lib.match "[0-9]+\\.[0-9]+\\.[0-9]+" finalAttrs.version != null
+  ) versionCheckHook;
+
+  print-openjpeg-version = buildPackages.callPackage (
+    {
+      writeShellApplication,
+      gnugrep,
+    }:
+    writeShellApplication {
+      name = "print-openjpeg-version";
+      text = ''
+        cmakeListsTxt=$1
+        majorVersion=$(grep -oP '(?<=set[(]OPENJPEG_VERSION_MAJOR )[0-9]+(?=[)])' "$cmakeListsTxt")
+        minorVersion=$(grep -oP '(?<=set[(]OPENJPEG_VERSION_MINOR )[0-9]+(?=[)])' "$cmakeListsTxt")
+        patchVersion=$(grep -oP '(?<=set[(]OPENJPEG_VERSION_BUILD )[0-9]+(?=[)])' "$cmakeListsTxt")
+        echo "$majorVersion.$minorVersion.$patchVersion"
+      '';
+      runtimeInputs = [
+        gnugrep
+      ];
+    }
+  ) { };
+
+  versionCheckProgram = lib.getExe finalAttrs.print-openjpeg-version;
+
+  versionCheckProgramArg = "/build/${finalAttrs.src.name}/CMakeLists.txt";
+
   passthru = {
     incDir = "openjpeg-${lib.versions.majorMinor finalAttrs.version}";
 
