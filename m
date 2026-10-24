From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vllm: 0.29.0 -> 0.32.0
Date: Sat, 24 Oct 2026 16:46:33 +0000
Message-ID: <578379.patch.c156f1233de4@nixpkgs.nixlore.dev>
In-Reply-To: <578379@nixpkgs.nixlore.dev>
References: <578379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578379/commits/c156f1233de461ddea97c262a8078a2fca117a51
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vllm-project/vllm/compare/v0.29.0...v0.32.0

Changelog: https://github.com/vllm-project/vllm/releases/tag/v0.32.0
---
 ...up.py-nix-support-respect-cmakeFlags.patch | 16 ++---
 .../vllm/0005-drop-cpu-extra-reqs.patch       | 17 +++++
 .../vllm/0005-drop-intel-reqs.patch           | 13 ----
 .../vllm/0006-drop-rocm-extra-reqs.patch      |  6 +-
 ...ix-rdna3-wna16-moe-intermediate-size.patch | 12 ----
 .../python-modules/vllm/default.nix           | 62 ++++++++++++-------
 6 files changed, 67 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/development/python-modules/vllm/0005-drop-cpu-extra-reqs.patch
 delete mode 100644 pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch
 delete mode 100644 pkgs/development/python-modules/vllm/0007-fix-rdna3-wna16-moe-intermediate-size.patch

diff --git a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
index fdcd53e8beee..665a827b8d12 100644
--- a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
+++ b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
@@ -1,8 +1,8 @@
 diff --git a/setup.py b/setup.py
-index e9b36e2a2..bc9e2f1e3 100644
+index 37bfc3e41b..8281d56590 100644
 --- a/setup.py
 +++ b/setup.py
-@@ -20,6 +20,15 @@ from setuptools.command.build_ext import build_ext
+@@ -22,6 +22,15 @@ from setuptools_rust.build import build_rust
  from setuptools_scm import get_version
  from torch.utils.cpp_extension import CUDA_HOME, ROCM_HOME
  
@@ -15,13 +15,13 @@ index e9b36e2a2..bc9e2f1e3 100644
 +else:
 +    NIX_ATTRS = { "cmakeFlags": os.environ.get("cmakeFlags", "").split() }
 +
