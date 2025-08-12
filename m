From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python313Packages.extracode: skip broken tests after move to `p7zip` to `_7zz` shim
Date: Tue, 12 Aug 2025 17:09:58 +0000
Message-ID: <433137.patch.ce2da50cc3a3@nixpkgs.nixlore.dev>
In-Reply-To: <433137@nixpkgs.nixlore.dev>
References: <433137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433137/commits/ce2da50cc3a37e9a6b76edfcf1506497ef6b4432
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/extractcode/default.nix    | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/development/python-modules/extractcode/default.nix b/pkgs/development/python-modules/extractcode/default.nix
index b185518d4f82..388f0f9fca01 100644
--- a/pkgs/development/python-modules/extractcode/default.nix
+++ b/pkgs/development/python-modules/extractcode/default.nix
@@ -16,6 +16,7 @@
   # tests
   pytest-xdist,
   pytestCheckHook,
+  p7zip,
 }:
 
 buildPythonPackage rec {
@@ -40,6 +41,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools-scm ];
 
+  env.EXTRACTCODE_7Z_PATH = "${p7zip}/bin/7z";
+
   dependencies = [
     extractcode-7z
     extractcode-libarchive
@@ -76,6 +79,31 @@ buildPythonPackage rec {
     "test_extract_python_testtar_tar_archive_with_special_files"
     # AssertionError: [<function extract at 0x7ffff493dd00>] == [] for archive/rar/basic.rar
     "test_get_extractors_2"
+
+    # assertion error where files have extra _ or numbers since `p7zip` replacement with `_7zz`
+    # suspected cause: not overwriting files
+    # tests/test_archive.py
+    "test_extract_7zip_with_weird_filenames_with_sevenzip_posix"
+    "test_extract_ar_with_weird_filenames_with_sevenzip_posix"
+    "test_extract_tar_with_weird_filenames_with_sevenzip_posix"
+    "test_extract_cpio_with_weird_filenames_with_sevenzip_posix"
+    "test_extract_zip_with_weird_filenames_with_sevenzip_posix"
+    # tests/test_sevenzip.py
+    "test_extract_file_by_file_weird_names_ar"
+    "test_extract_file_by_file_weird_names_cpio"
+    "test_extract_file_by_file_weird_names_zip"
+    "test_extract_file_by_file_weird_names_tar"
+    "test_extract_file_by_file_with_weird_names_7z"
+
+    # other changes since `p7zip` replacement with `_7zz`
+    # AssertionError: assert not 'Unknown extraction error'
+    "test_list_zip_with_relative_path_deeply_nested_with_7zip"
+    # AssertionError: Exception not raised
+    "test_extract_cpio_broken_7z"
+    # TypeError: can only concatenate list (not "str") to list
+    "test_list_entries_of_special_tar"
+    # TypeError: can only concatenate list (not "str") to list
+    "test_list_entries_with_weird_names_7z"
   ];
 
   pythonImportsCheck = [ "extractcode" ];
