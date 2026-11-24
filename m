From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.datalad-next: 2025-07-04 -> 2026-11-11
Date: Tue, 24 Nov 2026 14:42:35 +0000
Message-ID: <592601.patch.fafa7ae2ef95@nixpkgs.nixlore.dev>
In-Reply-To: <592601@nixpkgs.nixlore.dev>
References: <592601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592601/commits/fafa7ae2ef95c15bc273f4d88839c84fe7ae02e3
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unbreak, switch source, use datalad-core

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/datalad-next/default.nix   | 68 ++++++++++++-------
 1 file changed, 42 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
index 77c983207519..aa66b2447cd7 100644
--- a/pkgs/development/python-modules/datalad-next/default.nix
+++ b/pkgs/development/python-modules/datalad-next/default.nix
@@ -2,7 +2,7 @@
   lib,
   annexremote,
   buildPythonPackage,
-  datalad,
+  datalad-core,
   datasalad,
   distutils,
   fetchFromGitHub,
@@ -25,18 +25,25 @@
 
 buildPythonPackage {
   pname = "datalad-next";
-  version = "1.6.0-unstable-2025-07-04";
+  version = "1.6.0-unstable-2026-11-11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "datalad";
     repo = "datalad-next";
-    rev = "2d2b1526c1e396964dd3ffdbb37597adefe7682d";
-    hash = "sha256-47cRxaxOGzR6hDfiW2hS3MNHp2aP9rxtWNxV+33PPfs=";
+    rev = "0bd61817041b4be298055fa687a0b82c8231a3ad";
+    hash = "sha256-uuLempOqrEVuDkb8Bzut+kjH27NdRK0vpXDoPZmcNsY=";
   };
 
   env.SETUPTOOLS_SCM_PRETEND_VERSION = "1.6.0";
 
+  # add "flaky" as marker, since `strict-markers` is enabled
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace-fail \
+        '"without_http_proxy",' \
+        '"without_http_proxy",  "flaky",'
+  '';
+
   nativeBuildInputs = [ git ];
 
   build-system = [
@@ -47,7 +54,7 @@ buildPythonPackage {
   dependencies = [
     annexremote
     datasalad
-    datalad
+    datalad-core
     humanize
     more-itertools
   ];
@@ -60,7 +67,7 @@ buildPythonPackage {
   };
 
   nativeCheckInputs = [
-    datalad
+    datalad-core
     git-annex
     openssh
     psutil
@@ -70,26 +77,30 @@ buildPythonPackage {
     writableTmpDirAsHomeHook
   ];
 
+  pytestFlags = [
+    "-Wignore::DeprecationWarning"
+  ];
+
   disabledTests = [
     # remotes available after datalad-next install (through `console_scripts`), but not yet in $PATH during test
-    "test_uncurl_addurl_unredirected"
-    "test_uncurl"
-    "test_uncurl_ria_access"
-    "test_uncurl_store"
-    "test_uncurl_remove"
-    "test_uncurl_testremote"
-    "test_replace_add_archive_content"
     "test_annex_remote"
-    "test_export_remote"
     "test_annex_remote_autorepush"
+    "test_archivist_retrieval"
+    "test_archivist_retrieval_legacy"
+    "test_export_remote"
     "test_export_remote_autorepush"
+    "test_replace_add_archive_content"
+    "test_submodule_url"
     "test_typeweb_annex"
     "test_typeweb_annex_uncompressed"
     "test_typeweb_export"
-    "test_submodule_url"
+    "test_uncurl"
+    "test_uncurl_addurl_unredirected"
     "test_uncurl_progress_reporting_to_annex"
-    "test_archivist_retrieval"
-    "test_archivist_retrieval_legacy"
+    "test_uncurl_remove"
+    "test_uncurl_ria_access"
+    "test_uncurl_store"
+    "test_uncurl_testremote"
 
     # hardcoded /bin path
     "test_auto_if_wanted_data_transfer_path_restriction"
@@ -99,23 +110,31 @@ buildPythonPackage {
     "test_compressed_file_stay_compressed"
     "test_delete_method"
     "test_delete_timeout"
+    "test_download_404"
+    "test_download_auth_after_redirect"
+    "test_download_basic_auth"
+    "test_download_bearer_token_auth"
+    "test_download_digest_auth"
+    "test_download_explicit_credential"
+    "test_download_new_bearer_token"
+    "test_download_new_bearer_token_nosave"
+    "test_download_no_credential_leak_to_http"
     "test_http_url_operations"
     "test_iter_tar"
     "test_ls_file_collection_tarfile"
+    "test_open"
     "test_push_wanted"
+    "test_tararchive_basics"
+    "test_tararchive_contain"
+    "test_tararchive_iterator"
     "test_transparent_decompression"
+
   ]
   ++ lib.optionals (pythonAtLeast "3.13") [
     # RuntimeError
     "test_tree_with_broken_symlinks"
   ];
 
-  disabledTestPaths = [
-    # Tests require internet access
-    "datalad_next/commands/tests/test_download.py"
-    "datalad_next/archive_operations/tests/test_tarfile.py"
-  ];
-
   pythonImportsCheck = [ "datalad_next" ];
 
   meta = {
@@ -124,8 +143,5 @@ buildPythonPackage {
     homepage = "https://github.com/datalad/datalad-next";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ gador ];
-    # fails with 'flaky' not found in `markers` configuration option
-    # while applying internal patches
-    broken = true;
   };
 }
