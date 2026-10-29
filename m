From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.transformer-engine: add gpuCheck
Date: Thu, 29 Oct 2026 17:51:44 +0000
Message-ID: <580609.patch.f43a9f0e8cfd@nixpkgs.nixlore.dev>
In-Reply-To: <580609@nixpkgs.nixlore.dev>
References: <580609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580609/commits/f43a9f0e8cfd18883d7fd071905ddf86078a1361
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost all of upstream's tests need a GPU, so `doCheck` stays off. The
gpuCheck runs a few of upstream's PyTorch tests against the built
package, without rebuilding it:

- fused attention checked against the unfused implementation;
- fused attention captured in a CUDA graph, and the cache of cuDNN
  graphs fused attention uses;
- torch.compile.

Without FusedAttention, those tests would skip or run on another
backend instead of failing, so the check first requires FusedAttention
to be available on GPUs that support it (compute capability 8.0 and
newer).

A crash at process exit fails the check too: pytestCheckHook fails when
pytest dies from a signal. The selected tests share one pytest process,
whose exit tears down the graph caches and NVRTC modules most of them
created. Crashes like that were fixed by backporting
NVIDIA/TransformerEngine#3733 and by cudnn-frontend 1.32.0.

The tests need PyTorch, so the gpuCheck exists only when withPytorch is
set.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../transformer-engine/default.nix            | 79 +++++++++++++++++--
 1 file changed, 72 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/transformer-engine/default.nix b/pkgs/development/python-modules/transformer-engine/default.nix
index 9bbaae4da1b5..96d4c3f783d6 100644
--- a/pkgs/development/python-modules/transformer-engine/default.nix
+++ b/pkgs/development/python-modules/transformer-engine/default.nix
@@ -39,7 +39,9 @@
   onnxscript,
 
   # passthru
+  pytestCheckHook,
   transformer-engine,
+  writableTmpDirAsHomeHook,
 
   cudaSupport ? config.cudaSupport,
   cudaCapabilities ?
@@ -61,6 +63,7 @@ let
     getInclude
     getLib
     optional
+    optionalAttrs
     optionalString
     optionals
     strings
@@ -320,13 +323,75 @@ buildPythonPackage.override { stdenv = backendStdenv; } (finalAttrs: {
   # Almost all tests require GPU access
   doCheck = false;
 
-  passthru.tests = {
-    withOutNcclEp = transformer-engine.override { withNcclEp = false; };
-    withMpi = transformer-engine.override { withMpi = true; };
-    withPytorch = transformer-engine.override { withPytorch = true; };
-    withJax = transformer-engine.override { withJax = true; };
-    withNvshmem = transformer-engine.override { withNvshmem = true; };
-    withCusolvermp = transformer-engine.override { withCusolvermp = true; };
+  passthru = {
+    tests = {
+      withOutNcclEp = transformer-engine.override { withNcclEp = false; };
+      withMpi = transformer-engine.override { withMpi = true; };
+      withPytorch = transformer-engine.override { withPytorch = true; };
+      withJax = transformer-engine.override { withJax = true; };
+      withNvshmem = transformer-engine.override { withNvshmem = true; };
+      withCusolvermp = transformer-engine.override { withCusolvermp = true; };
+    };
+  }
+  // optionalAttrs withPytorch {
+    # Runs some of upstream's PyTorch tests against this build, without rebuilding it:
+    # - fused attention, checked against the unfused implementation;
+    # - fused attention captured in a CUDA graph, and the cache of cuDNN graphs fused attention uses;
+    # - torch.compile.
+    # Without FusedAttention those tests would skip or run on another backend instead of failing, so
+    # the check first requires it on GPUs that support it (compute capability 8.0 and newer).
+    # A crash at process exit also fails the check.
+    gpuCheck = backendStdenv.mkDerivation {
+      pname = "${finalAttrs.pname}-gpu-check";
+      inherit (finalAttrs) version src;
+
+      requiredSystemFeatures = [ "cuda" ];
+
+      nativeBuildInputs = [ (python.withPackages (_: [ finalAttrs.finalPackage ])) ];
+
+      dontConfigure = true;
+      dontBuild = true;
+
+      installPhase = ''
+        touch "$out"
+      '';
+
+      doInstallCheck = true;
+      nativeInstallCheckInputs = [
+        pytestCheckHook
+        writableTmpDirAsHomeHook
+      ];
+
+      # pytestCheckHook runs preCheck, not preInstallCheck.
+      # From the source root, `python -m pytest` would import the source's `transformer_engine`
+      # instead of the installed one.
+      preCheck = ''
+        cd tests/pytorch
+      ''
+      # Fail, rather than skip, when FusedAttention is unavailable on a GPU that supports it
+      + ''
+        ${python.interpreter} - <<'EOF'
+        import torch
+        from utils import ModelConfig, get_available_attention_backends
+
+        if torch.cuda.get_device_capability() >= (8, 0):
+            (_, fused, _), _, fused_backends = get_available_attention_backends(
+                ModelConfig(2, 512, 8, 64), qkv_dtype=torch.bfloat16, qkv_layout="bshd_bshd_bshd"
+            )
+            assert fused and fused_backends, "FusedAttention is unavailable for a BF16 config it supports on sm80+"
+        EOF
+      '';
+
+      enabledTestPaths = [
+        "test_cuda_graphs.py::test_make_graphed_callables_with_dot_product_attention"
+        "test_torch_compile.py"
+        # test_dot_product_attention leaves NVTE_{FLASH,FUSED,UNFUSED}_ATTN set for the last backend
+        # it ran, which test_cuda_graphs.py would otherwise run with, so it comes last. Upstream runs
+        # each test file in its own pytest process.
+        "attention/test_attention.py::test_fused_attn_graph_cache"
+        "attention/test_attention.py::test_dot_product_attention"
+      ];
+    };
   };
 
   meta = {
