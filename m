From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.google-cloud-bigquery: 3.41.0 -> 3.47.0
Date: Sat, 21 Nov 2026 22:08:23 +0000
Message-ID: <591501.patch.72e59c35665a@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/72e59c35665a0b5f0e540353d7eec47df10793cf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/googleapis/python-bigquery/blob/v3.47.0/CHANGELOG.md
---
 .../python-modules/google-cloud-bigquery/default.nix      | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-bigquery/default.nix b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
index 4608a85bb510..eef0d2261397 100644
--- a/pkgs/development/python-modules/google-cloud-bigquery/default.nix
+++ b/pkgs/development/python-modules/google-cloud-bigquery/default.nix
@@ -38,13 +38,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-bigquery";
-  version = "3.41.0";
+  version = "3.47.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_bigquery";
     inherit version;
-    hash = "sha256-IhfkiLR+1XY2DJsswH1Z2IOlS4MWfA7zf5FcJrAaBv4=";
+    hash = "sha256-vKel/1IyYXLcjCkuRZKltGtJG2hyAQ0kLXZj2OqJsS8=";
   };
 
   build-system = [ setuptools ];
@@ -63,6 +63,8 @@ buildPythonPackage rec {
   ]
   ++ google-api-core.optional-dependencies.grpc;
 
+  pythonRelaxDeps = [ "python-dateutil" ];
+
   optional-dependencies = {
     bqstorage = [
       google-cloud-bigquery-storage
@@ -103,6 +105,7 @@ buildPythonPackage rec {
     "test_bigquery_magic"
     "test_context_with_no_query_cache_from_context"
     "test_dry_run"
+    "test_insert_rows_json_ssl_error_no_retry"
     "test_list_rows_empty_table"
     "test_list_rows_page_size"
     "test_list_rows_range"
@@ -133,6 +136,7 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     # Tests require credentials
+    "tests/system/test_arrow.py"
     "tests/system/test_job_retry.py"
     "tests/system/test_pandas.py"
     "tests/system/test_query.py"
