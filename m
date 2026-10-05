From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vllm: 0.24.0 -> 0.26.0
Date: Mon, 05 Oct 2026 13:26:56 +0000
Message-ID: <570513.patch.d03212f5dc7c@nixpkgs.nixlore.dev>
In-Reply-To: <570513@nixpkgs.nixlore.dev>
References: <570513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570513/commits/d03212f5dc7cebbe938447318d0db0f6a15e2233
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vllm/default.nix           | 53 ++++++++++++-------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 461506e33f1c..4b97b478b1d2 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -16,7 +16,6 @@
   protobuf,
   pkg-config,
   openssl,
-  pyprojectVersionPatchHook,
 
   # build-system
   cmake,
@@ -118,6 +117,7 @@
   rocmSupport ? torch.rocmSupport,
   rocmPackages ? { },
   gpuTargets ? [ ],
+  emptyDevice ? false,
 }:
 
 let
@@ -161,8 +161,8 @@ let
   deepgemm = fetchFromGitHub {
     owner = "deepseek-ai";
     repo = "DeepGEMM";
-    rev = "891d57b4db1071624b5c8fa0d1e51cb317fa709f";
-    hash = "sha256-sQM8SFkcDJmzyvKl1nv+nkwWaHvvo7mOGyNot2oduJg=";
+    rev = "a6b593d2826719dcf4892609af7b84ee23aaf32a";
+    hash = "sha256-Kym2OAIBsx0mxWHY32bkifgPOzpuPgOu1d79ynHQHEs=";
     fetchSubmodules = true;
   };
 
@@ -177,8 +177,8 @@ let
       name = "FlashMLA-source";
       owner = "vllm-project";
       repo = "FlashMLA";
-      rev = "a6ec2ba7bd0a7dff98b3f4d3e6b52b159c48d78b";
-      hash = "sha256-Oj37H0swZdxaprpaHq0XfOCagc0ypYKpS8e6JzqcDQg=";
+      rev = "a8f794d1251cbfd88a5011445dd5582289c727e4";
+      hash = "sha256-k/Mbc70U8wbP4BHnxZ/I607Dc2EnIkhWYd9iKUG740Y=";
     };
 
     dontConfigure = true;
@@ -199,8 +199,8 @@ let
   fmha-sm100 = fetchFromGitHub {
     owner = "vllm-project";
     repo = "MSA";
-    rev = "fee783153f3efe57e3e933c5cb7e267a7cebcfb5";
-    hash = "sha256-4yNoYnGK0eElgI01d+n0Hy54oVZLmETVRwnj2Q1/dEY=";
+    rev = "2e63ec37a0fc29bc20f39cd1a52e0f5affc33a73";
+    hash = "sha256-TFW3THDfTn8Uf91+BhcY6ApU1jxxvzs5m0oxJ+kzgdM=";
     fetchSubmodules = true;
   };
 
@@ -213,6 +213,16 @@ let
     hash = "sha256-JFSpQn+WsNnh7CAPlcpOcUp0nyKXNbJEANdXqmkt4Tc=";
   };
 
