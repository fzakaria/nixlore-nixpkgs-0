From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Mon, 01 Jun 2026 10:16:25 +0000
Message-ID: <526691.patch.e3c2ba141987@nixpkgs.nixlore.dev>
In-Reply-To: <526691@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691/commits/e3c2ba141987754faef733351469bce512dd79cd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/flashinfer-ai/flashinfer/compare/v0.6.4...v0.7.1

Changelog: https://github.com/flashinfer-ai/flashinfer/releases/tag/v0.7.1
---
 .../flashinfer-python/default.nix             | 167 ++++++++++++++----
 1 file changed, 131 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/flashinfer-python/default.nix b/pkgs/development/python-modules/flashinfer-python/default.nix
index 202520941fd1..d438494358fe 100644
--- a/pkgs/development/python-modules/flashinfer-python/default.nix
+++ b/pkgs/development/python-modules/flashinfer-python/default.nix
@@ -1,61 +1,79 @@
-# NOTE: At runtime, FlashInfer will fall back to PyTorch’s JIT compilation if a
-# requested kernel wasn’t pre-compiled in AOT mode, and JIT compilation always
-# requires the CUDA toolkit (via nvcc) to be available.
+# NOTE: Since 0.6.x, upstream no longer pre-compiles kernels here (the AOT half now lives in the
+# separate `flashinfer-jit-cache` distribution). Every kernel is therefore compiled at runtime via
+# PyTorch's JIT, which requires the CUDA toolkit (via nvcc) to be available.
 #
-# This means that if you plan to use flashinfer, you will need to set the
-# environment variable `CUDA_HOME` to `cudatoolkit`.
+# This means that if you plan to use flashinfer, you will need to set the environment variable
+# `CUDA_HOME` to `cudatoolkit`.
 {
   lib,
-  config,
   buildPythonPackage,
   fetchFromGitHub,
+  symlinkJoin,
 
   # build-system
   apache-tvm-ffi,
+  packaging,
   setuptools,
 
   # nativeBuildInputs
-  cmake,
   ninja,
   cudaPackages,
+  writableTmpDirAsHomeHook,
 
   # dependencies
   click,
+  cuda-bindings,
+  cuda-core,
+  cuda-tile,
   einops,
+  nccl4py,
   numpy,
+  nvidia-cudnn-frontend,
+  nvidia-cutlass-dsl,
   nvidia-ml-py,
   requests,
   tabulate,
   torch,
   tqdm,
+
+  # tests
+  mpi4py,
+  numba,
+  nvidia-cutlass,
+  pytestCheckHook,
+  pytest-timeout,
+  responses,
+
+  cudaSupport ? torch.cudaSupport,
 }:
 
