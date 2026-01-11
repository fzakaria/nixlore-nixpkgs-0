From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] onnxruntime: drop rocmSupport
Date: Sun, 11 Jan 2026 23:15:58 +0000
Message-ID: <479179.patch.a63429a7942d@nixpkgs.nixlore.dev>
In-Reply-To: <479179@nixpkgs.nixlore.dev>
References: <479179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479179/commits/a63429a7942dc87f315cc7b80a70a417cf22f3b5
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/microsoft/onnxruntime/pull/25181
---
 pkgs/by-name/on/onnxruntime/package.nix | 58 +------------------------
 1 file changed, 1 insertion(+), 57 deletions(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 1e4ef640cd2a..abf2e6846d3f 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -15,7 +15,6 @@
   howard-hinnant-date,
   libpng,
   nlohmann_json,
-  perl,
   pkg-config,
   python3Packages,
   removeReferencesTo,
@@ -27,10 +26,8 @@
   pythonSupport ? true,
   cudaSupport ? config.cudaSupport,
   ncclSupport ? cudaSupport && cudaPackages.nccl.meta.available,
-  rocmSupport ? config.rocmSupport,
   withFullProtobuf ? false,
   cudaPackages ? { },
-  rocmPackages,
 }@inputs:
 
 let
@@ -155,9 +152,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals isCudaJetson [
     cudaPackages.autoAddCudaCompatRunpath
-  ]
-  ++ lib.optionals rocmSupport [
-    perl # for tools/ci_build/hipify-perl
   ];
 
   buildInputs = [
@@ -194,22 +188,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals ncclSupport [ nccl ]
   )
-  ++ lib.optionals rocmSupport [
-    rocmPackages.clr
-    rocmPackages.hipblas
-    rocmPackages.hipcub
-    rocmPackages.hipfft
-    rocmPackages.hiprand
-    rocmPackages.hipsparse
-    rocmPackages.rocblas
-    rocmPackages.rocprim
-    rocmPackages.rocrand
-    rocmPackages.rocthrust
-    rocmPackages.miopen
-    rocmPackages.rccl
-    rocmPackages.rocm-smi
-    rocmPackages.roctracer
-  ]
   ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
     (darwinMinVersionHook "13.3")
   ];
@@ -259,13 +237,8 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "onnxruntime_USE_FULL_PROTOBUF" withFullProtobuf)
     (lib.cmakeBool "onnxruntime_USE_CUDA" cudaSupport)
     (lib.cmakeBool "onnxruntime_USE_NCCL" (cudaSupport && ncclSupport))
-    (lib.cmakeBool "onnxruntime_USE_ROCM" rocmSupport)
     (lib.cmakeBool "onnxruntime_ENABLE_LTO" (!cudaSupport || cudaPackages.cudaOlder "12.8"))
   ]
-  ++ lib.optionals (effectiveStdenv.cc.isClang || rocmSupport) [
-    # Disable -Werror from COMPILE_WARNING_AS_ERROR target property
-    "--compile-no-warning-as-error"
-  ]
   ++ lib.optionals pythonSupport [
     (lib.cmakeBool "onnxruntime_ENABLE_PYTHON" true)
   ]
@@ -276,37 +249,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "onnxruntime_CUDNN_HOME" "${cudaPackages.cudnn}")
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" cudaArchitecturesString)
     (lib.cmakeFeature "onnxruntime_NVCC_THREADS" "1")
-  ]
-  ++ lib.optionals rocmSupport [
-    (lib.cmakeFeature "CMAKE_HIP_ARCHITECTURES" (
-      builtins.concatStringsSep ";" rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets
-    ))
-    (lib.cmakeFeature "onnxruntime_ROCM_HOME" "${rocmPackages.clr}")
-    # Incompatible with packaged version, far too slow to build vendored version
-    (lib.cmakeBool "onnxruntime_USE_COMPOSABLE_KERNEL" false)
-    (lib.cmakeBool "onnxruntime_USE_COMPOSABLE_KERNEL_CK_TILE" false)
   ];
 
-  env = lib.optionalAttrs rocmSupport {
-    MIOPEN_PATH = rocmPackages.miopen;
-    # HIP steps fail to find ROCm libs when not in HIPFLAGS, causing
-    # fatal error: 'rocrand/rocrand.h' file not found
-    HIPFLAGS = lib.concatMapStringsSep " " (pkg: "-I${lib.getInclude pkg}/include") [
-      rocmPackages.hipblas
-      rocmPackages.hipcub
-      rocmPackages.hiprand
-      rocmPackages.hipsparse
-      rocmPackages.rocblas
-      rocmPackages.rocprim
-      rocmPackages.rocrand
-      rocmPackages.rocthrust
-    ];
-  };
-
   doCheck =
     !(
       cudaSupport
-      || rocmSupport
       || builtins.elem effectiveStdenv.buildPlatform.system [
         # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox
         "aarch64-linux"
@@ -316,7 +263,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       ]
     );
 
-  requiredSystemFeatures = lib.optionals (cudaSupport || rocmSupport) [ "big-parallel" ];
+  requiredSystemFeatures = lib.optionals cudaSupport [ "big-parallel" ];
 
   hardeningEnable = lib.optionals (effectiveStdenv.hostPlatform.system == "loongarch64-linux") [
     "nostrictaliasing"
@@ -333,9 +280,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       "GetRuntimePath() const { return PathString(); }" \
       "GetRuntimePath() const { return PathString(\"$out/lib/\"); }"
   ''
-  + lib.optionalString rocmSupport ''
-    patchShebangs tools/ci_build/hipify-perl
-  ''
   # https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1663028691
   + lib.optionalString (effectiveStdenv.hostPlatform.system == "aarch64-linux") ''
     rm -v onnxruntime/test/optimizer/nhwc_transformer_test.cc
