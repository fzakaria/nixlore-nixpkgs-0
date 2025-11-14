From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tables: switch to pyproject build system
Date: Fri, 14 Nov 2025 08:46:05 +0000
Message-ID: <461507.patch.f42d05488da6@nixpkgs.nixlore.dev>
In-Reply-To: <461507@nixpkgs.nixlore.dev>
References: <461507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461507/commits/f42d05488da66722b91b605d9a91bed16b578111
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch from format = "setuptools" to pyproject = true
- Replace setupPyBuildFlags with pypaBuildFlags using --config-setting
- Add pkg-config to nativeBuildInputs
- Set HDF5_DIR environment variable
- All 6851 tests pass
---
 .../python-modules/tables/default.nix         | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/tables/default.nix b/pkgs/development/python-modules/tables/default.nix
index 62321f1d9385..650f1a403abe 100644
--- a/pkgs/development/python-modules/tables/default.nix
+++ b/pkgs/development/python-modules/tables/default.nix
@@ -14,6 +14,7 @@
   numpy,
   numexpr,
   packaging,
+  pkg-config,
   setuptools,
   sphinx,
   typing-extensions,
@@ -26,7 +27,7 @@
 buildPythonPackage rec {
   pname = "tables";
   version = "3.10.2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -51,6 +52,10 @@ buildPythonPackage rec {
     sphinx
   ];
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
   buildInputs = [
     bzip2
     c-blosc
@@ -77,17 +82,21 @@ buildPythonPackage rec {
     substituteInPlace tables/__init__.py \
       --replace-fail 'find_library("blosc2")' '"${lib.getLib c-blosc}/lib/libblosc${stdenv.hostPlatform.extensions.sharedLibrary}"'  '';
 
+  env = {
+    HDF5_DIR = lib.getDev hdf5;
+  };
+
   # Regenerate C code with Cython
   preBuild = ''
     make distclean
   '';
 
-  setupPyBuildFlags = [
-    "--hdf5=${lib.getDev hdf5}"
-    "--lzo=${lib.getDev lzo}"
-    "--bzip2=${lib.getDev bzip2}"
-    "--blosc=${lib.getDev c-blosc}"
-    "--blosc2=${lib.getDev blosc2.c-blosc2}"
+  pypaBuildFlags = [
+    "--config-setting=--build-option=--hdf5=${lib.getDev hdf5}"
+    "--config-setting=--build-option=--lzo=${lib.getDev lzo}"
+    "--config-setting=--build-option=--bzip2=${lib.getDev bzip2}"
+    "--config-setting=--build-option=--blosc=${lib.getDev c-blosc}"
+    "--config-setting=--build-option=--blosc2=${lib.getDev blosc2.c-blosc2}"
   ];
 
   nativeCheckInputs = [ pytest ];
