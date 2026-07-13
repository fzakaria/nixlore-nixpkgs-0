From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.triton.gpuCheck: fix failing tests
Date: Mon, 13 Jul 2026 14:31:56 +0000
Message-ID: <541474.patch.cb1152a48d68@nixpkgs.nixlore.dev>
In-Reply-To: <541474@nixpkgs.nixlore.dev>
References: <541474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541474/commits/cb1152a48d68f17371c0eabfb9695f4e851f1377
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/triton/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 72e8df58f076..7d293b250838 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -226,6 +226,7 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
 
       nativeBuildInputs = [
         (python.withPackages (ps: [
+          ps.expecttest
           ps.scipy
           ps.torchWithCuda
           ps.triton-cuda
@@ -259,6 +260,10 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         # However, this is not the case here, as triton is built with TRITON_OFFLINE_BUILD=1
         # and TRITON_PTXAS_PATH=<path_to_nix_store_ptxas>
         "test_nvidia_tool"
+
+        # Assertion `ctaLayout.getNumOutDims() == rank' failed in
+        # TritonGPUAccelerateMatmul on Blackwell (compute capability 12.0).
+        "test_batched_mxfp"
       ]
       ++ lib.optionals (pythonAtLeast "3.14") [
         # triton.compiler.errors.CompilationError
@@ -276,6 +281,11 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
         "test_temp_var_in_loop"
         "test_tensor_descriptor_rank_reducing_matmul"
         "test_tensor_descriptor_reshape_matmul"
+
+        # Python 3.14 adds an internal __annotate__ function which Triton 3.7
+        # incorrectly includes in the aggregate dependency hash.
+        "test_bound_unused_result"
+        "test_aggregate_with_tuple"
       ];
 
       disabledTestPaths = [
