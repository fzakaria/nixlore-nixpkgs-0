From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] darwin.graphics_cmds: use tiffcmp for test assertions
Date: Thu, 08 Oct 2026 18:10:52 +0000
Message-ID: <571813.patch.96a6e349b581@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/96a6e349b5813677a53503950f54247a7b617e81
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/gr/graphics_cmds/package.nix      |  1 +
 .../gr/graphics_cmds/tests/tiffutil.sh        | 30 +++++++++----------
 2 files changed, 16 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
index 49ad191be1ae..f85426199e92 100644
--- a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/package.nix
@@ -57,6 +57,7 @@ stdenvNoCC.mkDerivation {
   nativeCheckInputs = [
     atf
     kyua
+    libtiff
   ];
 
   preCheck = ''
diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
index 74cf293d6a77..f85d739c1daa 100755
--- a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
+++ b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
@@ -6,7 +6,7 @@ atf_test_case none_writes_out_tiff_with_no_compression
 none_writes_out_tiff_with_no_compression_body() {
     expected_message="1 image written to out.tiff.\n"
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -none "$(atf_get_srcdir)/data/input-test-file.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compression-none.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-compression-none.tiff" out.tiff
 }
 
 atf_test_case none_with_too_many_filenames_fails_with_an_error
@@ -19,7 +19,7 @@ atf_test_case lzw_writes_out_tiff_with_lzw_compression
 lzw_writes_out_tiff_with_lzw_compression_body() {
     expected_message="1 image written to out.tiff.\n"
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -lzw "$(atf_get_srcdir)/data/input-test-file.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compression-lzw.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-compression-lzw.tiff" out.tiff
 }
 
 atf_test_case lzw_with_too_many_filenames_fails_with_an_error
@@ -32,7 +32,7 @@ atf_test_case packbits_writes_out_tiff_with_packbits_compression
 packbits_writes_out_tiff_with_packbits_compression_body() {
     expected_message="1 image written to out.tiff.\n"
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -packbits "$(atf_get_srcdir)/data/input-test-file.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compression-packbits.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-compression-packbits.tiff" out.tiff
 }
 
 atf_test_case packbits_with_too_many_filenames_fails_with_an_error
@@ -45,7 +45,7 @@ atf_test_case cat_with_one_file_writes_out_tiff_with_copy_of_file
 cat_with_one_file_writes_out_tiff_with_copy_of_file_body() {
     expected_message="1 image written to out.tiff.\n"
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat "$(atf_get_srcdir)/data/input-test-file.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/input-test-file.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/input-test-file.tiff" out.tiff
 }
 
 atf_test_case cat_with_multiple_files_writes_out_tiff_with_images_combined_in_one_file
@@ -55,7 +55,7 @@ cat_with_multiple_files_writes_out_tiff_with_images_combined_in_one_file_body()
         "$(atf_get_srcdir)/data/input-test-file.tiff" \
         "$(atf_get_srcdir)/data/input-test-file.tiff" \
         "$(atf_get_srcdir)/data/input-test-file.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-cat-file.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-cat-file.tiff" out.tiff
 }
 
 atf_test_case cat_with_multiple_files_and_multiple_images_writes_out_tiff_with_images_combined_in_one_file
@@ -64,7 +64,7 @@ cat_with_multiple_files_and_multiple_images_writes_out_tiff_with_images_combined
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
         "$(atf_get_srcdir)/data/input-test-file.tiff" \
         "$(atf_get_srcdir)/data/expected-cat-file.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-cat-file.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-multi-image-cat-file.tiff" out.tiff
 }
 
 atf_test_case cat_with_multiple_files_issues_warning_if_all_not_same_dimensions
@@ -77,7 +77,7 @@ cat_with_multiple_files_issues_warning_if_all_not_same_dimensions_body() {
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
         "$(atf_get_srcdir)/data/input-test-file.tiff" \
         "$(atf_get_srcdir)/data/input-test-file-4x4.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-different-size-cat-file.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-multi-image-different-size-cat-file.tiff" out.tiff
 }
 
 atf_test_case cat_with_multiple_files_does_not_issue_warning_if_point_sizes_are_the_same
