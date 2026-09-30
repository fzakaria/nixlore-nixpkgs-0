From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.numba: 0.67.0 -> 0.68.1
Date: Wed, 30 Sep 2026 16:47:24 +0000
Message-ID: <568729.patch.4fd3d384af5c@nixpkgs.nixlore.dev>
In-Reply-To: <568729@nixpkgs.nixlore.dev>
References: <568729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568729/commits/4fd3d384af5c4f0c0f60a7519a40df27bf4ce33a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numba/numba/compare/0.67.0...0.68.1

Changelog: https://numba.readthedocs.io/en/stable/release/0.68.1-notes.html
---
 .../python-modules/numba/default.nix          | 119 ++++++++++++++++--
 1 file changed, 106 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index fd1344633587..04a25884a726 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -34,7 +34,8 @@
   # CUDA flags:
   config,
   cudaSupport ? config.cudaSupport,
-  testsWithoutSandbox ? false,
+  # Run the CUDA tests on a machine with a GPU (requires `programs.nix-required-mounts`)
+  doGpuCheck ? false,
   doFullCheck ? false,
 }:
 
@@ -56,7 +57,7 @@ let
       "${addDriverRunpath.driverLink}/lib";
 in
 buildPythonPackage (finalAttrs: {
-  version = "0.67.0";
+  version = "0.68.1";
   pname = "numba";
   pyproject = true;
   __structuredAttrs = true;
@@ -73,7 +74,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/numba/_version.py
     '';
-    hash = "sha256-xQFJSO9kcRwyNx/G/ALQXZWE6+4wL1Dz+5kIDXK5Eow=";
+    hash = "sha256-HGPXdaGtX9sNU9UsLUenazGyf9oUTzD1ocrG+DID+6w=";
   };
 
   patches = lib.optionals cudaSupport [
@@ -118,6 +119,11 @@ buildPythonPackage (finalAttrs: {
   # https://github.com/NixOS/nixpkgs/issues/255262
   preCheck = ''
     cd $out
+  ''
+  # Without a device, numba falls back to compute_50, which CUDA >= 13 does not support:
+  # libnvvm : error: -arch=compute_50 is an unsupported option
+  + lib.optionalString (cudaSupport && cudaPackages.cudaAtLeast "13.0") ''
+    export NUMBA_CUDA_DEFAULT_PTX_CC=7.5
   '';
 
   enabledTestPaths =
@@ -131,16 +137,107 @@ buildPythonPackage (finalAttrs: {
         "${python.sitePackages}/numba/tests/test_usecases.py"
       ];
 
-  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+  pytestFlags = [
+    # pytest's assertion rewriting injects calls that numba cannot compile in nopython mode:
+    # Unknown attribute '_call_reprcompare' of type Module(<module '_pytest.assertion.rewrite'>)
+    "--assert=plain"
+    # pytest's unraisable exception hook prevents some tests from checking stderr
+    "-p"
+    "no:unraisableexception"
+  ];
+
+  disabledTests = [
+    # Assume NUMBA_NUM_THREADS > 1, but checkPhaseThreadLimitHook sets it to 1
+    "TestParforReductionSetNumThreads"
+
+    # Flaky: RuntimeError: Instruction does not dominate all uses!
+    "test_1d_slicing_set_tuple_npm"
+
+    # Requires pip
+    "test_has_no_error"
+
+    # Failed: Unexpected success
+    "test_reproducible_build_jitclass"
+    "test_reproducible_build_recursive_type"
+    "test_reproducible_build_stencil"
+  ]
+  ++ lib.optionals (cudaSupport && cudaPackages.cudaAtLeast "13.0") [
+    # Hardcode compute capabilities that CUDA >= 13 does not support
+    "test_fp16_abs_ptx"
+    "test_fp16_binary_ptx"
+    "test_fp16_comparison_ptx"
+    "test_fp16_inplace_binary_ptx"
+    "test_fp16_int8_comparison_ptx"
+    "test_fp16_neg_ptx"
+    "test_get_arch_option"
+    "test_habs_ptx"
+    "test_hadd_ptx"
+    "test_hfma_ptx"
+    "test_hmul_ptx"
+    "test_hneg_ptx"
+    "test_hsub_ptx"
+    "test_linker_basic"
+    "test_mixed_fp16_comparison_promotion_ptx"
+    "test_nanosleep"
+    "test_nvvm_compile_nullary_option"
+    "test_tanhf_compile_ptx"
+
+    # AssertionError: 'red.add.f64' not found in [PTX]
+    # Recent NVVM emits atom.global.add.f64 instead
+    "test_atomic_add_double"
+  ]
+  ++ lib.optionals doGpuCheck [
+    # NotImplementedError: (3, 14)
+    "TestDebugOutput"
+
+    # TypingError: Unknown attribute 'append' of type list(undefined)
+    "test_fancy_creation_readout"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # captured stderr: Fatal Python error: Segmentation fault
     "test_sum1d_pyobj"
   ];
 
-  disabledTestPaths = lib.optionals (!testsWithoutSandbox) [
-    # See NOTE near passthru.tests.withoutSandbox
+  disabledTestPaths = [
+    # Module-level helper functions named test_* are not tests:
+    # fixture 'b' not found
+    "${python.sitePackages}/numba/tests/test_copy_propagate.py::test_will_propagate"
+    "${python.sitePackages}/numba/tests/test_copy_propagate.py::test_wont_propagate"
+    "${python.sitePackages}/numba/tests/test_parfors.py::test_call_hoisting_outcall"
+    "${python.sitePackages}/numba/tests/test_remove_dead.py::test_will_propagate"
+    "${python.sitePackages}/numba/tests/test_tracing.py::test"
+  ]
+  ++ lib.optionals (!doGpuCheck) [
+    # Require a GPU, see passthru.tests.gpuCheck
     "${python.sitePackages}/numba/cuda/tests"
+  ]
+  ++ lib.optionals doGpuCheck [
+    # Module-level helper functions named test_* are not tests:
+    # fixture 'r' not found
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_intrinsics.py::test_multiple_hcmp_1"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_intrinsics.py::test_multiple_hcmp_2"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_intrinsics.py::test_multiple_hcmp_3"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_intrinsics.py::test_multiple_hcmp_4"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_intrinsics.py::test_multiple_hcmp_5"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_operator.py::test_multiple_hcmp_1"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_operator.py::test_multiple_hcmp_2"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_operator.py::test_multiple_hcmp_3"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_operator.py::test_multiple_hcmp_4"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_operator.py::test_multiple_hcmp_5"
+
+    # Two-argument max/min fail to compile on CUDA:
+    # TypeError: Signature mismatch: 2 argument types given, but function takes 1 arguments
+    # https://github.com/numba/numba/issues/10753
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_cuda_array_interface.py::TestCudaArrayInterface::test_gufunc_arg"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_datetime.py::TestCudaDateTime::test_gufunc"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_gufunc.py"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_gufunc_scalar.py"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_minmax.py"
+    "${python.sitePackages}/numba/cuda/tests/cudapy/test_reduction.py::TestReduction::test_max_reduce"
   ];
 
+  requiredSystemFeatures = lib.optionals doGpuCheck [ "cuda" ];
+
   pythonImportsCheck = [ "numba" ];
 
   passthru.testers.cuda-detect =
@@ -151,18 +248,14 @@ buildPythonPackage (finalAttrs: {
         cuda.detect()
       '';
   passthru.tests = {
-    # CONTRIBUTOR NOTE: numba also contains CUDA tests, though these cannot be run in
-    # this sandbox environment. Consider building the derivation below with
-    # --no-sandbox to get a view of how many tests succeed outside the sandbox.
-    withoutSandbox = numba.override {
-      doFullCheck = true;
+    gpuCheck = numba.override {
       cudaSupport = true;
-      testsWithoutSandbox = true;
+      doFullCheck = true;
+      doGpuCheck = true;
     };
     withSandbox = numba.override {
       cudaSupport = false;
       doFullCheck = true;
-      testsWithoutSandbox = false;
     };
   };
 
