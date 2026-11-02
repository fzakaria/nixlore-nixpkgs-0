From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylance: 14.0.1 -> 14.0.2
Date: Mon, 02 Nov 2026 14:14:33 +0000
Message-ID: <582245.patch.4ed9ce724671@nixpkgs.nixlore.dev>
In-Reply-To: <582245@nixpkgs.nixlore.dev>
References: <582245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582245/commits/4ed9ce724671b4832314f258446b0b390a1c3c81
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lancedb/lance/compare/v14.0.1...v14.0.2

Changelog: https://github.com/lancedb/lance/releases/tag/v14.0.2
---
 .../python-modules/pylance/default.nix          | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index 733c88f79c4e..480a9b74e9be 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylance";
-  version = "14.0.1";
+  version = "14.0.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     owner = "lancedb";
     repo = "lance";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jq/IxDX/wCJJC8UGX8DRMhEqlDUzt1bsdYDUwaPzb5A=";
+    hash = "sha256-EGj0kF4x3+Oor1mD/E+QxgViCU7X8okX3cSOUNy7KD4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
@@ -57,7 +57,7 @@ buildPythonPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-fKlCE50hAsMGB3v2tV+HOQ3BrDDBLALdDc5Ooj/BOqM=";
+    hash = "sha256-pfTNiy+5dAP/VB+kjv5IjtEFEWhR8lUK9L7mcze0dMA=";
   };
 
   # `lance-linalg`'s AVX-512 VNNI u8-distance kernels call `_mm512_dpbusd_epi32` /
@@ -179,17 +179,6 @@ buildPythonPackage (finalAttrs: {
 
     # Flaky (AssertionError)
     "test_index_cache_size"
-
-    # OSError: LanceError(IO): Failed to initialize default tokenizer:
-    # An invalid argument was passed:
-    # 'LinderaError { kind: Parse, source: failed to build tokenizer: LinderaError(kind=Io, source=No such file or directory (os error 2)) }', /build/source/rust/lance-index/src/scalar/inverted/tokenizer/lindera.rs:63:21
-    "test_lindera_load_config_fallback"
-
-    # OSError: LanceError(IO): Failed to load tokenizer config
-    "test_indexed_filter_with_fts_index_with_lindera_ipadic_jp_tokenizer"
-    "test_lindera_ipadic_jp_tokenizer_bin_user_dict"
-    "test_lindera_ipadic_jp_tokenizer_csv_user_dict"
-    "test_lindera_load_config_priority"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # OSError: LanceError(IO): Resources exhausted: Failed to allocate additional 1245184 bytes for ExternalSorter[0]...
