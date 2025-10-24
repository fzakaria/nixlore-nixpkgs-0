From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.petsc4py: custom petsc4py install prefix
Date: Fri, 24 Oct 2025 07:27:09 +0000
Message-ID: <455149.patch.d81e7d62371a@nixpkgs.nixlore.dev>
In-Reply-To: <455149@nixpkgs.nixlore.dev>
References: <455149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455149/commits/d81e7d62371a88deeeeb23c8fbcf94e6f8e84ead
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-petsc4py-install-prefix.patch      | 39 +++++++++++++++++++
 .../petsc/fix-petsc4py-install-prefix.patch   | 22 -----------
 pkgs/by-name/pe/petsc/package.nix             |  9 +++--
 3 files changed, 44 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/pe/petsc/custom-petsc4py-install-prefix.patch
 delete mode 100644 pkgs/by-name/pe/petsc/fix-petsc4py-install-prefix.patch

diff --git a/pkgs/by-name/pe/petsc/custom-petsc4py-install-prefix.patch b/pkgs/by-name/pe/petsc/custom-petsc4py-install-prefix.patch
new file mode 100644
index 000000000000..7963555ea8c6
--- /dev/null
+++ b/pkgs/by-name/pe/petsc/custom-petsc4py-install-prefix.patch
@@ -0,0 +1,39 @@
+commit 238b98e5d1d52417a0234741d60f2c677a792cd8
+Author: qbisi <qbisicwate@gmail.com>
+Date:   Fri Oct 24 14:36:29 2025 +0800
+
+    configure: allow custom petsc4py install prefix
+
+diff --git a/config/BuildSystem/config/packages/petsc4py.py b/config/BuildSystem/config/packages/petsc4py.py
+index 5df2c8ddd42..b77a597d2e8 100644
+--- a/config/BuildSystem/config/packages/petsc4py.py
++++ b/config/BuildSystem/config/packages/petsc4py.py
+@@ -16,6 +16,7 @@ class Configure(config.package.Package):
+     import nargs
+     help.addArgument('PETSc', '-with-petsc4py=<bool>', nargs.ArgBool(None, False, 'Build PETSc Python bindings (petsc4py)'))
+     help.addArgument('PETSc', '-with-petsc4py-test-np=<np>',nargs.ArgInt(None, None, min=1, help='Number of processes to use for petsc4py tests'))
++    help.addArgument('PETSc', '-with-petsc4py-install-prefix=<dir>',nargs.Arg(None, None, 'Install prefix of petsc4py'))
+     help.addArgument('PETSc', '-with-numpy-include=<dir>', nargs.Arg(None, None, 'Path to numpy headers from numpy.get_include() (default: autodetect)'))
+     return
+ 
+@@ -37,7 +38,10 @@ class Configure(config.package.Package):
+ 
+   def Install(self):
+     import os
+-    installLibPath = os.path.join(self.installDir, 'lib')
++    if 'with-petsc4py-install-prefix' in self.argDB and self.argDB['with-petsc4py-install-prefix']:
++      installLibPath = self.argDB['with-petsc4py-install-prefix']
++    else:
++      installLibPath = os.path.join(self.installDir, 'lib')
+     if self.setCompilers.isDarwin(self.log):
+       apple = 'You may need to\n (csh/tcsh) setenv MACOSX_DEPLOYMENT_TARGET 10.X\n (sh/bash) MACOSX_DEPLOYMENT_TARGET=10.X; export MACOSX_DEPLOYMENT_TARGET\nbefore running make on PETSc'
+     else:
+@@ -70,7 +74,7 @@ class Configure(config.package.Package):
+       newdir += 'NUMPY_INCLUDE="'+numpy_include+'" '
+ 
+     self.addDefine('HAVE_PETSC4PY',1)
+-    self.addDefine('PETSC4PY_INSTALL_PATH','"'+os.path.join(self.installdir.dir,'lib')+'"')
++    self.addDefine('PETSC4PY_INSTALL_PATH','"'+installLibPath+'"')
+     self.addMakeMacro('PETSC4PY','yes')
+     self.addMakeRule('petsc4pybuild','', \
+                        ['@echo "*** Building petsc4py ***"',\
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
index 4a0837cba019..adbb7efefe03 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -118,9 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    (replaceVars ./fix-petsc4py-install-prefix.patch {
-      PYTHON_SITEPACKAGES = python3Packages.python.sitePackages;
-    })
+    ./custom-petsc4py-install-prefix.patch
   ];
 
   postPatch = ''
@@ -180,9 +178,12 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-cxx=${lib.getDev mpi}/bin/mpicxx"
     "--with-fc=${lib.getDev mpi}/bin/mpif90"
   ]
+  ++ lib.optionals pythonSupport [
+    "--with-petsc4py=1"
+    "--with-petsc4py-install-prefix=${placeholder "out"}/${python3Packages.python.sitePackages}"
+  ]
   ++ lib.optional (!debug) "--with-debugging=0"
   ++ lib.optional (!fortranSupport) "--with-fortran-bindings=0"
-  ++ lib.optional pythonSupport "--with-petsc4py=1"
   ++ lib.optional withMetis "--with-metis=1"
   ++ lib.optional withParmetis "--with-parmetis=1"
   ++ lib.optional withPtScotch "--with-ptscotch=1"
