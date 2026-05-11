From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.pymupdf: disable broken Darwin tests
Date: Mon, 11 May 2026 16:46:37 +0000
Message-ID: <519072.patch.f31d794dd6f8@nixpkgs.nixlore.dev>
In-Reply-To: <519072@nixpkgs.nixlore.dev>
References: <519072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519072/commits/f31d794dd6f806a12e084a08f0916bd5bc7d3c38
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymupdf/default.nix        | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index 58f4da5afd4a..1235bdee274a 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -151,6 +151,71 @@ buildPythonPackage (finalAttrs: {
     # Trace/BPT trap: 5 when getting widget options
     "tests/test_4505.py"
     "tests/test_widgets.py"
+    # https://github.com/pymupdf/PyMuPDF/issues/4988 triggered by
+    # https://github.com/swig/swig/issues/3279
+    "tests/test_font.py::test_load_system_font"
+    "tests/test_general.py::test_add_ink_annot"
+    "tests/test_general.py::test_2533"
+    "tests/test_general.py::test_2506"
+    "tests/test_general.py::test_2093"
+    "tests/test_general.py::test_2430"
+    "tests/test_general.py::test_2553"
+    "tests/test_general.py::test_2736"
+    "tests/test_general.py::test_subset_fonts"
+    "tests/test_general.py::test_2957_2"
+    "tests/test_general.py::test_707560"
+    "tests/test_general.py::test_3140"
+    "tests/test_general.py::test_3654"
+    "tests/test_general.py::test_3624"
+    "tests/test_general.py::test_4415"
+    "tests/test_general.py::test_4496"
+    "tests/test_general.py::test_4590"
+    "tests/test_general.py::test_4712"
+    "tests/test_general.py::test_4712m"
+    "tests/test_general.py::test_4902"
+    "tests/test_imagebbox.py::test_bboxlog"
+    "tests/test_imagebbox.py::test_image_bbox"
+    "tests/test_insertpdf.py::test_issue1417_insertpdf_in_loop"
+    "tests/test_mupdf_regressions.py::test_707673"
+    "tests/test_mupdf_regressions.py::test_3376"
+    "tests/test_nonpdf.py::test_pageids"
+    "tests/test_objectstreams.py::test_objectstream1"
+    "tests/test_objectstreams.py::test_objectstream2"
+    "tests/test_objectstreams.py::test_objectstream3"
+    "tests/test_pagedelete.py::test_3094"
+    "tests/test_pixmap.py::test_pdfpixmap"
+    "tests/test_pixmap.py::test_3854"
+    "tests/test_pixmap.py::test_4155"
+    "tests/test_pixmap.py::test_4699"
+    "tests/test_remove-rotation.py::test_remove_rotation"
+    "tests/test_spikes.py::test_spikes"
+    "tests/test_story.py::test_story"
+    "tests/test_story.py::test_2753"
+    "tests/test_story.py::test_fit_springer"
+    "tests/test_story.py::test_write_stabilized_with_links"
+    "tests/test_story.py::test_3813"
+    "tests/test_tables.py::test_2979"
+    "tests/test_tables.py::test_strict_lines"
+    "tests/test_tables.py::test_3148"
+    "tests/test_tables.py::test_battery_file"
+    "tests/test_tables.py::test_dotted_grid"
+    "tests/test_textbox.py::test_textbox4"
+    "tests/test_textbox.py::test_2637"
+    "tests/test_textbox.py::test_htmlbox1"
+    "tests/test_textbox.py::test_htmlbox2"
+    "tests/test_textbox.py::test_htmlbox3"
+    "tests/test_textbox.py::test_3559"
+    "tests/test_textbox.py::test_3916"
+    "tests/test_textbox.py::test_4613"
+    "tests/test_textextract.py::test_extract4"
+    "tests/test_textextract.py::test_3197"
+    "tests/test_textextract.py::test_3705"
+    "tests/test_textextract.py::test_4147"
+    "tests/test_textextract.py::test_4179"
+    "tests/test_textextract.py::test_extendable_textpage"
+    "tests/test_textextract.py::test_4503"
+    "tests/test_toc.py::test_simple_toc"
+    "tests/test_toc.py::test_3400"
   ];
 
   pythonImportsCheck = [
