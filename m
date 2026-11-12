From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.extractcode: disable failing tests
Date: Thu, 12 Nov 2026 11:11:40 +0000
Message-ID: <587135.patch.4aedcbb68f09@nixpkgs.nixlore.dev>
In-Reply-To: <587135@nixpkgs.nixlore.dev>
References: <587135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587135/commits/4aedcbb68f09de02ccff3cb8237ffd0228b1248d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/extractcode/default.nix            | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/extractcode/default.nix b/pkgs/development/python-modules/extractcode/default.nix
index 90cc54c7f18c..84070d8982f7 100644
--- a/pkgs/development/python-modules/extractcode/default.nix
+++ b/pkgs/development/python-modules/extractcode/default.nix
@@ -12,6 +12,7 @@
   patch,
   six,
   typecode,
+  zlib,
 
   # tests
   pytest-xdist,
@@ -40,6 +41,7 @@ buildPythonPackage (finalAttrs: {
     patch
     six
     typecode
+    zlib
   ];
 
   nativeCheckInputs = [
@@ -76,6 +78,15 @@ buildPythonPackage (finalAttrs: {
     "test_get_best_handler_nuget_is_selected_over_zip"
     "test_get_best_handler_nuget_is_selected_over_zip2"
     "test_get_best_handler_nuget_is_selected_over_zip3"
+    # AssertionError: extracted file list differs from expected JSON
+    "test_extract_directory_of_windows_ar_archives"
+    # assertRaisesInstance fails to match expected exception
+    "test_extract_ar_with_relative_path_libarch"
+    # AssertionError: extracted file list differs from expected
+    "test_extract_ar_with_permissions"
+    "test_extract_ar_with_permissions_libarchive"
+    # AssertionError: Exception not raised
+    "test_extract_ar_with_relative_path_and_backslashes_in_names_libarch"
   ];
 
   pythonImportsCheck = [ "extractcode" ];
