From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: 0.33.0 -> 0.34.0
Date: Wed, 18 Nov 2026 00:04:13 +0000
Message-ID: <589697.patch.6ca06b538a9f@nixpkgs.nixlore.dev>
In-Reply-To: <589697@nixpkgs.nixlore.dev>
References: <589697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589697/commits/6ca06b538a9f38677d3cf8b81fc9fb7cd612ea49
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vllm-project/vllm/compare/v0.33.0...v0.34.0

Changelog: https://github.com/vllm-project/vllm/releases/tag/v0.34.0
---
 .../vllm/0006-drop-rocm-extra-reqs.patch      |  7 ++--
 .../python-modules/vllm/default.nix           | 37 +++++++------------
 2 files changed, 16 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch b/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch
index 05fb1bfbba80..df00c99ede87 100644
--- a/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch
+++ b/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch
@@ -1,8 +1,7 @@
 diff --git a/requirements/rocm.txt b/requirements/rocm.txt
-index cd7a114721..7fea5da4cf 100644
 --- a/requirements/rocm.txt
 +++ b/requirements/rocm.txt
-@@ -10,14 +10,8 @@ numba == 0.65.0 # Required for N-gram speculative decoding
+@@ -10,14 +10,8 @@
  # Dependencies for AMD GPUs
  datasets
  peft
@@ -12,8 +11,8 @@ index cd7a114721..7fea5da4cf 100644
 -setuptools>=78.1.1,<80.0.0
 -setuptools-scm>=8
  setuptools-rust>=1.9.0
--runai-model-streamer[s3,gcs,azure]==0.15.7
+-runai-model-streamer[s3,gcs,azure]==0.17.1
 -conch-triton-kernels==1.2.1
- timm>=1.0.17
+ timm>=1.0.30
  # amd-quark: required for Quark quantization on ROCm
  # To be consistent with test_quark.py
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 01768d02a3c7..8b14479fa0c3 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -161,8 +161,8 @@ let
   deepgemm = fetchFromGitHub {
     owner = "vllm-project";
     repo = "DeepGEMM";
-    rev = "0820030756945b2daec208e8e8255268360f337d";
-    hash = "sha256-Qbup5RiPYdbREooAt8m2Gq5C/B8EB4ywkTJjFJIxRbU=";
+    rev = "82ca617e5879d0efb0aba5b91b1c81852588af6f";
+    hash = "sha256-t7nv2O8f+1Ur+COG7yuimV0LG+9fMXkOy0Cj8CoL7Bs=";
     fetchSubmodules = true;
   };
 
@@ -177,8 +177,8 @@ let
       name = "FlashMLA-source";
       owner = "vllm-project";
       repo = "FlashMLA";
-      rev = "e2afa5fd8c220fbd05fe03fc24c9d5e64c24641b";
-      hash = "sha256-HN0iqHMYSXYb2XZ5/5QWYdZ9/Hi6DU9XdboPwFao9LU=";
+      rev = "847ef308bb7a6828c8117301f5a5a84a095a90e8";
+      hash = "sha256-eFxa+J8gLz1sWi0aTJWNeoSu0Oco26Jeie2Xl+kvfcg=";
     };
 
     dontConfigure = true;
@@ -199,8 +199,8 @@ let
   fmha-sm100 = fetchFromGitHub {
     owner = "vllm-project";
     repo = "MSA";
-    rev = "968061ab16cb14991a5c7d4c0e8eabf531be0dcf";
-    hash = "sha256-KDDjfMXys47XeYTMS3eQC+qa257XU88PikoEsMaCO9g=";
+    rev = "51f4f5ce2d42783450579ed389d48b6028039192";
+    hash = "sha256-m0P0T+oLzWkt/XiW2vGH1JM9i+Eig9F+muf6BUcLR20=";
     fetchSubmodules = true;
   };
 
@@ -229,8 +229,8 @@ let
     name = "FlashKDA-source";
     owner = "vllm-project";
     repo = "FlashKDA";
-    rev = "17a037d98da546deb4591e967cf961a43c034d8b";
-    hash = "sha256-1IYJcMN70jY9gT/OWNhyEZswc1h1+b+HsSbZ8uLPQSQ=";
+    rev = "9d9e928edc42475a67a523dd37814540d105f51c";
+    hash = "sha256-B6YvcOxZYPudEK/WjC9/MelNUjI1bjPwNJmanvDB6d4=";
     fetchSubmodules = true;
   };
 
@@ -245,16 +245,6 @@ let
     fetchSubmodules = true;
   };
 
-  # grep for GIT_TAG in the following file
-  # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/qutlass.cmake
-  qutlass = fetchFromGitHub {
-    name = "qutlass-source";
-    owner = "IST-DASLab";
-    repo = "qutlass";
-    rev = "e74319e3405ce6d71965732880f5dc1f52371f64";
-    hash = "sha256-Gzl3KuYXXLXMrVciEYrBPu1FH2cplGUPTFpWzFfUmMo=";
-  };
-
   vllm-flash-attn' = lib.defaultTo (stdenv.mkDerivation {
     pname = "vllm-flash-attn";
     # https://github.com/vllm-project/flash-attention/blob/${src.rev}/vllm_flash_attn/__init__.py
@@ -266,8 +256,8 @@ let
       name = "flash-attention-source";
       owner = "vllm-project";
       repo = "flash-attention";
-      rev = "b273a02621d3c94bc747df67204f591b67f38fae";
-      hash = "sha256-8qGtJl18nIo8Kd/jPYlDK8K83uuu4W1mZ0x0oTvXU8w=";
+      rev = "d8dca8f06c7458a0c0e79dd9400c0446a4e77b9c";
+      hash = "sha256-Zg27uUNacbyQuDdmKVgf/OgtKY95D8hW0iAik0xSG1w=";
     };
 
     patches = [
@@ -397,14 +387,14 @@ in
 
 buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   pname = "vllm";
-  version = "0.33.0";
+  version = "0.34.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vllm-project";
     repo = "vllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I72HXJjBOCmNSwbuK/D3KB5/YGGJ0f1OY5BhWDevI/w=";
+    hash = "sha256-zuiF2fzeD6UBfd01PNdnCwVOVlI7GfAtDk6uAkxV+9U=";
   };
 
   cargoRoot = "rust";
@@ -415,7 +405,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-ZrTz69VrXIoEZLn0XAAYRuvTYi4Z8ALAkN9UG7EvPuo=";
+    hash = "sha256-XCll/r1RVMbRZtb6AV3ItIE3L0ahemx0Dvzao+NbZkM=";
   };
 
   patches = [
@@ -664,7 +654,6 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     (lib.cmakeFeature "FLASH_MLA_SRC_DIR" (lib.getDev flashmla).outPath)
     (lib.cmakeFeature "FMHA_SM100_SRC_DIR" (lib.getDev fmha-sm100).outPath)
     (lib.cmakeFeature "VLLM_FLASH_ATTN_SRC_DIR" (lib.getDev vllm-flash-attn').outPath)
-    (lib.cmakeFeature "QUTLASS_SRC_DIR" (lib.getDev qutlass).outPath)
     (lib.cmakeFeature "TORCH_CUDA_ARCH_LIST" "${gpuTargetString}")
     (lib.cmakeFeature "CUTLASS_NVCC_ARCHS_ENABLED" "${cudaPackages.flags.cmakeCudaArchitecturesString}")
     (lib.cmakeFeature "CUDA_TOOLKIT_ROOT_DIR" "${symlinkJoin {
