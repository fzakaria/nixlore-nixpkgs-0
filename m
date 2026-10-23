From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flashinfer-jit-cache: fix build for sm75
Date: Fri, 23 Oct 2026 21:31:17 +0000
Message-ID: <578059.patch.8d90cf1f3a94@nixpkgs.nixlore.dev>
In-Reply-To: <578059@nixpkgs.nixlore.dev>
References: <578059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578059/commits/8d90cf1f3a94f11bbb5613180a3b021f1d498b1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../flashinfer-jit-cache/default.nix          |  7 +++++++
 .../fp4-kv-dequantization-sm8x-guard.patch    | 21 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/flashinfer-jit-cache/fp4-kv-dequantization-sm8x-guard.patch

diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
index 18e81e56fd05..b05102f3247c 100644
--- a/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
+++ b/pkgs/development/python-modules/flashinfer-jit-cache/default.nix
@@ -34,6 +34,13 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
+  patches = [
+    # The FP4 KV dequantization module only supports SM >= 8.0, but is added unconditionally.
+    # Building the sm75 provider fails with:
+    #   RuntimeError: No supported CUDA architectures found for major versions [8, 9, 10, 11, 12].
+    ./fp4-kv-dequantization-sm8x-guard.patch
+  ];
+
   build-system = [
     apache-tvm-ffi
     numpy
diff --git a/pkgs/development/python-modules/flashinfer-jit-cache/fp4-kv-dequantization-sm8x-guard.patch b/pkgs/development/python-modules/flashinfer-jit-cache/fp4-kv-dequantization-sm8x-guard.patch
new file mode 100644
index 000000000000..9c2928678550
--- /dev/null
+++ b/pkgs/development/python-modules/flashinfer-jit-cache/fp4-kv-dequantization-sm8x-guard.patch
@@ -0,0 +1,21 @@
+--- a/flashinfer/aot.py
++++ b/flashinfer/aot.py
+@@ -1155,7 +1155,17 @@
+         if has_sm90 or has_sm100 or has_sm103 or has_sm107:
+             jit_specs.append(gen_trtllm_utils_module())
+         # FP4 KV cache quantization/dequantization
+-        jit_specs.append(gen_fp4_kv_dequantization_module())
++        if (
++            has_sm80
++            or has_sm90
++            or has_sm100
++            or has_sm103
++            or has_sm107
++            or has_sm110
++            or has_sm120
++            or has_sm121
++        ):
++            jit_specs.append(gen_fp4_kv_dequantization_module())
+         if has_sm100 or has_sm103 or has_sm110 or has_sm120 or has_sm121:
+             jit_specs.append(gen_fp4_kv_quantization_module())
+ 