-buildPythonPackage (finalAttrs: {
+buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pname = "flashinfer-python";
-  version = "0.6.4";
+  version = "0.7.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "flashinfer-ai";
     repo = "flashinfer";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Hq3oTeEJHRvXwThI8vc06E3Ot/FnPP0sZUfze3ISa2o=";
+    hash = "sha256-rUi9Tj7/PhDNU9W63ycYztFN8HuOcVNE0EgjsMJ5PrU=";
   };
 
   build-system = [
     apache-tvm-ffi
+    packaging
     setuptools
   ];
 
   nativeBuildInputs = [
-    cmake
     ninja
     (lib.getBin cudaPackages.cuda_nvcc)
+    # flashinfer creates its JIT workspace in $HOME at import time
+    writableTmpDirAsHomeHook
   ];
 
-  dontUseCmakeConfigure = true;
-
   buildInputs = with cudaPackages; [
     cccl
     cuda_cudart
@@ -63,45 +81,121 @@ buildPythonPackage (finalAttrs: {
     libcurand
   ];
 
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
+  env = {
+    FLASHINFER_CUDA_ARCH_LIST = lib.concatStringsSep " " torch.cudaCapabilities;
+    # Prevent the build backend from trying to pip-install cuda-tile/NIXL wheels
+    FLASHINFER_BUILD_NO_PIP = "1";
+    # Skip the (best-effort) NIXL-EP submodule build
+    BUILD_NVEP = "0";
+  };
 
   pythonRemoveDeps = [
-    "nvidia-cudnn-frontend"
-    "nvidia-cutlass-dsl"
+    # `cuda-python` is a meta-package pulling in the sub-packages of github:NVIDIA/cuda-python.
+    # Only the ones flashinfer actually imports are substituted below.
+    "cuda-python"
+
+    # Unpackaged. Only provides the optional `nccl.ep` backend of `flashinfer.moe_ep`, which is
+    # probed at runtime.
+    "nccl-extensions"
   ];
   dependencies = [
+    apache-tvm-ffi
     click
+    cuda-bindings
+    cuda-core
+    cuda-tile
     einops
+    nccl4py
+    ninja
     numpy
+    nvidia-cudnn-frontend
+    nvidia-cutlass-dsl
     nvidia-ml-py
+    packaging
     requests
     tabulate
     torch
     tqdm
   ];
 
+  pythonImportsCheck = [ "flashinfer" ];
+
+  nativeCheckInputs = [
+    # nvshmem4py
+    mpi4py
+    numba
+    nvidia-cutlass # pycute
+    pytestCheckHook
+    pytest-timeout
+    responses
+  ];
+
+  preCheck =
+    # Make sure that the installed package (with its `data/` directory) is tested
+    ''
+      rm -rf flashinfer
+    ''
+    # The JIT compiler expects a regular CUDA toolkit layout (`bin/nvcc`, `include`, `lib64`)
+    + ''
+      export CUDA_HOME=${finalAttrs.passthru.cudaHome}
+    ''
+    # Only compile kernels for the GPU available at test time
+    + ''
+      unset FLASHINFER_CUDA_ARCH_LIST
+    '';
+
+  # JIT-compiled modules reference template instantiations that are never called (nor compiled).
+  # This only works with lazy binding, which `bindnow` (`-z now`) breaks: "undefined symbol".
+  hardeningDisable = [ "bindnow" ];
+
+  # The full test suite has >200k (parametrized) tests, each JIT-compiling kernels.
+  # Run the core subset that upstream runs in `scripts/task_jit_run_tests_part1.sh`.
+  enabledTestPaths = [
+    "tests/attention/test_batch_decode_kernels.py"
+    "tests/attention/test_logits_cap.py"
+    "tests/attention/test_sliding_window.py"
+    "tests/attention/test_tensor_cores_decode.py"
+  ];
+
+  disabledTests = [
+    # Flaky: sporadic wrong results / illegal memory access, which then breaks all subsequent tests
+    "test_batch_decode_tensor_cores_with_fast_plan"
+  ];
+
+  # Tests require access to a GPU
+  doCheck = false;
+  passthru = {
+    cudaHome = symlinkJoin {
+      name = "flashinfer-cuda-home";
+      paths = lib.concatMap (p: map (o: p.${o}) (lib.remove "static" p.outputs)) (
+        lib.filter (p: p != null) (
+          with cudaPackages;
+          [
+            cccl
+            cuda_crt
+            cuda_cudart
+            cuda_nvcc
+            libcublas
+            libcurand
+          ]
+        )
+      );
+      postBuild = ''
+        ln -s lib $out/lib64
+      '';
+    };
+
+    gpuCheck = finalAttrs.finalPackage.overrideAttrs {
+      requiredSystemFeatures = [ "cuda" ];
+      doInstallCheck = true;
+    };
+  };
+
   meta = {
-    broken = !torch.cudaSupport || !config.cudaSupport;
+    broken = !cudaSupport;
     homepage = "https://flashinfer.ai/";
+    downloadPage = "https://github.com/flashinfer-ai/flashinfer";
+    changelog = "https://github.com/flashinfer-ai/flashinfer/releases/tag/${finalAttrs.src.tag}";
     description = "Library and kernel generator for Large Language Models";
     longDescription = ''
       FlashInfer is a library and kernel generator for Large Language Models
@@ -111,6 +205,7 @@ buildPythonPackage (finalAttrs: {
       scenarios.
     '';
     license = lib.licenses.asl20;
+    mainProgram = "flashinfer";
     maintainers = with lib.maintainers; [
       breakds
       daniel-fahey
