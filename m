From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] petsc: 3.24.6 -> 3.25.2
Date: Wed, 13 May 2026 18:17:01 +0000
Message-ID: <519873.patch.2fcb9c40eff8@nixpkgs.nixlore.dev>
In-Reply-To: <519873@nixpkgs.nixlore.dev>
References: <519873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519873/commits/2fcb9c40eff813ab6b9a56b215a9a71942a1a25b
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/petsc/petsc/-/compare/v3.24.6...v3.25.2

Changelog: https://petsc.org/release/changes/325/
---
 .../petsc/fix-petsc4py-install-prefix.patch   | 22 ---------------
 pkgs/by-name/pe/petsc/package.nix             | 28 +++++++++----------
 2 files changed, 14 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/pe/petsc/fix-petsc4py-install-prefix.patch

diff --git a/pkgs/by-name/pe/petsc/fix-petsc4py-install-prefix.patch b/pkgs/by-name/pe/petsc/fix-petsc4py-install-prefix.patch
deleted file mode 100644
index d963cc6b6cdd..000000000000
--- a/pkgs/by-name/pe/petsc/fix-petsc4py-install-prefix.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/config/BuildSystem/config/packages/petsc4py.py b/config/BuildSystem/config/packages/petsc4py.py
-index 4a58243..831aa04 100644
---- a/config/BuildSystem/config/packages/petsc4py.py
-+++ b/config/BuildSystem/config/packages/petsc4py.py
-@@ -37,7 +37,7 @@ class Configure(config.package.Package):
- 
-   def Install(self):
-     import os
--    installLibPath = os.path.join(self.installDir, 'lib')
-+    installLibPath = os.path.join(self.installDir, '@PYTHON_SITEPACKAGES@')
-     if self.setCompilers.isDarwin(self.log):
-       apple = 'You may need to\n (csh/tcsh) setenv MACOSX_DEPLOYMENT_TARGET 10.X\n (sh/bash) MACOSX_DEPLOYMENT_TARGET=10.X; export MACOSX_DEPLOYMENT_TARGET\nbefore running make on PETSc'
-     else:
-@@ -70,7 +70,7 @@ class Configure(config.package.Package):
-       newdir += 'NUMPY_INCLUDE="'+numpy_include+'" '
- 
-     self.addDefine('HAVE_PETSC4PY',1)
--    self.addDefine('PETSC4PY_INSTALL_PATH','"'+os.path.join(self.installdir.dir,'lib')+'"')
-+    self.addDefine('PETSC4PY_INSTALL_PATH','"'+installLibPath+'"')
-     self.addMakeMacro('PETSC4PY','yes')
-     self.addMakeRule('petsc4pybuild','', \
-                        ['@echo "*** Building petsc4py ***"',\
diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index c3fa2eccd233..8df93734e438 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -3,7 +3,6 @@
   newScope,
   stdenv,
   fetchzip,
-  replaceVars,
   bash,
   pkg-config,
   gfortran,
@@ -110,24 +109,24 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "petsc";
-  version = "3.24.6";
+  version = "3.25.2";
 
   src = fetchzip {
     url = "https://web.cels.anl.gov/projects/petsc/download/release-snapshots/petsc-${finalAttrs.version}.tar.gz";
-    hash = "sha256-PIW+dnIgnzQjpHqNBi4k730Bg7goO3G9zYVYoehvn7k=";
+    hash = "sha256-Q+QrOdSZO9wqdQKKVfhJzKaB3U80WdlegYtdZW7ScCg=";
   };
 
-  patches = [
-    (replaceVars ./fix-petsc4py-install-prefix.patch {
-      PYTHON_SITEPACKAGES = python3Packages.python.sitePackages;
-    })
-  ];
-
   postPatch = ''
     patchShebangs ./lib/petsc/bin
 
     substituteInPlace config/example_template.py \
       --replace-fail "/usr/bin/env bash" "${bash}/bin/bash"
+
+    substituteInPlace config/BuildSystem/config/packages/petsc4py.py \
+      --replace-fail "installLibPath = os.path.join(self.installDir, 'lib')" \
+      "installLibPath = os.path.join(self.installDir, '${python3Packages.python.sitePackages}')" \
+      --replace-fail "self.addDefine('PETSC4PY_INSTALL_PATH','\"'+os.path.join(self.installdir.dir,'lib')+'\"')" \
+      "self.addDefine('PETSC4PY_INSTALL_PATH','\"'+installLibPath+'\"')"
   '';
 
   strictDeps = true;
@@ -232,11 +231,12 @@ stdenv.mkDerivation (finalAttrs: {
   # the library is installed and available.
   doInstallCheck = true;
   installCheckTarget = "check_install";
-
-  # The PETSC4PY=no flag disables the ex100 test,
-  # which compiles C code to load Python modules for solving a math problem.
-  # This test fails on the Darwin platform but is rarely a common use case for petsc4py.
-  installCheckFlags = lib.optional stdenv.hostPlatform.isDarwin "PETSC4PY=no";
+  installCheckFlags = [
+    "-f"
+    "makefile"
+    "PETSC_DIR=${placeholder "out"}"
+    "PETSC_ARCH="
+  ];
 
   nativeInstallCheckInputs = [
     mpiCheckPhaseHook
