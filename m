From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vllm: fix build on aarch64-linux
Date: Mon, 07 Dec 2026 16:29:27 +0000
Message-ID: <598815.patch.416b8deb0664@nixpkgs.nixlore.dev>
In-Reply-To: <598815@nixpkgs.nixlore.dev>
References: <598815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598815/commits/416b8deb066484ad2ee6f8916df812e3acbc1710
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/vllm/default.nix           | 40 +++++++++++++++----
 1 file changed, 33 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 8b14479fa0c3..bbfe8df10a88 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -288,6 +288,30 @@ let
 
   cpuSupport = !cudaSupport && !rocmSupport && !emptyDevice;
 
+  # On aarch64-linux, vLLM's CPU backend builds oneDNN with the Arm Compute Library (ACL) backend.
+  # Both are pinned in cmake/cpu_extension.cmake (oneDNN v3.13 requires ACL >= 53.1).
+  useAcl = cpuSupport && stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux;
+
+  arm-compute-library-src = fetchFromGitHub {
+    name = "arm-compute-library-source";
+    owner = "ARM-software";
+    repo = "ComputeLibrary";
+    tag = "v52.6.0";
+    hash = "sha256-b2PByi5o2A/Ov9+j7bRUsVCWji8oUQz4CgACVi1isBg=";
+  };
+
+  oneDnnSrc =
+    if useAcl then
+      fetchFromGitHub {
+        name = "onednn-aarch64-source";
+        owner = "uxlfoundation";
+        repo = "oneDNN";
+        rev = "9c5be1cc59e368aebf0909e6cf20f981ea61462a";
+        hash = "sha256-1JfqHTkW03MQgujGmgGN21IgihVtM1dqlV7UZHYzY4g=";
+      }
+    else
+      onednn.src;
+
   # https://github.com/pytorch/pytorch/blob/v2.9.1/torch/utils/cpp_extension.py#L2407-L2410
   supportedTorchCudaCapabilities =
     let
@@ -660,9 +684,9 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       name = "cuda-merged-${cudaPackages.cudaMajorMinorVersion}";
       paths = builtins.concatMap getAllOutputs mergedCudaLibraries;
     }}")
-    (lib.cmakeFeature "CAFFE2_USE_CUDNN" "ON")
-    (lib.cmakeFeature "CAFFE2_USE_CUFILE" "ON")
-    (lib.cmakeFeature "CUTLASS_ENABLE_CUBLAS" "ON")
+    (lib.cmakeBool "CAFFE2_USE_CUDNN" true)
+    (lib.cmakeBool "CAFFE2_USE_CUFILE" true)
+    (lib.cmakeBool "CUTLASS_ENABLE_CUBLAS" true)
   ];
 
   env = {
@@ -687,7 +711,7 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
   // lib.optionalAttrs cpuSupport {
     VLLM_TARGET_DEVICE = "cpu";
     VLLM_VERSION_OVERRIDE = "${finalAttrs.version}+cpu";
-    FETCHCONTENT_SOURCE_DIR_ONEDNN = "${onednn.src}";
+    FETCHCONTENT_SOURCE_DIR_ONEDNN = oneDnnSrc.outPath;
   }
   // lib.optionalAttrs emptyDevice {
     VLLM_TARGET_DEVICE = "empty";
@@ -697,6 +721,11 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
     # See: https://github.com/vllm-project/vllm/blob/v0.7.1/setup.py#L75-L109
     # There's also NVCC_THREADS but Nix/Nixpkgs doesn't really have this concept.
     export MAX_JOBS="$NIX_BUILD_CORES"
+  ''
+  # ACL is built in-tree (into $ACL_ROOT_DIR/build), so it needs a writable copy
+  + lib.optionalString useAcl ''
+    cp -r --no-preserve=mode ${arm-compute-library-src} "$NIX_BUILD_TOP/arm_compute-src"
+    export ACL_ROOT_DIR="$NIX_BUILD_TOP/arm_compute-src"
   '';
 
   pythonImportsCheck = [ "vllm" ];
@@ -741,9 +770,6 @@ buildPythonPackage.override { stdenv = torch.stdenv; } (finalAttrs: {
       LunNova # esp. for ROCm
     ];
     badPlatforms = [
-      # error: could not find git for clone of arm_compute-populate
-      "aarch64-linux"
-
       # CMake Error at cmake/cpu_extension.cmake:188 (message):
       #   vLLM CPU backend requires AVX512, AVX2, Power9+ ISA, S390X ISA, ARMv8 or
       #   RISC-V support.