- 
- def load_module_from_path(module_name, path):
-     spec = importlib.util.spec_from_file_location(module_name, path)
-@@ -151,6 +160,7 @@ class cmake_build_ext(build_ext):
+ # Select vLLM release tags, excluding crate tags such as "proto-v0.3.0".
+ VLLM_GIT_DESCRIBE_COMMAND = [
+     "git",
+@@ -270,6 +279,7 @@ class cmake_build_ext(build_ext):
          cmake_args = [
-             "-DCMAKE_BUILD_TYPE={}".format(cfg),
-             "-DVLLM_TARGET_DEVICE={}".format(VLLM_TARGET_DEVICE),
+             f"-DCMAKE_BUILD_TYPE={cfg}",
+             f"-DVLLM_TARGET_DEVICE={VLLM_TARGET_DEVICE}",
 +            *NIX_ATTRS["cmakeFlags"],
          ]
  
diff --git a/pkgs/development/python-modules/vllm/0005-drop-cpu-extra-reqs.patch b/pkgs/development/python-modules/vllm/0005-drop-cpu-extra-reqs.patch
new file mode 100644
index 000000000000..78781d218447
--- /dev/null
+++ b/pkgs/development/python-modules/vllm/0005-drop-cpu-extra-reqs.patch
@@ -0,0 +1,17 @@
+diff --git a/requirements/cpu.txt b/requirements/cpu.txt
+index 0570517e74..b5c1b310a2 100644
+--- a/requirements/cpu.txt
++++ b/requirements/cpu.txt
+@@ -18,12 +18,5 @@ torchvision; platform_machine != "riscv64"
+ # required for the torchcodec video decoding backend
+ torchcodec >= 0.14; platform_machine != "riscv64" and platform_machine != "ppc64le"
+ 
+-# Intel Extension for PyTorch, only for x86_64 CPUs
+-intel-openmp==2024.2.1; platform_machine == "x86_64"
+-
+-# triton-cpu, only for x86_64 CPUs
+-triton @ https://github.com/triton-lang/triton-cpu/releases/download/v3.8.0/triton-3.8.0+cpu-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl ; platform_machine == "x86_64" and python_version == "3.11"
+-triton @ https://github.com/triton-lang/triton-cpu/releases/download/v3.8.0/triton-3.8.0+cpu-cp312-abi3-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl ; platform_machine == "x86_64" and python_version >= "3.12"
+-
+ # Use this to gather CPU info and optimize based on ARM Neoverse cores
+ py-cpuinfo; platform_machine == "aarch64"
diff --git a/pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch b/pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch
deleted file mode 100644
index d6cee1f184b9..000000000000
--- a/pkgs/development/python-modules/vllm/0005-drop-intel-reqs.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/requirements/cpu.txt b/requirements/cpu.txt
-index 21571be47..e91b378e2 100644
---- a/requirements/cpu.txt
-+++ b/requirements/cpu.txt
-@@ -14,8 +14,5 @@ torchaudio; platform_machine != "s390x"
- # required for the image processor of phi3v, this must be updated alongside torch
- torchvision; platform_machine != "s390x"
- 
--# Intel Extension for PyTorch, only for x86_64 CPUs
--intel-openmp==2024.2.1; platform_machine == "x86_64"
--
- # Use this to gather CPU info and optimize based on ARM Neoverse cores
- py-cpuinfo; platform_machine == "aarch64"
diff --git a/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch b/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch
index 5303464480c7..05fb1bfbba80 100644
--- a/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch
+++ b/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch
@@ -1,15 +1,15 @@
 diff --git a/requirements/rocm.txt b/requirements/rocm.txt
-index 375f0a019..04a59dc3b 100644
+index cd7a114721..7fea5da4cf 100644
 --- a/requirements/rocm.txt
 +++ b/requirements/rocm.txt
-@@ -10,14 +10,8 @@
+@@ -10,14 +10,8 @@ numba == 0.65.0 # Required for N-gram speculative decoding
  # Dependencies for AMD GPUs
  datasets
  peft
 -pytest-asyncio
 -tensorizer==2.10.1
  packaging>=24.2
--setuptools>=77.0.3,<80.0.0
+-setuptools>=78.1.1,<80.0.0
 -setuptools-scm>=8
  setuptools-rust>=1.9.0
 -runai-model-streamer[s3,gcs,azure]==0.15.7
diff --git a/pkgs/development/python-modules/vllm/0007-fix-rdna3-wna16-moe-intermediate-size.patch b/pkgs/development/python-modules/vllm/0007-fix-rdna3-wna16-moe-intermediate-size.patch
deleted file mode 100644
index df9427e70f2a..000000000000
--- a/pkgs/development/python-modules/vllm/0007-fix-rdna3-wna16-moe-intermediate-size.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/vllm/model_executor/layers/fused_moe/routed_experts.py b/vllm/model_executor/layers/fused_moe/routed_experts.py
-index 59562ed..d2ed01c 100644
---- a/vllm/model_executor/layers/fused_moe/routed_experts.py
-+++ b/vllm/model_executor/layers/fused_moe/routed_experts.py
-@@ -210,6 +210,7 @@ class RoutedExperts(PluggableLayer):
-         return quant_method.__class__.__name__ in (
-             "AutoGPTQMoEMethod",
-             "CompressedTensorsWNA16MoEMethod",
-+            "CompressedTensorsWNA16RDNA3MoEMethod",
-             "CompressedTensorsW4A16FlydslMoEMethod",
-         )
- 
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 54f7c55f8ad6..6bc6c1b0eb02 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -138,8 +138,8 @@ let
     name = "cutlass-source";
     owner = "NVIDIA";
     repo = "cutlass";
-    tag = "v4.4.2";
-    hash = "sha256-0q9Ad0Z6E/rO2PdM4uQc8H0E0qs9uKc3reHepiHhjEc=";
+    tag = "v4.7.1";
+    hash = "sha256-z/jASQGRj9fYwgyJKvzWgowG7j2zNKb3xeFUzYwwLQA=";
   };
 
   # FlashMLA's Blackwell (SM100) kernels were developed against CUTLASS v3.9.0
