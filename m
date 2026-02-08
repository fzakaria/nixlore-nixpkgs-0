From: "Larry May" <192939+mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: migrate to cmake build
Date: Sun, 08 Feb 2026 23:34:06 +0000
Message-ID: <488524.patch.dea107b8bad1@nixpkgs.nixlore.dev>
In-Reply-To: <488524@nixpkgs.nixlore.dev>
References: <488524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488524/commits/dea107b8bad1d7b41d91916273ba8ace3d6cd7dc
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/suitesparse/default.nix      | 85 ++++++-------------
 1 file changed, 28 insertions(+), 57 deletions(-)

diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
index d9ae4221d718..e7fb471c783d 100644
--- a/pkgs/development/libraries/science/math/suitesparse/default.nix
+++ b/pkgs/development/libraries/science/math/suitesparse/default.nix
@@ -1,18 +1,20 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gfortran,
-  blas,
-  lapack,
-  metis,
-  fixDarwinDylibNames,
-  gmp,
-  mpfr,
-  config,
-  enableCuda ? config.cudaSupport,
-  cudaPackages,
-  openmp ? null,
+{ blas
+, cmake
+, config
+, cudaPackages
+, enableCuda ? config.cudaSupport
+, fetchFromGitHub
+, fixDarwinDylibNames
+, gfortran
+, gmp
+, lapack
+, lib
+, metis
+, mpfr
+, ninja
+, openmp ? null
+, stdenv
+,
 }@inputs:
 
 let
@@ -21,7 +23,7 @@ let
 in
 effectiveStdenv.mkDerivation rec {
   pname = "suitesparse";
-  version = "5.13.0";
+  version = "7.12.1";
 
   outputs = [
     "out"
@@ -33,10 +35,12 @@ effectiveStdenv.mkDerivation rec {
     owner = "DrTimothyAldenDavis";
     repo = "SuiteSparse";
     rev = "v${version}";
-    sha256 = "sha256-Anen1YtXsSPhk8DpA4JtADIz9m8oXFl9umlkb4iImf8=";
+    sha256 = "sha256-6EMPEH5dcNT1qtuSlzR26RhpfN7MbYJdSKcrsQ0Pzow=";
   };
 
   nativeBuildInputs = [
+    cmake
+    ninja
   ]
   ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
     fixDarwinDylibNames
@@ -45,6 +49,11 @@ effectiveStdenv.mkDerivation rec {
     cudaPackages.cuda_nvcc
   ];
 
+  preConfigure = ''
+    export GRAPHBLAS_CACHE_PATH=$(mktemp -d)
+    mkdir -p $doc
+  '';
+
   # Use compatible indexing for lapack and blas used
   buildInputs =
     assert (blas.isILP64 == lapack.isILP64);
@@ -65,46 +74,8 @@ effectiveStdenv.mkDerivation rec {
       cudaPackages.libcublas
     ];
 
-  preConfigure = ''
-    # Mongoose and GraphBLAS are packaged separately
-    sed -i "Makefile" -e '/GraphBLAS\|Mongoose/d'
-  '';
-
-  makeFlags = [
-    "INSTALL=${placeholder "out"}"
-    "INSTALL_INCLUDE=${placeholder "dev"}/include"
-    "JOBS=$(NIX_BUILD_CORES)"
-    "MY_METIS_LIB=-lmetis"
-  ]
-  ++ lib.optionals blas.isILP64 [
-    "CFLAGS=-DBLAS64"
-  ]
-  ++ lib.optionals enableCuda [
-    "CUDA_PATH=${lib.getBin cudaPackages.cuda_nvcc}"
-    "CUDART_LIB=${lib.getLib cudaPackages.cuda_cudart}/lib/libcudart.so"
-    "CUBLAS_LIB=${lib.getLib cudaPackages.libcublas}/lib/libcublas.so"
-  ]
-  ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
-    # Unless these are set, the build will attempt to use `Accelerate` on darwin, see:
-    # https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/v5.13.0/SuiteSparse_config/SuiteSparse_config.mk#L368
-    "BLAS=-lblas"
-    "LAPACK=-llapack"
-  ];
-
-  env = {
-    # in GCC14 these two warnings were promoted to error
-    # let's make them warnings again to fix the build failure
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types";
-  }
-  // lib.optionalAttrs effectiveStdenv.hostPlatform.isDarwin {
-    # Ensure that there is enough space for the `fixDarwinDylibNames` hook to
-    # update the install names of the output dylibs.
-    NIX_LDFLAGS = "-headerpad_max_install_names";
-  };
-
-  buildFlags = [
-    # Build individual shared libraries, not demos
-    "library"
+  cmakeFlags = [
+    (lib.strings.cmakeBool "GRAPHBLAS_USE_JIT" true)
   ];
 
   meta = {
