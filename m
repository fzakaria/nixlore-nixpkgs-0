From: "Han" <89295788+Airzh1124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flashinfer-python: rename from flashinfer
Date: Thu, 13 Aug 2026 13:48:03 +0000
Message-ID: <552305.patch.c33dfdf52642@nixpkgs.nixlore.dev>
In-Reply-To: <552305@nixpkgs.nixlore.dev>
References: <552305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552305/commits/c33dfdf52642207d25dfccdfeb34e94120b74a43
X-GitHub-Login: Airzh1124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5)
---
 .../flashinfer-python/default.nix             | 119 ++++++++++++++++++
 .../python-modules/flashinfer/default.nix     | 119 ------------------
 .../python-modules/vllm/default.nix           |   4 +-
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 +-
 pkgs/top-level/release-cuda.nix               |   2 +-
 6 files changed, 124 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/development/python-modules/flashinfer-python/default.nix
 delete mode 100644 pkgs/development/python-modules/flashinfer/default.nix

diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
new file mode 100644
index 000000000000..202520941fd1
--- /dev/null
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -0,0 +1,119 @@
+# NOTE: At runtime, FlashInfer will fall back to PyTorch’s JIT compilation if a
+# requested kernel wasn’t pre-compiled in AOT mode, and JIT compilation always
+# requires the CUDA toolkit (via nvcc) to be available.
+#
+# This means that if you plan to use flashinfer, you will need to set the
+# environment variable `CUDA_HOME` to `cudatoolkit`.
+{
+  lib,
+  config,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  apache-tvm-ffi,
+  setuptools,
+
+  # nativeBuildInputs
+  cmake,
+  ninja,
+  cudaPackages,
+
+  # dependencies
+  click,
+  einops,
+  numpy,
+  nvidia-ml-py,
+  requests,
+  tabulate,
+  torch,
+  tqdm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flashinfer-python";
+  version = "0.6.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "flashinfer-ai";
+    repo = "flashinfer";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-Hq3oTeEJHRvXwThI8vc06E3Ot/FnPP0sZUfze3ISa2o=";
+  };
+
+  build-system = [
+    apache-tvm-ffi
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    (lib.getBin cudaPackages.cuda_nvcc)
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  buildInputs = with cudaPackages; [
+    cccl
+    cuda_cudart
+    libcublas
+    libcurand
+  ];
+
+  # FlashInfer offers two installation modes:
+  #
+  # JIT mode: CUDA kernels are compiled at runtime using PyTorch’s JIT, with
+  # compiled kernels cached for future use. JIT mode allows fast installation,
+  # as no CUDA kernels are pre-compiled, making it ideal for development and
+  # testing. JIT version is also available as a sdist in PyPI.
+  #
+  # AOT mode: Core CUDA kernels are pre-compiled and included in the library,
+  # reducing runtime compilation overhead. If a required kernel is not
+  # pre-compiled, it will be compiled at runtime using JIT. AOT mode is
+  # recommended for production environments.
+  #
+  # Here we use opt for the AOT version.
+  preConfigure = ''
+    export FLASHINFER_ENABLE_AOT=1
+    export TORCH_NVCC_FLAGS="--maxrregcount=64"
+    export MAX_JOBS="$NIX_BUILD_CORES"
+  '';
+
+  env.FLASHINFER_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
+
+  pythonRemoveDeps = [
+    "nvidia-cudnn-frontend"
+    "nvidia-cutlass-dsl"
+  ];
+  dependencies = [
+    click
+    einops
+    numpy
+    nvidia-ml-py
+    requests
+    tabulate
+    torch
+    tqdm
+  ];
+
+  meta = {
+    broken = !torch.cudaSupport || !config.cudaSupport;
+    homepage = "https://flashinfer.ai/";
+    description = "Library and kernel generator for Large Language Models";
+    longDescription = ''
+      FlashInfer is a library and kernel generator for Large Language Models
+      that provides high-performance implementation of LLM GPU kernels such as
+      FlashAttention, PageAttention and LoRA. FlashInfer focus on LLM serving
+      and inference, and delivers state-of-the-art performance across diverse
+      scenarios.
+    '';
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      breakds
+      daniel-fahey
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
deleted file mode 100644
index 795db6d46c0b..000000000000
--- a/pkgs/development/python-modules/flashinfer/default.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-# NOTE: At runtime, FlashInfer will fall back to PyTorch’s JIT compilation if a
-# requested kernel wasn’t pre-compiled in AOT mode, and JIT compilation always
-# requires the CUDA toolkit (via nvcc) to be available.
-#
-# This means that if you plan to use flashinfer, you will need to set the
-# environment variable `CUDA_HOME` to `cudatoolkit`.
-{
-  lib,
-  config,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  apache-tvm-ffi,
-  setuptools,
-
-  # nativeBuildInputs
-  cmake,
-  ninja,
-  cudaPackages,
-
-  # dependencies
-  click,
-  einops,
-  numpy,
-  nvidia-ml-py,
-  requests,
-  tabulate,
-  torch,
-  tqdm,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "flashinfer";
-  version = "0.6.4";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "flashinfer-ai";
-    repo = "flashinfer";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-Hq3oTeEJHRvXwThI8vc06E3Ot/FnPP0sZUfze3ISa2o=";
-  };
-
-  build-system = [
-    apache-tvm-ffi
-    setuptools
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    (lib.getBin cudaPackages.cuda_nvcc)
-  ];
-
-  dontUseCmakeConfigure = true;
-
-  buildInputs = with cudaPackages; [
-    cccl
-    cuda_cudart
-    libcublas
-    libcurand
-  ];
-
-  # FlashInfer offers two installation modes:
-  #
-  # JIT mode: CUDA kernels are compiled at runtime using PyTorch’s JIT, with
-  # compiled kernels cached for future use. JIT mode allows fast installation,
-  # as no CUDA kernels are pre-compiled, making it ideal for development and
-  # testing. JIT version is also available as a sdist in PyPI.
-  #
-  # AOT mode: Core CUDA kernels are pre-compiled and included in the library,
-  # reducing runtime compilation overhead. If a required kernel is not
-  # pre-compiled, it will be compiled at runtime using JIT. AOT mode is
-  # recommended for production environments.
-  #
-  # Here we use opt for the AOT version.
-  preConfigure = ''
-    export FLASHINFER_ENABLE_AOT=1
-    export TORCH_NVCC_FLAGS="--maxrregcount=64"
-    export MAX_JOBS="$NIX_BUILD_CORES"
-  '';
-
-  env.FLASHINFER_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
-
-  pythonRemoveDeps = [
-    "nvidia-cudnn-frontend"
-    "nvidia-cutlass-dsl"
-  ];
-  dependencies = [
-    click
-    einops
-    numpy
-    nvidia-ml-py
-    requests
-    tabulate
-    torch
-    tqdm
-  ];
-
-  meta = {
-    broken = !torch.cudaSupport || !config.cudaSupport;
-    homepage = "https://flashinfer.ai/";
-    description = "Library and kernel generator for Large Language Models";
-    longDescription = ''
-      FlashInfer is a library and kernel generator for Large Language Models
-      that provides high-performance implementation of LLM GPU kernels such as
-      FlashAttention, PageAttention and LoRA. FlashInfer focus on LLM serving
-      and inference, and delivers state-of-the-art performance across diverse
-      scenarios.
-    '';
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      breakds
-      daniel-fahey
-    ];
-  };
-})
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 603e4f206d0b..8de59e998e5a 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -101,7 +101,7 @@
   py-libnuma,
   # cuda-only
   cupy,
