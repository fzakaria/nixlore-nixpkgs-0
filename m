From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] suitesparse: 7.10.0 -> 7.14.1
Date: Fri, 30 Jan 2026 01:42:38 +0000
Message-ID: <485208.patch.6ec37653bd61@nixpkgs.nixlore.dev>
In-Reply-To: <485208@nixpkgs.nixlore.dev>
References: <485208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485208/commits/6ec37653bd616f402fb733698aeefbd3b50cc8cc
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/DrTimothyAldenDavis/SuiteSparse/blob/v7.14.1/ChangeLog

Select BLAS explicitly and use the bundled METIS. Express the Accelerate
platform restriction through meta.problems.

With CUDA, CHOLMOD's installed headers and CMake configuration need the
CUDA toolkit in every consumer:

- cholmod.h defines CHOLMOD_HAS_CUDA and includes cublas_v2.h, cuda.h
  and cuda_runtime.h. Propagate the CUDA libraries from the dev output
  with cudaPropagateToOutput so that consumers find those headers.
- CHOLMODConfig.cmake and SPQRConfig.cmake call
  find_dependency(CUDAToolkit), which needs nvcc. Propagate cuda_nvcc
  so that CMake consumers find the toolkit. This fixes the FindCHOLMOD
  test of jrl-cmakemodules.

Assisted-by: Codex (GPT-6)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/su/suitesparse/package.nix | 88 +++++++++++++++++--------
 1 file changed, 62 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
index e1aa038cf786..d41c4cb1c63f 100644
--- a/pkgs/by-name/su/suitesparse/package.nix
+++ b/pkgs/by-name/su/suitesparse/package.nix
@@ -1,19 +1,23 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  gfortran,
   blas,
-  lapack,
-  metis,
+  cmake,
+  config,
+  cudaPackages,
+  enableAccelerate ? false, # Use Accelerate on Darwin
+  enableCuda ? config.cudaSupport,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  fetchFromGitHub,
   fixDarwinDylibNames,
+  gfortran,
   gmp,
+  lapack,
+  lib,
   mpfr,
-  config,
-  enableCuda ? config.cudaSupport,
-  cudaPackages,
+  ninja,
   llvmPackages,
+  pkg-config,
+  stdenv,
+  writableTmpDirAsHomeHook,
 }@inputs:
 
 let
@@ -25,7 +29,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "suitesparse";
-  version = "7.10.0";
+  version = "7.14.1";
 
   outputs = [
     "out"
@@ -37,28 +41,41 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "DrTimothyAldenDavis";
     repo = "SuiteSparse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FcEyOvt96FLwCTil4l52ug+faiRlEG+mMUvKWipMxng=";
+    hash = "sha256-YyjVIeaK1LQnv5m6xesYhRfh2bLDTZnMgXAlVmgfgLo=";
   };
 
   nativeBuildInputs = [
     cmake
+    ninja
+    pkg-config
+    # Needs to create directories as part of the build for the JIT
+    writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals effectiveStdenv.cc.isGNU [
+    # Per SuiteSparse, we can only use Fortran when it has the same compiler ID as the C/C++ compilers.
     gfortran
   ]
   ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
     fixDarwinDylibNames
-  ]
-  ++ lib.optionals enableCuda [
-    cudaPackages.cuda_nvcc
   ];
 
+  # CHOLMOD's CMake configuration calls find_dependency(CUDAToolkit).
+  propagatedNativeBuildInputs = lib.optionals enableCuda [ cudaPackages.cuda_nvcc ];
+
+  # Before CUDA 13, the runtime headers include CRT headers shipped with NVCC.
+  propagatedBuildInputs = lib.optionals (enableCuda && cudaPackages.cudaOlder "13.0") [
+    (lib.getInclude cudaPackages.cuda_nvcc)
+  ];
+
+  # CHOLMOD's public headers include cuBLAS and CUDA runtime headers.
+  cudaPropagateToOutput = lib.optionalString enableCuda "dev";
+
   # Use compatible indexing for lapack and blas used
   buildInputs =
     assert (blas.isILP64 == lapack.isILP64);
     [
       blas
       lapack
-      metis
-      (lib.getLib gfortran.cc)
       gmp
       mpfr
     ]
