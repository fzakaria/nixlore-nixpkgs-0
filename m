From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.borb: fix build with stale disabledTestPaths
Date: Wed, 25 Nov 2026 21:34:34 +0000
Message-ID: <593303.patch.3e97e3b5ae35@nixpkgs.nixlore.dev>
In-Reply-To: <593303@nixpkgs.nixlore.dev>
References: <593303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593303/commits/3e97e3b5ae35141d756455eaa6623aef50315baa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit b55bc1c8b2d8fc7199641c1c29f116d5351f3ef6)
---
 .../python-modules/borb/default.nix           | 50 +++++++++++++++++--
 1 file changed, 47 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/borb/default.nix b/pkgs/development/python-modules/borb/default.nix
index 24f3fee31969..733615845c88 100644
--- a/pkgs/development/python-modules/borb/default.nix
+++ b/pkgs/development/python-modules/borb/default.nix
@@ -11,6 +11,7 @@
   pillow,
   python-barcode,
   qrcode,
+  segno,
   pytestCheckHook,
   requests,
   setuptools,
@@ -53,6 +54,7 @@ buildPythonPackage rec {
     matplotlib
     pandas
     pytestCheckHook
+    segno
   ];
 
   pythonImportsCheck = [ "borb.pdf" ];
@@ -60,13 +62,55 @@ buildPythonPackage rec {
   disabledTests = [
     "test_code_files_are_small"
     "test_image_has_pdfobject_methods"
+    # Tests require network access
+    "test_abc_ordered_list_of_images"
+    "test_ordered_list_of_images"
+    "test_roman_numeral_ordered_list_of_images"
+    "test_unordered_list_of_images"
+    "test_fixed_column_width_table_of_images"
+    "test_flexible_column_width_table_of_images"
+    "test_single_column_layout_of_images"
+    "test_two_column_layout_of_images"
+    # Reads a corpus from the upstream author's home directory
+    "test_read_corpus"
   ];
 
   disabledTestPaths = [
     # Tests require network access
-    "tests/pdf/"
-    "tests/toolkit/"
-    "tests/license/"
+    "tests/pdf_tests/document_layout_tests/test_a4_portrait_invoice.py"
+    "tests/pdf_tests/document_layout_tests/test_a4_portrait_resume.py"
+    "tests/pdf_tests/document_layout_tests/test_slideshow.py"
+    "tests/pdf_tests/layout_element_tests/image_tests/test_image.py"
+    "tests/pdf_tests/layout_element_tests/image_tests/test_image_alignment.py"
+    "tests/pdf_tests/layout_element_tests/image_tests/test_image_background.py"
+    "tests/pdf_tests/layout_element_tests/image_tests/test_image_padding.py"
+    "tests/pdf_tests/layout_element_tests/image_tests/test_screenshot.py"
+    "tests/pdf_tests/layout_element_tests/image_tests/test_unsplash*.py"
+    "tests/pdf_tests/layout_element_tests/smart_art_tests/test_*_picture_list*.py"
+    "tests/pdf_tests/layout_element_tests/smart_art_tests/test_smart_art_overview.py"
+    "tests/pdf_tests/toolkit_tests/test_get_color.py"
+    "tests/pdf_tests/toolkit_tests/test_get_document_as_graphml.py"
+    "tests/pdf_tests/toolkit_tests/test_get_images.py"
+    "tests/pdf_tests/toolkit_tests/test_get_text.py"
+    # Require API keys from tests/secrets.py, which is not distributed
+    "tests/pdf_tests/font_tests/true_type_font_tests/test_font_name_with_special_characters.py"
+    "tests/pdf_tests/font_tests/true_type_font_tests/test_google_true_type_font.py"
+    "tests/pdf_tests/layout_element_tests/table_tests/test_grocery_list.py"
+    "tests/pdf_tests/visitor_tests/test_conformance.py"
+    # Require files from the upstream author's home directory
+    "tests/pdf_tests/license_tests/test_license.py"
+    "tests/pdf_tests/toolkit_tests/test_draw_bounding_boxes.py"
+    "tests/pdf_tests/toolkit_tests/test_get_keywords_by_pagewise_tf_idf_from_corpus.py"
+    "tests/pdf_tests/visitor_tests/test_open_corpus.py"
+    # Require optional dependencies that are not packaged
+    "tests/pdf_tests/document_layout_tests/test_a4_portrait.py"
+    "tests/pdf_tests/layout_element_tests/annotation_tests/test_sound_annotation.py"
+    "tests/pdf_tests/layout_element_tests/image_tests/test_avatar*.py"
+    # Require an X server
+    "tests/pdf_tests/layout_element_tests/image_tests/test_screenshot_*.py"
+    # Timing-sensitive
+    "tests/pdf_tests/layout_element_tests/text_tests/test_*_speed.py"
+    "tests/pdf_tests/lipsum_tests/test_lipsum_speed.py"
   ];
 
   meta = {