-  flashinfer,
+  flashinfer-python,
   nvidia-ml-py,
   # rocm-only
   bash,
@@ -595,7 +595,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   ]
   ++ lib.optionals cudaSupport [
     cupy
-    flashinfer
+    flashinfer-python
     nvidia-ml-py
     tokenspeed-mla
   ]
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 46a3613e376e..fa91a81468e1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -255,6 +255,7 @@ mapAliases {
   filesplit = throw "filesplit has been removed, since it is unmaintained"; # added 2025-08-20
   fints_4 = throw "fints_4 has been removed, migrate to fints"; # added 2026-06-04
   flake8-future-import = throw "'flake8-future-import' has been removed as it was unmaintained upstream"; # Added 2026-03-22
+  flashinfer = warnAlias "'flashinfer' has been renamed to 'flashinfer-python'" flashinfer-python; # Added 2026-08-13
   flask-security-too = throw "'flask-security-too' has been renamed to/replaced by 'flask-security'"; # Converted to throw 2025-10-29
   flask-silk = throw "flask-silk was removed, as it is unmaintained since 2018."; # added 2025-05-25
   flask-themes2 = throw "'flask-themes2' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e0f1a6e4fe78..bc387538e160 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6135,7 +6135,7 @@ self: super: with self; {
 
   flash-mla = callPackage ../development/python-modules/flash-mla { };
 
-  flashinfer = callPackage ../development/python-modules/flashinfer { };
+  flashinfer-python = callPackage ../development/python-modules/flashinfer-python { };
 
   flashtext = callPackage ../development/python-modules/flashtext { };
 
diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index b7111fedb63e..8e8561b85a57 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -132,7 +132,7 @@ let
         cupy = linux;
         faiss = linux;
         faster-whisper = linux;
-        flashinfer = linux;
+        flashinfer-python = linux;
         flax = linux;
         gpt-2-simple = linux;
         grad-cam = linux;
