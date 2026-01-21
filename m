From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.glymur: 0.13.6 -> 0.14.4
Date: Wed, 21 Jan 2026 15:58:33 +0000
Message-ID: <482331.patch.50a30fb1ef13@nixpkgs.nixlore.dev>
In-Reply-To: <482331@nixpkgs.nixlore.dev>
References: <482331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482331/commits/50a30fb1ef1315328f09248815471eebc9c49665
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/quintusdias/glymur/compare/v0.13.6...v0.14.4

Changelog: https://github.com/quintusdias/glymur/blob/refs/tags/v0.14.4/CHANGES.txt
---
 .../python-modules/glymur/default.nix         | 47 ++++++++++---------
 1 file changed, 26 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/glymur/default.nix b/pkgs/development/python-modules/glymur/default.nix
index 10dac7a8050a..8014d12938aa 100644
--- a/pkgs/development/python-modules/glymur/default.nix
+++ b/pkgs/development/python-modules/glymur/default.nix
@@ -3,37 +3,39 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
-  glibc,
+  replaceVars,
+  openjpeg,
   libtiff,
+  glibc,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   lxml,
   numpy,
-  openjpeg,
+  pillow,
+
+  # tests
+  addBinToPathHook,
   pytestCheckHook,
   scikit-image,
-  setuptools,
-  replaceVars,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "glymur";
-  version = "0.13.6";
+  version = "0.14.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "quintusdias";
     repo = "glymur";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tIvDhlFPpDxC3CgBDT0RN9MM8ycY+J1hjcLXzx14Zhs=";
+    hash = "sha256-9CvsknpvBIHe2HEqwN43RRhRxh8D0eHQ/T9W3/eVJlQ=";
   };
 
   patches = [
-    # Numpy 2.x compatibility, https://github.com/quintusdias/glymur/pull/675
-    (fetchpatch {
-      name = "numpy2-compat.patch";
-      url = "https://github.com/quintusdias/glymur/commit/89b159299035ebb05776c3b90278f410ca6dba64.patch";
-      hash = "sha256-C/Q5WZmW5YtN3U8fxKljfqwKHtFLfR2LQ69Tj8SuIWg=";
-    })
     (replaceVars ./set-lib-paths.patch {
       openjp2_lib = "${lib.getLib openjpeg}/lib/libopenjp2${stdenv.hostPlatform.extensions.sharedLibrary}";
       tiff_lib = "${lib.getLib libtiff}/lib/libtiff${stdenv.hostPlatform.extensions.sharedLibrary}";
@@ -41,28 +43,31 @@ buildPythonPackage (finalAttrs: {
   ];
 
   postPatch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    substituteInPlace glymur/lib/tiff.py \
-        --replace-fail "glymur_config('c')" "ctypes.CDLL('${lib.getLib glibc}/lib/libc.so.6')"
+    substituteInPlace glymur/lib/_tiff.py \
+        --replace-fail \
+          'glymur_config("c")' \
+          'ctypes.CDLL("${lib.getLib glibc}/lib/libc.so.6")'
   '';
 
   __propagatedImpureHostDeps = lib.optional stdenv.hostPlatform.isDarwin "/usr/lib/libc.dylib";
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     lxml
     numpy
+    pillow
   ];
 
   nativeCheckInputs = [
+    addBinToPathHook
     pytestCheckHook
     scikit-image
   ];
 
-  preCheck = ''
-    export PATH="$out/bin:$PATH"
-  '';
-
   disabledTestPaths = [
     # this test involves glymur's different ways of finding the openjpeg path on
     # fsh systems by reading an .rc file and such, and is obviated by the patch
@@ -74,7 +79,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Tools for accessing JPEG2000 files";
     homepage = "https://github.com/quintusdias/glymur";
-    changelog = "https://github.com/quintusdias/glymur/blob/${finalAttrs.src.rev}/CHANGES.txt";
+    changelog = "https://github.com/quintusdias/glymur/blob/${finalAttrs.src.tag}/CHANGES.txt";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tomasajt ];
   };
