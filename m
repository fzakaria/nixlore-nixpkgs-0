From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.narwhals: 2.25.0 -> 2.27.1
Date: Sat, 24 Oct 2026 16:05:01 +0000
Message-ID: <578363.patch.01fec6f6e54c@nixpkgs.nixlore.dev>
In-Reply-To: <578363@nixpkgs.nixlore.dev>
References: <578363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578363/commits/01fec6f6e54cd0dccb22e55df7485187db4560fe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/narwhals-dev/narwhals/releases/tag/v2.27.1
---
 .../python-modules/narwhals/default.nix            | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
index 35096f7f9bea..8407dfa8aa66 100644
--- a/pkgs/development/python-modules/narwhals/default.nix
+++ b/pkgs/development/python-modules/narwhals/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "narwhals";
-  version = "2.25.0";
+  version = "2.27.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "narwhals-dev";
     repo = "narwhals";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zw45xT54D8LeaJRyMxWhFGUBzSmDmLTzpISk2zPSbLY=";
+    hash = "sha256-9YBjXLG7YwwsWgExwfRN4VNVfZjYQLgw1ZIZAuEgmBs=";
   };
 
   postPatch = ''
@@ -81,15 +81,8 @@ buildPythonPackage (finalAttrs: {
     "test_convert_time_zone_to_connection_tz_pyspark"
     "test_replace_time_zone_to_connection_tz_pyspark"
     "test_lazy"
-    # Incompatible with ibis 11
-    "test_unique_3069"
     # DuckDB 1.4.x compatibility - empty result schema handling with PyArrow
     "test_skew_expr"
-    # ibis improvements cause strict XPASS failures (tests expected to fail now pass)
-    "test_empty_scalar_reduction_with_columns"
-    "test_collect_empty"
-    "test_first_last_expr_over_order_by"
-    "test_first_expr_broadcasting"
     # sqlframe improvements cause strict XPASS failures (tests expected to fail now pass)
     "test_unique_expr"
     # sqlframe issues
@@ -98,6 +91,9 @@ buildPythonPackage (finalAttrs: {
     "test_join_duplicate_column_names"
     # PySpark does not yet fully support pandas >= 3.0.0
     "test_backend_version[pyspark[connect]]"
+    # Polars issues
+    "test_length_changing_operand_is_not_scalar"
+    "test_contains_chunked"
   ];
 
   disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
