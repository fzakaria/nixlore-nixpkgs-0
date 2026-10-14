From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-resiliency-ext: fix, run tests
Date: Wed, 14 Oct 2026 16:30:24 +0000
Message-ID: <574054.patch.feb680f99324@nixpkgs.nixlore.dev>
In-Reply-To: <574054@nixpkgs.nixlore.dev>
References: <574054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574054/commits/feb680f993242f4c20538349d9494aa2b72a5bdc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../nvidia-resiliency-ext/default.nix         | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix b/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix
index 1d2010d94106..7b2306b939a8 100644
--- a/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix
+++ b/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix
@@ -4,6 +4,8 @@
   buildPythonPackage,
   cudaPackages,
   fetchFromGitHub,
+  bash,
+  symlinkJoin,
 
   # build-system
   grpcio-tools,
@@ -36,6 +38,7 @@
   slack-sdk,
 
   # tests
+  addBinToPathHook,
   pytestCheckHook,
 
   cudaSupport ? config.cudaSupport,
@@ -59,6 +62,12 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
       --replace-fail \
         "grpcio-tools>=1.76.0,<1.77.0" \
         "grpcio-tools"
+  ''
+  # FileNotFoundError: [Errno 2] No such file or directory: '/bin/bash'
+  + ''
+    substituteInPlace tests/fault_tolerance/unit/test_scheduler_segment_health.py \
+      --replace-fail "/bin/bash" "${lib.getExe bash}" \
+      --replace-fail "/bin/sleep" "sleep"
   '';
 
   build-system = [
@@ -69,6 +78,20 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     setuptools
   ];
 
+  # build.py looks for cupti.h and libcupti.so under $CUDA_PATH to build the CUPTI extension
+  env.CUDA_PATH = symlinkJoin {
+    name = "cuda-cupti-joined";
+    paths = with cudaPackages; [
+      (lib.getInclude cuda_cupti)
+      (lib.getLib cuda_cupti)
+    ];
+  };
+
+  buildInputs = with cudaPackages; [
+    cuda_cudart # cuda_runtime_api.h
+    cuda_cupti
+  ];
+
   dependencies = [
     defusedxml
     fastapi
@@ -100,9 +123,24 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
   pythonImportsCheck = [ "nvidia_resiliency_ext" ];
 
   nativeCheckInputs = [
+    # Tests invoke `ft_launcher`
+    addBinToPathHook
     pytestCheckHook
   ];
 
+  # Most of the test suite requires GPUs and/or a distributed setup
+  enabledTestPaths = [
+    "tests/fault_tolerance/unit"
+    "tests/shared_utils"
+  ];
+
+  passthru.gpuCheck = finalAttrs.finalPackage.overrideAttrs {
+    requiredSystemFeatures = [ "cuda" ];
+    enabledTestPaths = [
+      "tests/straggler/unit"
+    ];
+  };
+
   meta = {
     description = "Python package for framework developers and users to implement fault-tolerant features";
     homepage = "https://github.com/NVIDIA/nvidia-resiliency-ext";