@@ -159,10 +159,10 @@ let
   # grep for DEEPGEMM_UPSTREAM_TAG in the following file
   # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/deepgemm.cmake
   deepgemm = fetchFromGitHub {
-    owner = "deepseek-ai";
+    owner = "vllm-project";
     repo = "DeepGEMM";
-    rev = "8b1392b978f5a03c828dd1711090d7fb50958b8a";
-    hash = "sha256-Dy3s3LJXkvgKAOMOwyissYjr47OjkwqlShVKUthL/II=";
+    rev = "1e1842a833699298f7afc02eefb2ed168fff6938";
+    hash = "sha256-IZDD9si9G+0/7CxwYgK7ldBm8qOaPWxvRXXLXmFPU7k=";
     fetchSubmodules = true;
   };
 
@@ -177,8 +177,8 @@ let
       name = "FlashMLA-source";
       owner = "vllm-project";
       repo = "FlashMLA";
-      rev = "0397728d511c4e3d94ea3a01d8dda8654525a611";
-      hash = "sha256-AE0VpRZSeTSqUzV+qXTAOkVGxEvfmyUOyZPbTxEokiI=";
+      rev = "0eee43b12f034b657133cf2afca6a72ebb6efccf";
+      hash = "sha256-uqTjdPcvSjE3Wl479/ux7uOJyGDwlL/F1Guk+CQI+64=";
     };
 
     dontConfigure = true;
@@ -199,12 +199,12 @@ let
   fmha-sm100 = fetchFromGitHub {
     owner = "vllm-project";
     repo = "MSA";
-    rev = "087c161814d4d9c735b46c21212a09e5f8eb92fa";
-    hash = "sha256-y1NZBwmpiILIDb4ph1NJ+0jU1Tg4qP3y4w3tOCN4gEw=";
+    rev = "968061ab16cb14991a5c7d4c0e8eabf531be0dcf";
+    hash = "sha256-KDDjfMXys47XeYTMS3eQC+qa257XU88PikoEsMaCO9g=";
     fetchSubmodules = true;
   };
 
-  # grep for DEFAULT_TRITON_KERNELS_TAG in the following file
+  # grep for TRITON_KERNELS_TAG in the following file
   # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/triton_kernels.cmake
   triton-kernels = fetchFromGitHub {
     owner = "triton-lang";
@@ -219,8 +219,8 @@ let
     name = "tml-fa4-source";
     owner = "vllm-project";
     repo = "tml-fa4";
-    rev = "b206834606ed5b5f21f8eed6b0683f528ea9cf7d";
-    hash = "sha256-LDA5bW4Bf5+w41K9aJ5flz372hy+Ukm//RT55L7nbbU=";
+    rev = "75765e76a9c2c012c1f6ecd64577eb646eb4d303";
+    hash = "sha256-zw19GAgsA0+5XzJNGLInIMN4GMRXqJsLkiVViRkv6fI=";
   };
 
   # grep for GIT_TAG in the following file
@@ -229,8 +229,19 @@ let
     name = "FlashKDA-source";
     owner = "vllm-project";
     repo = "FlashKDA";
