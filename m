From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cupy: 13.5.1 -> 13.6.0
Date: Sat, 23 Aug 2025 02:00:11 +0000
Message-ID: <436048.patch.376664bb45f0@nixpkgs.nixlore.dev>
In-Reply-To: <436048@nixpkgs.nixlore.dev>
References: <436048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436048/commits/376664bb45f0aec8c1cf6b332542d912d675bb85
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cupy/cupy/compare/v13.5.1...v13.6.0

Changelog: https://github.com/cupy/cupy/releases/tag/v13.6.0
---
 .../python-modules/cupy/default.nix           | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 719a23037325..f1527a2dd8cf 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -3,16 +3,14 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  cython_0,
+  cython,
   fastrlock,
   numpy,
-  wheel,
   pytestCheckHook,
   mock,
   setuptools,
   cudaPackages,
   addDriverRunpath,
-  pythonOlder,
   symlinkJoin,
 }:
 
@@ -58,10 +56,8 @@ let
 in
 buildPythonPackage rec {
   pname = "cupy";
-  version = "13.5.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  version = "13.6.0";
+  pyproject = true;
 
   stdenv = cudaPackages.backendStdenv;
 
@@ -69,7 +65,7 @@ buildPythonPackage rec {
     owner = "cupy";
     repo = "cupy";
     tag = "v${version}";
-    hash = "sha256-8RgyvsU3lnt6nO0J1tiLBOdYsX0jJkjPH/SpKQz4o7s=";
+    hash = "sha256-nU3VL0MSCN+mI5m7C5sKAjBSL6ybM6YAk5lJiIDY0ck=";
     fetchSubmodules = true;
   };
 
@@ -83,11 +79,14 @@ buildPythonPackage rec {
     export CUPY_NUM_NVCC_THREADS="$NIX_BUILD_CORES"
   '';
 
-  nativeBuildInputs = [
+  build-system = [
+    cython
+    fastrlock
     setuptools
-    wheel
+  ];
+
+  nativeBuildInputs = [
     addDriverRunpath
-    cython_0
     cudaPackages.cuda_nvcc
   ];
 
@@ -101,7 +100,7 @@ buildPythonPackage rec {
   NVCC = "${lib.getExe cudaPackages.cuda_nvcc}"; # FIXME: splicing/buildPackages
   CUDA_PATH = "${cudatoolkit-joined}";
 
-  propagatedBuildInputs = [
+  dependencies = [
     fastrlock
     numpy
   ];
