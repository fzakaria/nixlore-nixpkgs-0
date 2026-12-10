From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: 0.35.0 -> 0.36.0
Date: Thu, 10 Dec 2026 15:59:42 +0000
Message-ID: <600392.patch.b5376e50d6f6@nixpkgs.nixlore.dev>
In-Reply-To: <600392@nixpkgs.nixlore.dev>
References: <600392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600392/commits/b5376e50d6f6c34af5dcd52466deaf07af5386d5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vllm-project/vllm/compare/v0.34.0...v0.35.0

Changelog: https://github.com/vllm-project/vllm/releases/tag/v0.35.0
---
 .../vllm/0005-drop-cpu-extra-reqs.patch       |  4 +-
 .../vllm/0006-drop-rocm-extra-reqs.patch      |  2 +-
 .../python-modules/vllm/default.nix           | 39 ++++++++++---------
 3 files changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/0005-drop-cpu-extra-reqs.patch b/pkgs/development/python-modules/vllm/0005-drop-cpu-extra-reqs.patch
index 78781d218447..ac71f120e500 100644
--- a/pkgs/development/python-modules/vllm/0005-drop-cpu-extra-reqs.patch
+++ b/pkgs/development/python-modules/vllm/0005-drop-cpu-extra-reqs.patch
@@ -3,8 +3,8 @@ index 0570517e74..b5c1b310a2 100644
 --- a/requirements/cpu.txt
 +++ b/requirements/cpu.txt
 @@ -18,12 +18,5 @@ torchvision; platform_machine != "riscv64"
- # required for the torchcodec video decoding backend
- torchcodec >= 0.14; platform_machine != "riscv64" and platform_machine != "ppc64le"
+ # required for the torchcodec video and image decoding backends
+ torchcodec >= 0.16; platform_machine != "riscv64" and platform_machine != "ppc64le"
  
 -# Intel Extension for PyTorch, only for x86_64 CPUs
 -intel-openmp==2024.2.1; platform_machine == "x86_64"
diff --git a/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch b/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch
index df00c99ede87..766ead650627 100644
--- a/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch
+++ b/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch
@@ -6,7 +6,7 @@ diff --git a/requirements/rocm.txt b/requirements/rocm.txt
  datasets
  peft
 -pytest-asyncio
--tensorizer==2.10.1
+-tensorizer==2.12.1
  packaging>=24.2
 -setuptools>=78.1.1,<80.0.0
 -setuptools-scm>=8
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 0d0290634bf9..46df95a5de9d 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -31,6 +31,7 @@
   elfutils,
   oniguruma,
   onednn,
+  pcre2,
   zstd,
   numactl,
   llvmPackages,
@@ -52,13 +53,13 @@
   importlib-metadata,
   kaldi-native-fbank,
   llguidance,
-  lm-format-enforcer,
   mcp,
   mistral-common,
   model-hosting-container-standards,
   msgspec,
   numba,
   numpy,
+  nvidia-ml-py,
   openai,
   openai-harmony,
   opencv-python-headless,
@@ -97,7 +98,6 @@
   flashinfer-jit-cache,
   flashinfer-python,
   nvidia-cudnn-frontend,
-  nvidia-ml-py,
   quack-kernels,
   tokenspeed-mla,
   # cuda or rocm only
@@ -164,8 +164,8 @@ let
   deepgemm = fetchFromGitHub {
     owner = "vllm-project";
     repo = "DeepGEMM";
-    rev = "82ca617e5879d0efb0aba5b91b1c81852588af6f";
-    hash = "sha256-t7nv2O8f+1Ur+COG7yuimV0LG+9fMXkOy0Cj8CoL7Bs=";
+    rev = "44cba7d28066182852005c59052f035ebc18e211";
+    hash = "sha256-vqxMwJbqNO8SZ3kKVziA/bWPZuAmAORrVY+Rgs5IF/4=";
     fetchSubmodules = true;
   };
 
@@ -180,8 +180,8 @@ let
       name = "FlashMLA-source";
       owner = "vllm-project";
       repo = "FlashMLA";
-      rev = "847ef308bb7a6828c8117301f5a5a84a095a90e8";
-      hash = "sha256-eFxa+J8gLz1sWi0aTJWNeoSu0Oco26Jeie2Xl+kvfcg=";
+      rev = "b18ed7442d7da2fdc38eac11436e28acc04cb1e6";
+      hash = "sha256-O+EQ9Siijkk6SXjB5G1biR8EcLQa7qNMivafe1BIT+c=";
     };
 
     dontConfigure = true;
