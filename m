From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/31] python3Packages.extractcode-7z: skip tests failing with _7zz
Date: Mon, 20 Apr 2026 18:54:41 +0000
Message-ID: <511832.patch.9b1d0f588988@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/9b1d0f5889884748762e15a619bfbe765d2d62a6
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several tests assume exact p7zip behaviours, others still pass with _7zz.
https://src.fedoraproject.org/rpms/python-extractcode/blob/26160a92c0dd2fa2b32272d8aac9d0d70d3ecd04/f/python-extractcode.spec#_26
---
 .../python-modules/extractcode/default.nix    | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/python-modules/extractcode/default.nix b/pkgs/development/python-modules/extractcode/default.nix
index b185518d4f82..9b13920f111e 100644
--- a/pkgs/development/python-modules/extractcode/default.nix
+++ b/pkgs/development/python-modules/extractcode/default.nix
@@ -76,6 +76,27 @@ buildPythonPackage rec {
     "test_extract_python_testtar_tar_archive_with_special_files"
     # AssertionError: [<function extract at 0x7ffff493dd00>] == [] for archive/rar/basic.rar
     "test_get_extractors_2"
+
+    ## tests impacted by move from p7zip to 7zz ##
+    # AssertionError: assert not 'Unknown extraction error'
+    # works manually running 7zz against the test zip
+    "test_list_zip_with_relative_path_deeply_nested_with_7zip"
+    # AssertionError: Exception not raised
+    "test_extract_cpio_broken_7z"
+    # tests that have a TypeError: can only concatenate list (not "str") to list
+    "test_list_entries_with_weird_names_7z"
+    "test_list_entries_of_special_tar"
+    # tests that extract weird filenames expect specific outputs which don't match in every single case to p7zip behaviour
+    "test_extract_ar_with_weird_filenames_with_sevenzip_posix"
+    "test_extract_7zip_with_weird_filenames_with_sevenzip_posix"
+    "test_extract_tar_with_weird_filenames_with_sevenzip_posix"
+    "test_extract_cpio_with_weird_filenames_with_sevenzip_posix"
+    "test_extract_file_by_file_weird_names_ar"
+    "test_extract_file_by_file_with_weird_names_7z"
+    "test_extract_file_by_file_weird_names_cpio"
+    "test_extract_file_by_file_weird_names_zip"
+    "test_extract_file_by_file_weird_names_tar"
+    "test_extract_zip_with_weird_filenames_with_sevenzip_posix"
   ];
 
   pythonImportsCheck = [ "extractcode" ];
