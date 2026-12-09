From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.cvxopt: cleanup, fix CUDA build
Date: Wed, 09 Dec 2026 16:43:01 +0000
Message-ID: <599916.patch.89e29222de8c@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/89e29222de8c38e50e7c800fe79ac1d4d8e6fc24
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cvxopt/default.nix         | 50 +++++++++++++------
 1 file changed, 35 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
index 19d629fe3c36..7e4176d11644 100644
--- a/pkgs/development/python-modules/cvxopt/default.nix
+++ b/pkgs/development/python-modules/cvxopt/default.nix
@@ -1,46 +1,65 @@
 {
   lib,
+  stdenv,
+  config,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+
+  # build-system
   setuptools,
-  isPyPy,
+  setuptools-scm,
+
+  # dependencies
   blas,
   lapack,
-  setuptools-scm,
+
+  # env
   suitesparse,
+
+  # tests
   unittestCheckHook,
+
   glpk ? null,
   gsl ? null,
   fftw ? null,
   withGlpk ? true,
   withGsl ? true,
   withFftw ? true,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
 }:
 
 assert (!blas.isILP64) && (!lapack.isILP64);
+let
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+in
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
   pname = "cvxopt";
   version = "1.3.3";
   pyproject = true;
 
-  disabled = isPyPy; # hangs at [translation:info]
-
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-gFnO9B8fEVyHvJt1/sn4bblefwr88DpS1hm6Qz5EO8s=";
+  src = fetchFromGitHub {
+    owner = "cvxopt";
+    repo = "cvxopt";
+    tag = finalAttrs.version;
+    hash = "sha256-DVyveUNn4ID7RXHwnfvfGu+25vHu7bLQQHHXN2NrVDw=";
   };
 
-  buildInputs = [
-    blas
-    lapack
-  ];
-
   build-system = [
     setuptools
     setuptools-scm
   ];
 
+  buildInputs = [
+    blas
+    lapack
+  ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart # driver_types.h
+    cudaPackages.libcublas # cublas_v2.h
+  ];
+
   # similar to Gsl, glpk, fftw there is also a dsdp interface
   # but dsdp is not yet packaged in nixpkgs
   env = {
@@ -75,8 +94,9 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "cvxopt" ];
 
   meta = {
-    homepage = "https://cvxopt.org/";
     description = "Python Software for Convex Optimization";
+    homepage = "https://cvxopt.org/";
+    changelog = "https://github.com/cvxopt/cvxopt/releases/tag/${finalAttrs.src.tag}";
     longDescription = ''
       CVXOPT is a free software package for convex optimization based on the
       Python programming language. It can be used with the interactive