@@ -86,7 +86,7 @@ cat_with_multiple_files_issues_warning_if_all_not_same_dimensions_body() {
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
         "$(atf_get_srcdir)/data/input-test-file.tiff" \
         "$(atf_get_srcdir)/data/input-test-file@3.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-hidpi.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-multi-image-hidpi.tiff" out.tiff
 }
 
 atf_test_case cat_with_multiple_files_warning_calculates_points_based_on_72_dpi
@@ -99,7 +99,7 @@ cat_with_multiple_files_warning_calculates_points_based_on_72_dpi_body() {
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cat \
         "$(atf_get_srcdir)/data/input-test-file.tiff" \
         "$(atf_get_srcdir)/data/input-test-file-100dpi.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-different-dpi-cat-file.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-multi-image-different-dpi-cat-file.tiff" out.tiff
 }
 
 atf_test_case cat_with_hidpi_mode_writes_image_with_normalized_dpi
@@ -108,7 +108,7 @@ cat_with_hidpi_mode_writes_image_with_normalized_dpi_body() {
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cathidpicheck \
         "$(atf_get_srcdir)/data/input-test-file.tiff" \
         "$(atf_get_srcdir)/data/input-test-file@2.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-hidpi-image.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-hidpi-image.tiff" out.tiff
 }
 
 atf_test_case cat_with_hidpi_mode_issues_warning_when_images_do_not_meet_requirement
@@ -122,7 +122,7 @@ cat_with_hidpi_mode_issues_warning_when_images_do_not_meet_requirement_body() {
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cathidpicheck \
         "$(atf_get_srcdir)/data/input-test-file.tiff" \
         "$(atf_get_srcdir)/data/input-test-file@3.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-hidpi-failed_requirements.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-hidpi-failed_requirements.tiff" out.tiff
 }
 
 atf_test_case cat_with_hidpi_mode_issues_warning_when_too_few_images
@@ -134,7 +134,7 @@ cat_with_hidpi_mode_issues_warning_when_too_few_images_body() {
 "
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -cathidpicheck \
         "$(atf_get_srcdir)/data/input-test-file@3.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-hidpi-single-image.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-hidpi-single-image.tiff" out.tiff
 }
 
 atf_test_case cat_with_hidpi_mode_issues_warning_when_too_many_images
@@ -150,7 +150,7 @@ cat_with_hidpi_mode_issues_warning_when_too_many_images_body() {
         "$(atf_get_srcdir)/data/input-test-file.tiff" \
         "$(atf_get_srcdir)/data/input-test-file@2.tiff" \
         "$(atf_get_srcdir)/data/input-test-file@3.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-hidpi-too-many-images.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-hidpi-too-many-images.tiff" out.tiff
 }
 
 atf_test_case cat_with_size_check_suppressed_does_not_issue_warning
@@ -159,7 +159,7 @@ cat_with_size_check_suppressed_does_not_issue_warning_body() {
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -catnosizecheck \
         "$(atf_get_srcdir)/data/input-test-file.tiff" \
         "$(atf_get_srcdir)/data/input-test-file-4x4.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-different-size-cat-file.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-multi-image-different-size-cat-file.tiff" out.tiff
 }
 
 atf_test_case dump_displays_verbatim_info_about_one_image
@@ -347,7 +347,7 @@ extract_writes_image_at_offset_to_file_body() {
     expected_message="1 image written to out.tiff.\n"
     atf_check -s exit:0 -o inline:"$expected_message" tiffutil -extract 1 \
         "$(atf_get_srcdir)/data/expected-hidpi-too-many-images.tiff"
-    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-extracted-file.tiff" cat out.tiff
+    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-extracted-file.tiff" out.tiff
 }
 
 atf_test_case info_displays_directory_of_file_with_one_image