+  # grep for GIT_TAG in the following file
+  # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/tml_fa4.cmake
+  tml-fa4 = fetchFromGitHub {
+    name = "tml-fa4-source";
+    owner = "vllm-project";
+    repo = "tml-fa4";
+    rev = "b206834606ed5b5f21f8eed6b0683f528ea9cf7d";
+    hash = "sha256-LDA5bW4Bf5+w41K9aJ5flz372hy+Ukm//RT55L7nbbU=";
+  };
+
   # grep for GIT_TAG in the following file
   # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/qutlass.cmake
   qutlass = fetchFromGitHub {
@@ -234,22 +244,17 @@ let
       name = "flash-attention-source";
       owner = "vllm-project";
       repo = "flash-attention";
-      rev = "803020a8fa15407871341d41eba4919ade2ee1ee";
-      hash = "sha256-Ioq6C7jWvuCs3OGoQV0jeih2YGhdxLB2WAp1a2pe024=";
+      rev = "caaa4eb59845388a20b1f435ecaafb4bd9517ad8";
+      hash = "sha256-oPCjHhjRuUVarnlIn17ZqSgvDOlDZqYYZjKyAQsBMP0=";
     };
 
     patches = [
       # fix Hopper build failure
       # https://github.com/Dao-AILab/flash-attention/pull/1719
-      # https://github.com/Dao-AILab/flash-attention/pull/1723
       (fetchpatch {
         url = "https://github.com/Dao-AILab/flash-attention/commit/dad67c88d4b6122c69d0bed1cebded0cded71cea.patch";
         hash = "sha256-JSgXWItOp5KRpFbTQj/cZk+Tqez+4mEz5kmH5EUeQN4=";
       })
-      (fetchpatch {
-        url = "https://github.com/Dao-AILab/flash-attention/commit/e26dd28e487117ee3e6bc4908682f41f31e6f83a.patch";
-        hash = "sha256-NkCEowXSi+tiWu74Qt+VPKKavx0H9JeteovSJKToK9A=";
-      })
     ];
 
     dontConfigure = true;
@@ -269,7 +274,7 @@ let
     '';
   }) vllm-flash-attn;
 
-  cpuSupport = !cudaSupport && !rocmSupport;
+  cpuSupport = !cudaSupport && !rocmSupport && !emptyDevice;
 
   # https://github.com/pytorch/pytorch/blob/v2.9.1/torch/utils/cpp_extension.py#L2407-L2410
   supportedTorchCudaCapabilities =
@@ -370,14 +375,15 @@ in
 
 buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   pname = "vllm";
-  version = "0.24.0";
+  version = "0.26.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "vllm-project";
     repo = "vllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ArmNLA71YRNpBAMlWxwBzUroMFjhyZ2ZsjX8JNc4pH4=";
+    hash = "sha256-jFzV6vQX88FhemF98HmT5j3t6Trj5lXVlym4WD/X+Kw=";
   };
 
   cargoRoot = "rust";
@@ -388,7 +394,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-Kdp0+NzDBs9S57XUVNmV7q1fxGog1rd3lh+J5F3vQqY=";
+    hash = "sha256-/kRtossDL0xuOYEzHA6xwN3P55kn6j0+eSm7j75e2ao=";
   };
 
   patches = [
@@ -453,7 +459,6 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     rustc
     protobuf
     pkg-config
-    pyprojectVersionPatchHook
   ]
   ++ lib.optionals rocmSupport [
     rocmPackages.hipcc
@@ -638,11 +643,13 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
 
   env = {
     VLLM_REQUIRE_RUST_FRONTEND = "1";
+    VLLM_VERSION_OVERRIDE = finalAttrs.version;
   }
   // lib.optionalAttrs cudaSupport {
     VLLM_TARGET_DEVICE = "cuda";
     CUDA_HOME = "${lib.getDev cudaPackages.cuda_nvcc}";
     TRITON_KERNELS_SRC_DIR = "${lib.getDev triton-kernels}/python/triton_kernels/triton_kernels";
+    TML_FA4_SRC_DIR = "${lib.getDev tml-fa4}";
   }
   // lib.optionalAttrs rocmSupport {
     VLLM_TARGET_DEVICE = "rocm";
@@ -655,7 +662,11 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   }
   // lib.optionalAttrs cpuSupport {
     VLLM_TARGET_DEVICE = "cpu";
+    VLLM_VERSION_OVERRIDE = "${finalAttrs.version}+cpu";
     FETCHCONTENT_SOURCE_DIR_ONEDNN = "${onednn.src}";
+  }
+  // lib.optionalAttrs emptyDevice {
+    VLLM_TARGET_DEVICE = "empty";
   };
 
   preConfigure = ''
@@ -665,6 +676,10 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   '';
 
   pythonImportsCheck = [ "vllm" ];
+
+  # vLLM detects the CPU platform from the "+cpu" suffix.
+  dontCheckPythonMetadata = cpuSupport;
+
   makeWrapperArgs =
     lib.optionals (cudaSupport && cudaPackages ? nccl) [
       "--set"
