From: "Conroy Cheers" <conroy@corncheese.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.vllm: fix rocm build
Date: Sat, 07 Feb 2026 15:44:31 +0000
Message-ID: <487987.patch.91efa84c24b0@nixpkgs.nixlore.dev>
In-Reply-To: <487987@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987/commits/91efa84c24b0984da4f7b8a1d06c662ea96f896d
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...up.py-nix-support-respect-cmakeFlags.patch |  3 +-
 .../vllm/0006-drop-rocm-extra-reqs.patch      | 20 ++++++
 .../python-modules/vllm/default.nix           | 68 +++++++++++++++++--
 3 files changed, 86 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch

diff --git a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
index fdcd53e8beee..0766a6f4caf1 100644
--- a/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
+++ b/pkgs/development/python-modules/vllm/0002-setup.py-nix-support-respect-cmakeFlags.patch
@@ -8,12 +8,13 @@ index e9b36e2a2..bc9e2f1e3 100644
  
 +import os
 +import json
++import shlex
 +
 +if "NIX_ATTRS_JSON_FILE" in os.environ:
 +    with open(os.environ["NIX_ATTRS_JSON_FILE"], "r") as f:
 +        NIX_ATTRS = json.load(f)
 +else:
-+    NIX_ATTRS = { "cmakeFlags": os.environ.get("cmakeFlags", "").split() }
++    NIX_ATTRS = { "cmakeFlags": shlex.split(os.environ.get("cmakeFlags", "")) }
 +
  
  def load_module_from_path(module_name, path):
diff --git a/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch b/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch
new file mode 100644
index 000000000000..762cec20f976
--- /dev/null
+++ b/pkgs/development/python-modules/vllm/0006-drop-rocm-extra-reqs.patch
@@ -0,0 +1,20 @@
+diff --git a/requirements/rocm.txt b/requirements/rocm.txt
+index 375f0a019..04a59dc3b 100644
+--- a/requirements/rocm.txt
++++ b/requirements/rocm.txt
+@@ -9,4 +9,2 @@ ray[cgraph]>=2.48.0 # Ray Compiled Graph, required for pipeline parallelism in V1.
+ peft
+-pytest-asyncio
+-tensorizer==2.10.1
+ packaging>=24.2
+@@ -12,6 +10,2 @@ tensorizer==2.10.1
+ packaging>=24.2
+-setuptools>=77.0.3,<80.0.0
+-setuptools-scm>=8
+-runai-model-streamer[s3,gcs]==0.15.3
+-conch-triton-kernels==1.2.1
+ timm>=1.0.17
+ grpcio-tools>=1.76.0
+@@ -17,2 +13,1 @@ conch-triton-kernels==1.2.1
+ timm>=1.0.17
+-grpcio-tools>=1.76.0
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 30b05b17a6da..eb41669e5363 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -27,15 +27,18 @@
 
   # dependencies
   aioprometheus,
+  amdsmi,
   anthropic,
   bitsandbytes,
   blake3,
   cachetools,
   cbor2,
   compressed-tensors,
+  datasets,
   depyf,
   einops,
   fastapi,
+  flash-attn,
   gguf,
   grpcio,
   grpcio-reflection,
@@ -58,6 +61,7 @@
   outlines,
   pandas,
   partial-json-parser,
+  peft,
   prometheus-fastapi-instrumentator,
   py-cpuinfo,
   pyarrow,
@@ -70,11 +74,13 @@
   sentencepiece,
   setproctitle,
   tiktoken,
+  timm,
   tokenizers,
   torch,
   torchaudio,
   torchvision,
   transformers,
+  triton-kernels,
   uvicorn,
   xformers,
   xgrammar,
@@ -294,7 +300,7 @@ let
     else if cudaSupport then
       gpuArchWarner supportedCudaCapabilities unsupportedCudaCapabilities
     else if rocmSupport then
