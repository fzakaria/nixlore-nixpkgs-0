From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.flashinfer-python: rename from flashinfer
Date: Mon, 10 Aug 2026 16:38:06 +0000
Message-ID: <551189.patch.4b00fc3909d3@nixpkgs.nixlore.dev>
In-Reply-To: <551189@nixpkgs.nixlore.dev>
References: <551189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551189/commits/4b00fc3909d3da9a221dda06c87f124fd86dbfba
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper name for a python package is the one in its setuptools.
Upstream renamed[0] this so it makes sense that we do too.

Added a `warnAlias` for backwards compatibility.

[0]: https://github.com/flashinfer-ai/flashinfer/commit/9f5fbee3230136b0ccf4a88938d0e244dcaf4b26
---
 .../flashinfer-python/default.nix             | 128 ++++++++++++++++++
 .../python-modules/flashinfer/default.nix     | 128 ------------------
 .../python-modules/vllm/default.nix           |   4 +-
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 +-
 pkgs/top-level/release-cuda.nix               |   2 +-
 6 files changed, 133 insertions(+), 132 deletions(-)
 create mode 100644 pkgs/development/python-modules/flashinfer-python/default.nix
 delete mode 100644 pkgs/development/python-modules/flashinfer/default.nix

diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
new file mode 100644
index 000000000000..03e9cd671357
--- /dev/null
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -0,0 +1,128 @@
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
+  packaging,
+  setuptools,
+
+  # nativeBuildInputs
+  cudaPackages,
+  ninja,
+
+  # dependencies
+  click,
+  cuda-bindings,
+  cuda-core,
+  cuda-pathfinder,
+  cuda-tile,
+  einops,
+  nccl4py,
+  numpy,
+  nvidia-cudnn-frontend,
+  nvidia-cutlass-dsl,
+  nvidia-ml-py,
+  requests,
+  tabulate,
+  torch,
+  tqdm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flashinfer-python";
+  version = "0.6.16.post3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "flashinfer-ai";
+    repo = "flashinfer";
+    tag = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-mhmjIX1Whats3JUjrMr27mY7o3DR4D/Wg5XCJrFHqEY=";
+  };
+
+  enableParallelBuilding = true;
+
+  preBuild = ''
+    export MAX_JOBS="$NIX_BUILD_CORES"
+    export FLASHINFER_WORKSPACE_BASE="$TMPDIR/flashinfer-workspace"
+    mkdir -p $FLASHINFER_WORKSPACE_BASE
+  '';
+
+  build-system = [
+    apache-tvm-ffi
+    packaging
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    ninja
+    (lib.getBin cudaPackages.cuda_nvcc)
+  ];
+
+  buildInputs = with cudaPackages; [
+    cccl
+    cuda_cudart
+    libcublas
+    libcurand
+  ];
+
+  env = {
+    TORCH_NVCC_FLAGS = "--maxrregcount=64";
+    FLASHINFER_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
+  };
+
+  pythonRemoveDeps = [
+    # `cuda-python` (github:NVIDIA/cuda-python) is a repository of
+    # various sub-packages and we (nixpkgs) have packaged all of them
+    # in cuda-bindings` `cuda-core` `cuda-pathfinder` `cuda-tile`.
+    # so remove the meta-package entry
+    "cuda-python"
+  ];
+
+  dependencies = [
+    click
+    cuda-bindings
+    cuda-core
+    cuda-pathfinder
+    cuda-tile
+    einops
+    nccl4py
+    numpy
+    nvidia-cudnn-frontend
+    nvidia-cutlass-dsl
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
index f2a9c7d08514..000000000000
--- a/pkgs/development/python-modules/flashinfer/default.nix
+++ /dev/null
@@ -1,128 +0,0 @@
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
-  packaging,
-  setuptools,
-
-  # nativeBuildInputs
-  cudaPackages,
-  ninja,
-
-  # dependencies
-  click,
-  cuda-bindings,
-  cuda-core,
-  cuda-pathfinder,
-  cuda-tile,
-  einops,
-  nccl4py,
-  numpy,
-  nvidia-cudnn-frontend,
-  nvidia-cutlass-dsl,
-  nvidia-ml-py,
-  requests,
-  tabulate,
-  torch,
-  tqdm,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "flashinfer";
-  version = "0.6.16.post3";
-  pyproject = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "flashinfer-ai";
-    repo = "flashinfer";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-mhmjIX1Whats3JUjrMr27mY7o3DR4D/Wg5XCJrFHqEY=";
-  };
-
-  enableParallelBuilding = true;
-
-  preBuild = ''
-    export MAX_JOBS="$NIX_BUILD_CORES"
-    export FLASHINFER_WORKSPACE_BASE="$TMPDIR/flashinfer-workspace"
-    mkdir -p $FLASHINFER_WORKSPACE_BASE
-  '';
-
-  build-system = [
-    apache-tvm-ffi
-    packaging
-    setuptools
-  ];
-
-  nativeBuildInputs = [
-    ninja
-    (lib.getBin cudaPackages.cuda_nvcc)
-  ];
-
-  buildInputs = with cudaPackages; [
-    cccl
-    cuda_cudart
-    libcublas
-    libcurand
-  ];
-
-  env = {
-    TORCH_NVCC_FLAGS = "--maxrregcount=64";
-    FLASHINFER_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
-  };
-
-  pythonRemoveDeps = [
-    # `cuda-python` (github:NVIDIA/cuda-python) is a repository of
-    # various sub-packages and we (nixpkgs) have packaged all of them
-    # in cuda-bindings` `cuda-core` `cuda-pathfinder` `cuda-tile`.
-    # so remove the meta-package entry
-    "cuda-python"
-  ];
-
-  dependencies = [
-    click
-    cuda-bindings
-    cuda-core
-    cuda-pathfinder
-    cuda-tile
-    einops
-    nccl4py
-    numpy
-    nvidia-cudnn-frontend
-    nvidia-cutlass-dsl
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
index a7d68fe28622..ceb58049a738 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -255,6 +255,7 @@ mapAliases {
   filesplit = throw "filesplit has been removed, since it is unmaintained"; # added 2025-08-20
   fints_4 = throw "fints_4 has been removed, migrate to fints"; # added 2026-06-04
   flake8-future-import = throw "'flake8-future-import' has been removed as it was unmaintained upstream"; # Added 2026-03-22
+  flashinfer = warnAlias "'flashinfer' has been renamed to/replaced by 'flashinfer-python'"; # added 2026-08-10
   flask-security-too = throw "'flask-security-too' has been renamed to/replaced by 'flask-security'"; # Converted to throw 2025-10-29
   flask-silk = throw "flask-silk was removed, as it is unmaintained since 2018."; # added 2025-05-25
   flask-themes2 = throw "'flask-themes2' was removed as the only consumer pyload-ng was removed"; # added 2026-03-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9cb0c73e428..8ab3b1da44cc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6131,7 +6131,7 @@ self: super: with self; {
 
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