@@ -202,8 +202,8 @@ let
   fmha-sm100 = fetchFromGitHub {
     owner = "vllm-project";
     repo = "MSA";
-    rev = "51f4f5ce2d42783450579ed389d48b6028039192";
-    hash = "sha256-m0P0T+oLzWkt/XiW2vGH1JM9i+Eig9F+muf6BUcLR20=";
+    rev = "14437868b453b3efc858878e24754cb5523e7d69";
+    hash = "sha256-rXbj3qUktP2HJxxWJ7Ujw871cfMFwrgyPdEsXk3akwg=";
     fetchSubmodules = true;
   };
 
@@ -222,8 +222,8 @@ let
     name = "tml-fa4-source";
     owner = "vllm-project";
     repo = "tml-fa4";
-    rev = "75765e76a9c2c012c1f6ecd64577eb646eb4d303";
-    hash = "sha256-zw19GAgsA0+5XzJNGLInIMN4GMRXqJsLkiVViRkv6fI=";
+    rev = "2133206ae50288d266dd2b82edfc7cf0cca01006";
+    hash = "sha256-zoz+m9/UEh/38U5jfN5dqk+BiEQrRQy0XiNUdoQJxDc=";
   };
 
   # grep for GIT_TAG in the following file
@@ -232,8 +232,8 @@ let
     name = "FlashKDA-source";
     owner = "vllm-project";
     repo = "FlashKDA";
-    rev = "9d9e928edc42475a67a523dd37814540d105f51c";
-    hash = "sha256-B6YvcOxZYPudEK/WjC9/MelNUjI1bjPwNJmanvDB6d4=";
+    rev = "a32181e2efebb75d500912a53a98b8b2a6866e03";
+    hash = "sha256-08PMdM2yWMrW77wnIlfM+prWI/U87S1dv/WtubR2RKc=";
     fetchSubmodules = true;
   };
 
@@ -259,8 +259,8 @@ let
       name = "flash-attention-source";
       owner = "vllm-project";
       repo = "flash-attention";
-      rev = "d8dca8f06c7458a0c0e79dd9400c0446a4e77b9c";
-      hash = "sha256-Zg27uUNacbyQuDdmKVgf/OgtKY95D8hW0iAik0xSG1w=";
+      rev = "1b32c5caf71f5183248bdeda0855d4669b1d8744";
+      hash = "sha256-4vKcxED6DMN3/pPfy8kS4o6B3/Gi/VHmhaV0l0vjK+U=";
     };
 
     patches = [
@@ -462,14 +462,14 @@ in
 
 buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   pname = "vllm";
-  version = "0.34.0";
+  version = "0.35.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vllm-project";
     repo = "vllm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zuiF2fzeD6UBfd01PNdnCwVOVlI7GfAtDk6uAkxV+9U=";
+    hash = "sha256-VtjfmB451lefQE1ujpRIjBaFFwFDhjGMXGva6jF6US0=";
   };
 
   cargoRoot = "rust";
@@ -480,7 +480,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-XCll/r1RVMbRZtb6AV3ItIE3L0ahemx0Dvzao+NbZkM=";
+    hash = "sha256-1jOWcegpPbyxfx9gpaK92zAITIAd9NHPAj25p5BmUf4=";
   };
 
   patches = [
@@ -555,6 +555,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   buildInputs = [
     oniguruma
     openssl
+    pcre2
     zstd
   ]
   ++ lib.optionals cpuSupport [
@@ -649,13 +650,14 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     importlib-metadata
     kaldi-native-fbank
     llguidance
-    lm-format-enforcer
     mcp
     mistral-common
     model-hosting-container-standards
     msgspec
     numba
     numpy
+    # Replaces the vendored pynvml (removed in postPatch), imported unconditionally
+    nvidia-ml-py
     openai
     openai-harmony
     opencv-python-headless
@@ -700,7 +702,6 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     flashinfer-jit-cache
     flashinfer-python
     nvidia-cudnn-frontend
-    nvidia-ml-py
     # Imported unconditionally by the MiniMax-M3 kernel warmup on CUDA
     quack-kernels
     tokenspeed-mla
