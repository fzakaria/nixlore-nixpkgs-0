From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flashinfer-jit-cache: replace FP4 dequantization patch with substituteInPlace
Date: Fri, 06 Nov 2026 10:55:21 +0000
Message-ID: <583971.patch.6ce6bcb9bae4@nixpkgs.nixlore.dev>
In-Reply-To: <583971@nixpkgs.nixlore.dev>
References: <583971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583971/commits/6ce6bcb9bae4cc3fbb2d31190f91ae6fcd7899ef
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch guarding the FP4 KV dequantization module (SM >= 8.0 only) depended on surrounding
context and did not apply to other versions (e.g. 0.7.2).
Use a context-independent substitution instead.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../flashinfer-jit-cache/default.nix          | 10 ++++++---
 .../fp4-kv-dequantization-sm8x-guard.patch    | 21 -------------------
 2 files changed, 7 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flashinfer-jit-cache/fp4-kv-dequantization-sm8x-guard.patch

diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
index b05102f3247c..bb4e3a239eeb 100644
--- a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
+++ b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
@@ -34,12 +34,16 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  patches = [
+  postPatch =
     # The FP4 KV dequantization module only supports SM >= 8.0, but is added unconditionally.
     # Building the sm75 provider fails with:
     #   RuntimeError: No supported CUDA architectures found for major versions [8, 9, 10, 11, 12].
-    ./fp4-kv-dequantization-sm8x-guard.patch
-  ];
+    ''
+      substituteInPlace flashinfer/aot.py \
+        --replace-fail \
+          "jit_specs.append(gen_fp4_kv_dequantization_module())" \
+          "if has_sm80 or has_sm90 or has_sm100 or has_sm103 or has_sm107 or has_sm110 or has_sm120 or has_sm121: jit_specs.append(gen_fp4_kv_dequantization_module())"
+    '';
 
   build-system = [
     apache-tvm-ffi
diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/fp4-kv-dequantization-sm8x-guard.patch b/pkgs/development/python-modules/flashinfer-jit-cache/fp4-kv-dequantization-sm8x-guard.patch
deleted file mode 100644
index 9c2928678550..000000000000
--- a/pkgs/development/python-modules/flashinfer-jit-cache/fp4-kv-dequantization-sm8x-guard.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/flashinfer/aot.py
-+++ b/flashinfer/aot.py
-@@ -1155,7 +1155,17 @@
-         if has_sm90 or has_sm100 or has_sm103 or has_sm107:
-             jit_specs.append(gen_trtllm_utils_module())
-         # FP4 KV cache quantization/dequantization
--        jit_specs.append(gen_fp4_kv_dequantization_module())
-+        if (
-+            has_sm80
-+            or has_sm90
-+            or has_sm100
-+            or has_sm103
-+            or has_sm107
-+            or has_sm110
-+            or has_sm120
-+            or has_sm121
-+        ):
-+            jit_specs.append(gen_fp4_kv_dequantization_module())
-         if has_sm100 or has_sm103 or has_sm110 or has_sm120 or has_sm121:
-             jit_specs.append(gen_fp4_kv_quantization_module())
- 