-      rocmPackages.clr.gpuTargets
+      rocmPackages.clr.localGpuTargets or rocmPackages.clr.gpuTargets
     else
       throw "No GPU targets specified"
   );
@@ -311,6 +317,24 @@ let
     libcublas
   ];
 
+  # Torch's C++ headers include `thrust/complex.h` when built with ROCm, but
+  # rocThrust isn't reliably pulled into the compile include path.
+  rocmThrustIncludeTree =
+    if rocmSupport then
+      symlinkJoin {
+        name = "vllm-rocm-thrust-includes";
+        paths = with rocmPackages; [
+          rocthrust
+          rocprim
+          hipcub
+        ];
+      }
+    else
+      null;
+
+  # `setup.py` consumes `cmakeFlags` via Python's `str.split()`, so we must avoid spaces here.
+  rocmExtraIncludeFlags = lib.optionalString rocmSupport "-I${rocmThrustIncludeTree}/include";
+
   # Some packages are not available on all platforms
   nccl = shouldUsePkg (cudaPackages.nccl or null);
 
@@ -338,6 +362,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     ./0002-setup.py-nix-support-respect-cmakeFlags.patch
     ./0003-propagate-pythonpath.patch
     ./0005-drop-intel-reqs.patch
+    ./0006-drop-rocm-extra-reqs.patch
   ];
 
   postPatch = ''
@@ -413,6 +438,16 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
         rocprim
         hipsparse
         hipblas
+        rocrand
+        hiprand
+        rocblas
+        miopen-hip
+        hipfft
+        hipcub
+        hipsolver
+        rocsolver
+        hipblaslt
+        rocm-runtime
       ]
     )
     ++ lib.optionals stdenv.cc.isClang [
@@ -485,6 +520,14 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     cupy
     flashinfer
     nvidia-ml-py
+  ]
+  ++ lib.optionals rocmSupport [
+    rocmPackages.rocminfo
+    amdsmi
+    datasets
+    flash-attn
+    peft
+    timm
   ];
 
   optional-dependencies = {
@@ -513,6 +556,10 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     (lib.cmakeFeature "CAFFE2_USE_CUDNN" "ON")
     (lib.cmakeFeature "CAFFE2_USE_CUFILE" "ON")
     (lib.cmakeFeature "CUTLASS_ENABLE_CUBLAS" "ON")
+  ]
+  ++ lib.optionals rocmSupport [
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" rocmExtraIncludeFlags)
+    (lib.cmakeFeature "CMAKE_HIP_FLAGS" rocmExtraIncludeFlags)
   ];
 
   env =
@@ -523,9 +570,10 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     }
     // lib.optionalAttrs rocmSupport {
       VLLM_TARGET_DEVICE = "rocm";
-      # Otherwise it tries to enumerate host supported ROCM gfx archs, and that is not possible due to sandboxing.
-      PYTORCH_ROCM_ARCH = lib.strings.concatStringsSep ";" rocmPackages.clr.gpuTargets;
-      ROCM_HOME = "${rocmPackages.clr}";
+      PYTORCH_ROCM_ARCH = gpuTargetString;
+      # vLLM's CMake logic checks `ROCM_PATH` to decide whether HIP/ROCm is available.
+      ROCM_PATH = "${rocmPackages.clr}";
+      TRITON_KERNELS_SRC_DIR = "${lib.getDev triton-kernels}/python/triton_kernels/triton_kernels";
     }
     // lib.optionalAttrs cpuSupport {
       VLLM_TARGET_DEVICE = "cpu";
@@ -540,6 +588,18 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
 
   pythonRelaxDeps = true;
 
+  makeWrapperArgs = lib.optionals rocmSupport [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath (
+      map lib.getLib [
+        rocmPackages.clr
+        rocmPackages.rocm-runtime
+      ]
+    ))
+  ];
+
   pythonImportsCheck = [ "vllm" ];
 
   passthru = {
