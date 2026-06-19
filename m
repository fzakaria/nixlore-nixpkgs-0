From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-attn: drop cute/ subdir
Date: Fri, 19 Jun 2026 15:01:58 +0000
Message-ID: <533318.patch.5b0e6488b752@nixpkgs.nixlore.dev>
In-Reply-To: <533318@nixpkgs.nixlore.dev>
References: <533318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533318/commits/5b0e6488b7524099236ef53fd44c6e181be6b2c9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flash-attn/default.nix     | 20 +++---
 .../drop-cutlass-ampere-utils.patch           | 62 -------------------
 2 files changed, 9 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/development/python-modules/flash-attn/drop-cutlass-ampere-utils.patch

diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
index c2c7f85ad870..fec6c8b73c34 100644
--- a/pkgs/development/python-modules/flash-attn/default.nix
+++ b/pkgs/development/python-modules/flash-attn/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  python,
 
   # build-system
   ninja,
@@ -9,9 +10,7 @@
   torch,
 
   # dependencies
-  cuda-bindings,
   einops,
-  nvidia-cutlass-dsl,
 
   # tests
   apex,
@@ -43,11 +42,6 @@ let
       hash = "sha256-IgK517JorAf9ERcimusF20HgnuETBNKgnGaOxWBuV/M=";
     };
 
-    patches = [
-      # cutlass.utils.ampere_helpers was removed from nvidia-cutlass-dsl, this patch is a workaround.
-      ./drop-cutlass-ampere-utils.patch
-    ];
-
     preConfigure = ''
       export MAX_JOBS="$NIX_BUILD_CORES"
       export NVCC_THREADS=2
@@ -83,14 +77,18 @@ let
     ];
 
     dependencies = [
-      # Used in flash_attn/cute/interface.py
-      cuda-bindings
-
       einops
-      nvidia-cutlass-dsl
       torch
     ];
 
+    # The CuTeDSL implementation (flash_attn/cute) is the FlashAttention-4 module,
+    # packaged separately as `flash-attn-4`. Drop the stale snapshot bundled in this
+    # FA2 release so the two packages don't collide on flash_attn/cute/ when a single
+    # environment installs both.
+    postInstall = ''
+      rm -rf "$out/${python.sitePackages}/flash_attn/cute"
+    '';
+
     pythonImportsCheck = [ "flash_attn" ];
 
     nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/flash-attn/drop-cutlass-ampere-utils.patch b/pkgs/development/python-modules/flash-attn/drop-cutlass-ampere-utils.patch
deleted file mode 100644
index b16e85f71cfb..000000000000
--- a/pkgs/development/python-modules/flash-attn/drop-cutlass-ampere-utils.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-diff --git a/flash_attn/cute/ampere_helpers.py b/flash_attn/cute/ampere_helpers.py
-index 839f407..9f74824 100644
---- a/flash_attn/cute/ampere_helpers.py
-+++ b/flash_attn/cute/ampere_helpers.py
-@@ -5,6 +5,15 @@ import cutlass
- import cutlass.cute as cute
- 
- 
-+# Max dynamic shared memory per SM, in bytes (architectural max minus 1 KB reserved for the driver).
-+# Mirrors the values previously exposed by cutlass.utils.ampere_helpers, which was removed in nvidia-cutlass-dsl 4.3.
-+SMEM_CAPACITY = {
-+    "sm80": (164 - 1) * 1024,
-+    "sm86": (100 - 1) * 1024,
-+    "sm89": (100 - 1) * 1024,
-+}
-+
-+
- def get_smem_layout_atom(dtype: Type[cutlass.Numeric], k_dim: int) -> cute.ComposedLayout:
-     dtype_byte = cutlass.const_expr(dtype.width // 8)
-     bytes_per_row = cutlass.const_expr(k_dim * dtype_byte)
-diff --git a/flash_attn/cute/flash_bwd.py b/flash_attn/cute/flash_bwd.py
-index 79f5ee8..be008b1 100644
---- a/flash_attn/cute/flash_bwd.py
-+++ b/flash_attn/cute/flash_bwd.py
-@@ -11,7 +11,6 @@ import cuda.bindings.driver as cuda
- import cutlass
- import cutlass.cute as cute
- from cutlass.cute.nvgpu import cpasync, warp
--import cutlass.utils.ampere_helpers as sm80_utils_basic
- 
- from flash_attn.cute import ampere_helpers as sm80_utils
- from flash_attn.cute import utils
-@@ -125,7 +124,7 @@ class FlashAttentionBackwardSm80:
-         smem_usage_V = n_block_size * head_dim_v * 2
-         smem_usage_QV = (smem_usage_Q + smem_usage_V) if not V_in_regs else max(smem_usage_Q, smem_usage_V)
-         smem_usage = smem_usage_QV + smem_usage_dO + smem_usage_K
--        smem_capacity = sm80_utils_basic.SMEM_CAPACITY["sm80"]
-+        smem_capacity = sm80_utils.SMEM_CAPACITY["sm80"]
-         if smem_usage > smem_capacity:
-             return False
-         return True
-diff --git a/flash_attn/cute/flash_fwd.py b/flash_attn/cute/flash_fwd.py
-index ddd5cfc..cf5ac81 100644
---- a/flash_attn/cute/flash_fwd.py
-+++ b/flash_attn/cute/flash_fwd.py
-@@ -16,7 +16,6 @@ import cutlass
- import cutlass.cute as cute
- from cutlass import const_expr
- from cutlass.cute.nvgpu import cpasync, warp, warpgroup
--import cutlass.utils.ampere_helpers as sm80_utils_basic
- import cutlass.utils.hopper_helpers as sm90_utils_basic
- 
- from flash_attn.cute import ampere_helpers as sm80_utils
-@@ -127,7 +126,7 @@ class FlashAttentionForwardBase:
-         smem_usage_QV = (smem_usage_Q + smem_usage_V) if not Q_in_regs else max(smem_usage_Q, smem_usage_V)
-         smem_usage = smem_usage_QV + smem_usage_K
-         # TODO: sm86 and sm89
--        smem_capacity = sm80_utils_basic.SMEM_CAPACITY["sm80"]
-+        smem_capacity = sm80_utils.SMEM_CAPACITY["sm80"]
-         if smem_usage > smem_capacity:
-             return False
-         # Check if twice the block size is divisible by the number of threads