-    rev = "ee0be888cd0e972f9409bf53756f8c38c6652173";
-    hash = "sha256-tXxHmu+LdEg6b0UT2hubn7S2qgt+mm4xQ+lPPuxasFE=";
+    rev = "17a037d98da546deb4591e967cf961a43c034d8b";
+    hash = "sha256-1IYJcMN70jY9gT/OWNhyEZswc1h1+b+HsSbZ8uLPQSQ=";
+    fetchSubmodules = true;
+  };
+
+  # grep for GIT_TAG in the following file
+  # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/deepselect.cmake
+  deepselect = fetchFromGitHub {
+    name = "DeepSelect-source";
+    owner = "vllm-project";
+    repo = "DeepSelect";
+    rev = "d96d33afe1fab0d6066da49cdc91e64c2bee65ea";
+    hash = "sha256-4515RDdI1fYfeK5igyR970FjlgusbHDYxTcpcqPwQoI=";
     fetchSubmodules = true;
   };
 
@@ -255,8 +266,8 @@ let
       name = "flash-attention-source";
       owner = "vllm-project";
       repo = "flash-attention";
-      rev = "06bdd47c0d0383daf6a2ff0c418faff9c6da16e5";
-      hash = "sha256-vaQLkdUQsCGUrzMlkyGfOfz8KJD3GuY0osxQSwh2gKU=";
+      rev = "9cd61de38763d712bb6ce56e2a02cc2bf718c89f";
+      hash = "sha256-aix4Xh2qWXiFgpUXl3TbMKMdo+o0IaChbYR5D6uxiKk=";
     };
 
     patches = [
@@ -386,7 +397,7 @@ in
 
 buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   pname = "vllm";
-  version = "0.29.0";
+  version = "0.32.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -394,7 +405,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     owner = "vllm-project";
     repo = "vllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SPxnCItBgeOJk+io4R4f4JXfH2GSlqRKoIXCw+gpsqE=";
+    hash = "sha256-0PCIVC0PuW4uiKRoy159HmwIBg26Chq65XFiWyZ0CMM=";
   };
 
   cargoRoot = "rust";
@@ -405,17 +416,14 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-eXCartOeDjzIq8WY/EwV7symrUEHTRkEf4uaehsiPAM=";
+    hash = "sha256-4vcO3YoqQytvw+se2chd9tXzR9lM7P0DKIwsJVJPUaE=";
   };
 
   patches = [
     ./0002-setup.py-nix-support-respect-cmakeFlags.patch
     ./0003-propagate-pythonpath.patch
-    ./0005-drop-intel-reqs.patch
+    ./0005-drop-cpu-extra-reqs.patch
     ./0006-drop-rocm-extra-reqs.patch
-    # Fix MoE models on RDNA3 (gfx1100)
-    # https://github.com/vllm-project/vllm/pull/55522
-    ./0007-fix-rdna3-wna16-moe-intermediate-size.patch
   ];
 
   postPatch = ''
@@ -465,6 +473,13 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
 
     # Optional Humming kernels for quantization
     "humming-kernels"
+
+    # Not packaged in nixpkgs. Fork of openai-harmony (which we use instead) providing the same
+    # `openai_harmony` module, but with embedded tiktoken vocabularies.
+    "oss-harmony"
+
+    # ROCm-only, not packaged in nixpkgs
+    "mooncake-transfer-engine-rocm"
   ];
 
   nativeBuildInputs = [
@@ -640,6 +655,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   ]
   ++ lib.optionals cudaSupport [
     (lib.cmakeFeature "DEEPGEMM_SRC_DIR" (lib.getDev deepgemm).outPath)
+    (lib.cmakeFeature "DEEPSELECT_SRC_DIR" (lib.getDev deepselect).outPath)
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CUTLASS" (lib.getDev cutlass).outPath)
     (lib.cmakeFeature "FLASH_KDA_SRC_DIR" (lib.getDev flashkda).outPath)
     (lib.cmakeFeature "FLASH_MLA_SRC_DIR" (lib.getDev flashmla).outPath)
