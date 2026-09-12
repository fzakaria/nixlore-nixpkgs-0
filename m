From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.torch: move environment variables into env
Date: Sat, 12 Sep 2026 22:41:49 +0000
Message-ID: <562708.patch.d31622b28a85@nixpkgs.nixlore.dev>
In-Reply-To: <562708@nixpkgs.nixlore.dev>
References: <562708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562708/commits/d31622b28a85506c59f0c61137b5b1b5a0c865ae
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably increases readability and composability.
---
 .../python-modules/torch/source/default.nix   | 42 +++++++++----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 6338d3194b8c..9c90de4f9591 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -416,27 +416,9 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
         '#include "${lib.getInclude llvmPackages.openmp}/include/omp.h"'
   '';
 
-  # NOTE(@connorbaker): Though we do not disable Gloo or MPI when building with CUDA support, caution should be taken
-  # when using the different backends. Gloo's GPU support isn't great, and MPI and CUDA can't be used at the same time
-  # without extreme care to ensure they don't lock each other out of shared resources.
-  # For more, see https://github.com/open-mpi/ompi/issues/7733#issuecomment-629806195.
-  preConfigure =
-    lib.optionalString cudaSupport ''
-      export TORCH_CUDA_ARCH_LIST="${gpuTargetString}"
-      export CUDAToolkit_CUPTI_INCLUDE_DIR=${lib.getInclude cudaPackages.cuda_cupti}/include
-      export CUDA_cupti_LIBRARY=${lib.getLib cudaPackages.cuda_cupti}/lib/libcupti.so
-    ''
-    + lib.optionalString (cudaSupport && cudaPackages ? cudnn) ''
-      export CUDNN_INCLUDE_DIR=${lib.getLib cudnn}/include
-      export CUDNN_LIB_DIR=${lib.getLib cudnn}/lib
-    ''
-    + lib.optionalString rocmSupport ''
-      export ROCM_PATH=${rocmtoolkit_joined}
-      export ROCM_SOURCE_DIR=${rocmtoolkit_joined}
-      export PYTORCH_ROCM_ARCH="${gpuTargetString}"
-      export CMAKE_CXX_FLAGS="-I${rocmtoolkit_joined}/include"
-      python tools/amd_build/build_amd.py
-    '';
+  preConfigure = lib.optionalString rocmSupport ''
+    python tools/amd_build/build_amd.py
+  '';
 
   # Use pytorch's custom configurations
   dontUseCmakeConfigure = true;
@@ -507,6 +489,19 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   // lib.optionalAttrs vulkanSupport {
     VULKAN_SDK = shaderc.bin;
   }
+  # NOTE(@connorbaker): Though we do not disable Gloo or MPI when building with CUDA support, caution should be taken
+  # when using the different backends. Gloo's GPU support isn't great, and MPI and CUDA can't be used at the same time
+  # without extreme care to ensure they don't lock each other out of shared resources.
+  # For more, see https://github.com/open-mpi/ompi/issues/7733#issuecomment-629806195.
+  // lib.optionalAttrs cudaSupport {
+    TORCH_CUDA_ARCH_LIST = gpuTargetString;
+    CUDAToolkit_CUPTI_INCLUDE_DIR = "${lib.getInclude cudaPackages.cuda_cupti}/include";
+    CUDA_cupti_LIBRARY = "${lib.getLib cudaPackages.cuda_cupti}/lib/libcupti.so";
+  }
+  // lib.optionalAttrs (cudaSupport && cudaPackages ? cudnn) {
+    CUDNN_INCLUDE_DIR = "${lib.getLib cudnn}/include";
+    CUDNN_LIB_DIR = "${lib.getLib cudnn}/lib";
+  }
   // lib.optionalAttrs rocmSupport {
     AOTRITON_INSTALLED_PREFIX = "${rocmPackages.aotriton}";
     # Don't copy AOTriton to output, load from AOTriton package
@@ -514,6 +509,11 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # Broken HIP flag setup, fails to compile due to not finding rocthrust
     # Only supports gfx942 so let's turn it off for now
     USE_FBGEMM_GENAI = setBool false;
+
+    ROCM_PATH = rocmtoolkit_joined;
+    ROCM_SOURCE_DIR = rocmtoolkit_joined;
+    PYTORCH_ROCM_ARCH = gpuTargetString;
+    CMAKE_CXX_FLAGS = "-I${rocmtoolkit_joined}/include";
   };
 
   cmakeFlags = [