@@ -66,10 +83,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       llvmPackages.openmp
     ]
     ++ lib.optionals enableCuda [
-      cudaPackages.cuda_cudart
       cudaPackages.cccl
-      cudaPackages.libcublas
+      cudaPackages.cuda_cudart
       cudaPackages.cuda_nvrtc
+      cudaPackages.libcublas
     ];
 
   preConfigure = ''
@@ -77,10 +94,23 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   '';
 
   cmakeFlags = [
+    (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
+    (lib.cmakeBool "SUITESPARSE_DEMOS" false) # Demos aren't installed but could make interesting unit tests
+    (lib.cmakeBool "SUITESPARSE_USE_STRICT" true)
     (lib.cmakeBool "SUITESPARSE_USE_PYTHON" false)
+    (lib.cmakeBool "SUITESPARSE_USE_CUDA" enableCuda)
+    (lib.cmakeBool "SUITESPARSE_USE_64BIT_BLAS" blas.isILP64)
+    # The BLAS threading probes require a vendor even with explicit library paths.
+    (lib.cmakeFeature "BLA_VENDOR" (if enableAccelerate then "Apple" else "Generic"))
+    # CMake Warning at SuiteSparse_config/cmake_modules/SuiteSparsePolicy.cmake:328 (message):
+    #   Warning: Using Fortran with SuiteSparse requires that it has the same
+    #   compiler ID as the C/C++ compilers.  Use a compatible Fortran compiler, or
+    #   set SUITESPARSE_USE_FORTRAN to OFF.
+    (lib.cmakeBool "SUITESPARSE_USE_FORTRAN" effectiveStdenv.cc.isGNU)
+  ]
+  ++ lib.optionals (!enableAccelerate) [
     (lib.cmakeFeature "BLAS_LIBRARIES" "${lib.getLib blas}/lib/libblas${effectiveStdenv.hostPlatform.extensions.sharedLibrary}")
     (lib.cmakeFeature "LAPACK_LIBRARIES" "${lib.getLib lapack}/lib/liblapack${effectiveStdenv.hostPlatform.extensions.sharedLibrary}")
-    (lib.cmakeBool "SUITESPARSE_USE_64BIT_BLAS" blas.isILP64)
   ]
   ++ lib.optionals (effectiveStdenv.hostPlatform != effectiveStdenv.buildPlatform) [
     # GraphBLAS JIT builds a native helper binary (grb_jitpackage) but uses
@@ -91,12 +121,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "SUITESPARSE_CUDA_ARCHITECTURES" cudaPackages.flags.cmakeCudaArchitecturesString)
   ];
 
-  env = lib.optionalAttrs effectiveStdenv.hostPlatform.isDarwin {
-    # Ensure that there is enough space for the `fixDarwinDylibNames` hook to
-    # update the install names of the output dylibs.
-    NIX_LDFLAGS = "-headerpad_max_install_names";
-  };
-
   # CMAKE build does not automatically provide doc output, so we make it ourselves
   postInstall = ''
     # Versions of SuiteSparse < 6 had a flat structure, which most downstream
@@ -126,6 +150,15 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  # The numerical tests can be flaky depending on the hardware and require further inspection before being enabled.
+  doCheck = false;
+
+  env = lib.optionalAttrs effectiveStdenv.hostPlatform.isDarwin {
+    # Ensure that there is enough space for the `fixDarwinDylibNames` hook to
+    # update the install names of the output dylibs.
+    NIX_CFLAGS_LINK = "-headerpad_max_install_names";
+  };
+
   meta = {
     homepage = "http://faculty.cse.tamu.edu/davis/suitesparse.html";
     description = "Suite of sparse matrix algorithms";
@@ -136,5 +169,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = [ ];
     platforms = with lib.platforms; unix;
+    problems = lib.optionalAttrs (enableAccelerate && !effectiveStdenv.hostPlatform.isDarwin) {
+      broken.message = "Accelerate is only supported on Darwin.";
+    };
   };
 })
