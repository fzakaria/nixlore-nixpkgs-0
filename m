From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lancedb: 0.39.0 -> 0.40.0
Date: Wed, 14 Oct 2026 15:39:15 +0000
Message-ID: <574039.patch.15d498b620b1@nixpkgs.nixlore.dev>
In-Reply-To: <574039@nixpkgs.nixlore.dev>
References: <574039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574039/commits/15d498b620b129f40857257993ba7b7e350aa669
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/lancedb/default.nix        | 26 ++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
index b02f45815b12..14aafc1da33f 100644
--- a/pkgs/development/python-modules/lancedb/default.nix
+++ b/pkgs/development/python-modules/lancedb/default.nix
@@ -40,7 +40,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lancedb";
-  version = "0.39.0";
+  version = "0.40.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -48,14 +48,14 @@ buildPythonPackage (finalAttrs: {
     owner = "lancedb";
     repo = "lancedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4Sa6LIpUI2Gv0kFxX4ylFkXj9qghMWMvdX/2Cqd4AWM=";
+    hash = "sha256-6L6ayJJaL8nhO+ep9Us1zq+bYDaUashVjmzW1ji8yAk=";
   };
 
   buildAndTestSubdir = "python";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-CAMygfYyQmg5L/IvBdMnUtJ1BT/o2YVN5rY5IiTxRF8=";
+    hash = "sha256-aNTHrXC8Zheg5NG8Ew+jQNRcNLmZeVznzQqQgzRo9+s=";
   };
 
   # `lance-linalg`'s AVX-512 VNNI u8-distance kernels call `_mm512_dpbusd_epi32` /
@@ -76,6 +76,18 @@ buildPythonPackage (finalAttrs: {
 
     substituteInPlace "$lanceDistance/cosine_u8.rs" \
       --replace-fail "return |a, b| unsafe { x86::cosine_u8_accum_avx512_vnni(a, b) };" ""
+  ''
+  # Same for `lance-index`'s pairwise BQ/SQ kernels: make their AVX-512 VNNI dispatch
+  # statically false so that the scalar fallbacks are always used.
+  + ''
+    lanceVector=("$cargoDepsCopy"/source-registry-0/lance-index-*/src/vector)
+
+    substituteInPlace "$lanceVector/bq/pairwise.rs" \
+      --replace-fail "if simd && *x86::HAS_AVX512_VNNI {" "if false {"
+
+    substituteInPlace "$lanceVector/sq/pairwise.rs" \
+      --replace-fail "dim <= MAX_BATCHED_DIM && has_vnni" "false && dim <= MAX_BATCHED_DIM && has_vnni" \
+      --replace-fail "if self.batched {" "if false {"
   '';
 
   build-system = [ rustPlatform.maturinBuildHook ];
@@ -140,6 +152,14 @@ buildPythonPackage (finalAttrs: {
     # Failed: DID NOT RAISE <class 'Exception'>
     "test_merge_insert"
 
+    # Flaky: writes a module next to an already-imported one without invalidating the import caches
+    # ModuleNotFoundError: No module named 'fx_uses_local'
+    "test_local_module_outside_code_warns_at_registration"
+
+    # Runs `python -I` in a subprocess, which ignores PYTHONPATH:
+    # ModuleNotFoundError: No module named 'pyarrow'
+    "test_shared_helpers_construct_state_on_every_path"
+
     # TypeError: FFILanceTableProvider.__datafusion_table_provider__() missing 1 required positional
     # argument: 'session'
     "test_sql_query"
