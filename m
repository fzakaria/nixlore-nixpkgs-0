From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] openimageio: build with python by default, expose in python3Packages
Date: Sat, 08 Nov 2025 15:33:22 +0000
Message-ID: <459786.patch.2e82f2743191@nixpkgs.nixlore.dev>
In-Reply-To: <459786@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786/commits/2e82f2743191110ebdadb9a8b476f8d30e695e61
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This depends on opencolorio, which already has Python in its closure.
Add an `enablePython` param anyway in case someone needs it, since
opencolorio has a similar flag already (but `enablePython` seems a more
common name for this).
---
 pkgs/by-name/op/openimageio/package.nix | 7 +++++--
 pkgs/top-level/python-packages.nix      | 7 +++++++
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openimageio/package.nix b/pkgs/by-name/op/openimageio/package.nix
index 534c75aad4e1..9119093a1ea7 100644
--- a/pkgs/by-name/op/openimageio/package.nix
+++ b/pkgs/by-name/op/openimageio/package.nix
@@ -3,6 +3,7 @@
   boost,
   bzip2,
   cmake,
+  enablePython ? true,
   fetchFromGitHub,
   fmt,
   giflib,
@@ -17,6 +18,7 @@
   openexr,
   openjph,
   ptex,
+  python3Packages,
   robin-map,
   stdenv,
   unzip,
@@ -61,14 +63,15 @@ stdenv.mkDerivation (finalAttrs: {
     openjph
     ptex
     robin-map
-  ];
+  ]
+  ++ lib.optional enablePython python3Packages.pybind11;
 
   propagatedBuildInputs = [
     fmt
   ];
 
   cmakeFlags = [
-    "-DUSE_PYTHON=OFF"
+    (lib.cmakeBool "USE_PYTHON" enablePython)
     "-DUSE_QT=OFF"
     # GNUInstallDirs
     "-DCMAKE_INSTALL_LIBDIR=lib" # needs relative path for pkg-config
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ec00f4bb2a6..393a4395b165 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11414,6 +11414,13 @@ self: super: with self; {
 
   openidc-client = callPackage ../development/python-modules/openidc-client { };
 
+  openimageio = toPythonModule (
+    pkgs.openimageio.override {
+      enablePython = true;
+      python3Packages = self;
+    }
+  );
+
   openmm = toPythonModule (
     pkgs.openmm.override {
       python3Packages = self;
