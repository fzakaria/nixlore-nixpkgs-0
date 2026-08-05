From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctranslate2: rocm support
Date: Wed, 05 Aug 2026 01:19:20 +0000
Message-ID: <549361.patch.593308817efb@nixpkgs.nixlore.dev>
In-Reply-To: <549361@nixpkgs.nixlore.dev>
References: <549361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549361/commits/593308817efb5932bd5f07f0626beba2bda0edf7
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctranslate2/package.nix | 42 ++++++++++++++++++++++++-
 1 file changed, 41 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
index b74567470c41..d358e713798e 100644
--- a/pkgs/by-name/ct/ctranslate2/package.nix
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   config,
   fetchFromGitHub,
+  symlinkJoin,
   cmake,
   llvmPackages, # openmp
   withMkl ? false,
@@ -18,6 +19,10 @@
   openblas,
   withRuy ? true,
 
+  rocmSupport ? config.rocmSupport,
+  rocmPackages,
+  rocmGpuTargets ? (rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets or [ ]),
+
   # passthru tests
   libretranslate,
   wyoming-faster-whisper,
@@ -25,6 +30,25 @@
 
 let
   stdenv' = if withCUDA then cudaPackages.backendStdenv else stdenv;
+
+  rocmLibs = [
+    rocmPackages.hiprand
+    rocmPackages.hipblas
+    rocmPackages.hipcub
+    rocmPackages.rocrand
+    rocmPackages.rocblas
+    rocmPackages.rocprim
+    rocmPackages.rocthrust
+    rocmPackages.rocm-device-libs
+    rocmPackages.rocm-comgr
+    rocmPackages.rocm-runtime
+    rocmPackages.rocm-core
+  ];
+  rocmtoolkit_joined = symlinkJoin {
+    name = "rocm-merged";
+
+    paths = rocmLibs;
+  };
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "ctranslate2";
@@ -61,6 +85,9 @@ stdenv'.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withCUDA [
     cudaPackages.cuda_nvcc
+  ]
+  ++ lib.optionals rocmSupport [
+    rocmPackages.clr
   ];
 
   cmakeFlags = [
@@ -74,6 +101,14 @@ stdenv'.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_OPENBLAS" withOpenblas)
     (lib.cmakeBool "WITH_RUY" withRuy)
     (lib.cmakeBool "WITH_MKL" withMkl)
+    (lib.cmakeBool "WITH_HIP" rocmSupport)
+  ]
+  ++ lib.optionals rocmSupport [
+    (lib.cmakeBool "CMAKE_SKIP_RPATH" true)
+    (lib.cmakeFeature "CMAKE_C_COMPILER" "amdclang")
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "amdclang++")
+    (lib.cmakeFeature "CMAKE_HIP_ARCHITECTURES" (builtins.concatStringsSep ";" rocmGpuTargets))
+    (lib.cmakeFeature "GPU_TARGETS" (builtins.concatStringsSep ";" rocmGpuTargets))
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     (lib.cmakeBool "WITH_ACCELERATE" true)
@@ -82,6 +117,10 @@ stdenv'.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_CPU_DISPATCH" false)
   ];
 
+  env = lib.optionalAttrs rocmSupport {
+    ROCM_PATH = lib.optionalString rocmSupport rocmtoolkit_joined;
+  };
+
   buildInputs =
     lib.optionals withMkl [
       mkl
@@ -95,6 +134,7 @@ stdenv'.mkDerivation (finalAttrs: {
     ++ lib.optionals (withCUDA && withCuDNN) [
       cudaPackages.cudnn
     ]
+    ++ lib.optionals rocmSupport rocmLibs
     ++ lib.optionals withOneDNN [
       onednn
     ]
@@ -122,6 +162,6 @@ stdenv'.mkDerivation (finalAttrs: {
       hexa
       misuzu
     ];
-    broken = !(withCuDNN -> withCUDA);
+    broken = !(withCuDNN -> withCUDA) || withCUDA && rocmSupport;
   };
 })
