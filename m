From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.flashinfer: 0.6.4 -> 0.6.16.post3
Date: Mon, 10 Aug 2026 16:38:05 +0000
Message-ID: <551189.patch.17d42be8ccd2@nixpkgs.nixlore.dev>
In-Reply-To: <551189@nixpkgs.nixlore.dev>
References: <551189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551189/commits/17d42be8ccd272eabc013ebdf07beba04e6e2160
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flashinfer/default.nix     | 67 +++++++++++--------
 1 file changed, 38 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
index 795db6d46c0b..f2a9c7d08514 100644
--- a/pkgs/development/python-modules/flashinfer/default.nix
+++ b/pkgs/development/python-modules/flashinfer/default.nix
@@ -12,17 +12,24 @@
 
   # build-system
   apache-tvm-ffi,
+  packaging,
   setuptools,
 
   # nativeBuildInputs
-  cmake,
-  ninja,
   cudaPackages,
+  ninja,
 
   # dependencies
   click,
+  cuda-bindings,
+  cuda-core,
+  cuda-pathfinder,
+  cuda-tile,
   einops,
+  nccl4py,
   numpy,
+  nvidia-cudnn-frontend,
+  nvidia-cutlass-dsl,
   nvidia-ml-py,
   requests,
   tabulate,
@@ -32,30 +39,37 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flashinfer";
-  version = "0.6.4";
+  version = "0.6.16.post3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "flashinfer-ai";
     repo = "flashinfer";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Hq3oTeEJHRvXwThI8vc06E3Ot/FnPP0sZUfze3ISa2o=";
+    hash = "sha256-mhmjIX1Whats3JUjrMr27mY7o3DR4D/Wg5XCJrFHqEY=";
   };
 
+  enableParallelBuilding = true;
+
+  preBuild = ''
+    export MAX_JOBS="$NIX_BUILD_CORES"
+    export FLASHINFER_WORKSPACE_BASE="$TMPDIR/flashinfer-workspace"
+    mkdir -p $FLASHINFER_WORKSPACE_BASE
+  '';
+
   build-system = [
     apache-tvm-ffi
+    packaging
     setuptools
   ];
 
   nativeBuildInputs = [
-    cmake
     ninja
     (lib.getBin cudaPackages.cuda_nvcc)
   ];
 
-  dontUseCmakeConfigure = true;
-
   buildInputs = with cudaPackages; [
     cccl
     cuda_cudart
@@ -63,35 +77,30 @@ buildPythonPackage (finalAttrs: {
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
+    TORCH_NVCC_FLAGS = "--maxrregcount=64";
+    FLASHINFER_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
+  };
 
   pythonRemoveDeps = [
-    "nvidia-cudnn-frontend"
-    "nvidia-cutlass-dsl"
+    # `cuda-python` (github:NVIDIA/cuda-python) is a repository of
+    # various sub-packages and we (nixpkgs) have packaged all of them
+    # in cuda-bindings` `cuda-core` `cuda-pathfinder` `cuda-tile`.
+    # so remove the meta-package entry
+    "cuda-python"
   ];
+
   dependencies = [
     click
+    cuda-bindings
+    cuda-core
+    cuda-pathfinder
+    cuda-tile
     einops
+    nccl4py
     numpy
+    nvidia-cudnn-frontend
+    nvidia-cutlass-dsl
     nvidia-ml-py
     requests
     tabulate
