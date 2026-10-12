From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: fall back to tesseract OCR mode 12
Date: Mon, 12 Oct 2026 03:12:41 +0000
Message-ID: <573053.patch.3c45907f0676@nixpkgs.nixlore.dev>
In-Reply-To: <573053@nixpkgs.nixlore.dev>
References: <573053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573053/commits/3c45907f067683b9f5714abe1d46d486109d7e85
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mode 11 may fail to recognize text in some situations where 12 does. (We
currently observe it with nixosTests.firefox_decrypt with Firefox 157+.)

Retry the same image variants with mode 12 when no match is found.

Assisted-by: Codex, GPT-6.1-Sol medium
---
 .../src/test_driver/machine/__init__.py       | 14 +++--
 .../src/test_driver/machine/ocr.py            | 57 +++++++++++++++----
 2 files changed, 57 insertions(+), 14 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 96dfabcca6e7..5e51f4ad418a 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -34,6 +34,7 @@ from test_driver.errors import MachineError, RequestedAssertionFailed
 from test_driver.logger import AbstractLogger
 from test_driver.machine.nspawn_display import NspawnVnc, NspawnVncConfiguration
 from test_driver.machine.ocr import (
+    iter_ocr_variants_on_screenshot,
     perform_ocr_on_screenshot,
     perform_ocr_variants_on_screenshot,
 )
@@ -780,6 +781,9 @@ class BaseMachine(ABC):
         contents of the screen by using optical character recognition (see
         `get_screen_text` and `get_screen_text_variants`).
 
+        If Tesseract's sparse text mode (11) does not match, try mode 12 on
+        the same image variants before taking another screenshot.
+
         ::: {.note}
         This requires [`enableOCR`](#test-opt-enableOCR) to be set to `true`.
         :::
@@ -788,10 +792,12 @@ class BaseMachine(ABC):
         _warn_if_numeric_duration(timeout, "wait_for_text")
 
         def screen_matches(last_try: bool) -> bool:
-            variants = self.get_screen_text_variants()
-            for text in variants:
-                if re.search(regex, text) is not None:
-                    return True
+            variants = []
+            with self._managed_screenshot() as screenshot_path:
+                for texts in iter_ocr_variants_on_screenshot(screenshot_path):
+                    variants.extend(texts)
+                    if any(re.search(regex, text) is not None for text in texts):
+                        return True
 
             if last_try:
                 self.log(f"Last OCR attempt failed. Text was: {variants}")
diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
index 9f56f9c901e4..9513b3037cb6 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/ocr.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
@@ -1,27 +1,51 @@
 import os
 import shutil
 import subprocess
+from collections.abc import Generator
 from concurrent.futures import Future, ThreadPoolExecutor
 from pathlib import Path
 
 from test_driver.errors import MachineError
 
+# Mode 11 recognizes sparse text; mode 12 also detects orientation and script.
+# Keep mode 11 first and use mode 12 as an alternative when no match is found.
+# https://tesseract-ocr.github.io/tessdoc/ImproveQuality.html#page-segmentation-method
+_PSM_SPARSE_TEXT = 11
+_PSM_SPARSE_TEXT_OSD = 12
+
 
 def perform_ocr_on_screenshot(screenshot_path: Path) -> str:
     """
     Perform OCR on a screenshot that contains text.
     Returns a string with all words that could be found.
     """
-    return perform_ocr_variants_on_screenshot(screenshot_path, False)[0]
+    # This API returns a single string, so use the default mode 11 result.
+    return next(iter_ocr_variants_on_screenshot(screenshot_path, False))[0]
 
 
 def perform_ocr_variants_on_screenshot(
     screenshot_path: Path, variants: bool = True
 ) -> list[str]:
     """
-    Same as perform_ocr_on_screenshot but will create variants of the images
-    that can lead to more words being detected.
-    Returns a string with words for each variant.
+    Same as perform_ocr_on_screenshot but will try alternative interpretations
+    and optionally create variants of the image that can lead to more words
+    being detected.
+    Returns a string with words for each interpretation of each variant.
+    """
+    return [
+        text
+        for texts in iter_ocr_variants_on_screenshot(screenshot_path, variants)
+        for text in texts
+    ]
+
+
+def iter_ocr_variants_on_screenshot(
+    screenshot_path: Path, variants: bool = True
+) -> Generator[list[str]]:
+    """Yield batches of alternative textual interpretations, reusing the images.
+
+    Additional interpretations are only computed when the caller requests
+    the next batch of results.
     """
     if shutil.which("tesseract") is None:
         raise MachineError("OCR requested but `tesseract` is not available")
@@ -37,18 +61,31 @@ def perform_ocr_variants_on_screenshot(
     with ThreadPoolExecutor(max_workers=workers) as e:
         # The idea here is to let the first tesseract call run on the raw image
         # while the other two are preprocessed + tesseracted in parallel
-        future_results: list[Future] = [e.submit(_run_tesseract, screenshot_path)]
+        def tesseract_image(image: Path) -> tuple[Path, str]:
+            return image, _run_tesseract(image, _PSM_SPARSE_TEXT)
+
+        future_results: list[Future[tuple[Path, str]]] = [
+            e.submit(tesseract_image, screenshot_path)
+        ]
         if variants:
 
-            def tesseract_processed(inverted: bool) -> str:
-                return _run_tesseract(_preprocess_screenshot(screenshot_path, inverted))
+            def tesseract_processed(inverted: bool) -> tuple[Path, str]:
+                processed_image = _preprocess_screenshot(screenshot_path, inverted)
+                return tesseract_image(processed_image)
 
             future_results.append(e.submit(tesseract_processed, False))
             future_results.append(e.submit(tesseract_processed, True))
-        return [future.result() for future in future_results]
+        results = [future.result() for future in future_results]
+        yield [text for _, text in results]
+
+        fallback_results = [
+            e.submit(_run_tesseract, image, _PSM_SPARSE_TEXT_OSD)
+            for image, _ in results
+        ]
+        yield [future.result() for future in fallback_results]
 
 
-def _run_tesseract(image: Path) -> str:
+def _run_tesseract(image: Path, page_segmentation_mode: int) -> str:
     # tesseract --help-oem
     # OCR Engine modes (OEM):
     #  0|tesseract_only          Legacy engine only.
@@ -67,7 +104,7 @@ def _run_tesseract(image: Path) -> str:
             "-c",
             "debug_file=/dev/null",
             "--psm",
-            "11",
+            str(page_segmentation_mode),
         ],
         capture_output=True,
     )
