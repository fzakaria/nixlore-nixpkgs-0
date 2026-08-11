From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/test-driver: propagate OCR timeouts
Date: Tue, 11 Aug 2026 00:52:39 +0000
Message-ID: <551321.patch.a940ebb9f51a@nixpkgs.nixlore.dev>
In-Reply-To: <551321@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321/commits/a940ebb9f51a36211dadf709ba892385e972a720
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait_for_text only checked its timeout between OCR attempts, so a pathological
tesseract subprocess or OCR future could prevent retry from regaining control.

Pass retry's remaining budget through screenshot capture, preprocessing,
tesseract and future waits as one shared deadline. Treat a timed-out OCR
variant as empty so completed variants remain useful. Cancel pending futures
and join deadline-bounded workers before removing the screenshot directory.
---
 .../src/test_driver/machine/__init__.py       |  50 ++++++--
 .../src/test_driver/machine/ocr.py            | 121 +++++++++++++-----
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/nixos-test-driver/ocr.nix         |  86 +++++++++++++
 4 files changed, 220 insertions(+), 38 deletions(-)
 create mode 100644 nixos/tests/nixos-test-driver/ocr.nix

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index f08eb3959c30..d9cee4126271 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1228,7 +1228,7 @@ class QemuMachine(BaseMachine):
                         f"Cannot convert screenshot (pnmtopng returned code {ret.returncode})"
                     )
 
-    def get_screen_text_variants(self) -> list[str]:
+    def get_screen_text_variants(self, timeout: Duration | None = None) -> list[str]:
         """
         Return a list of different interpretations of what is currently
         visible on the machine's screen using optical character
@@ -1236,33 +1236,59 @@ class QemuMachine(BaseMachine):
         specified and is subject to change, but if no exception is raised at
         least one will be returned.
 
+        If timeout is set, preprocessing and all OCR variants share that time
+        budget. A timed-out variant produces an empty string.
+
         ::: {.note}
         This requires [`enableOCR`](#test-opt-enableOCR) to be set to `true`.
         :::
         """
+        _warn_if_numeric_duration(timeout, "get_screen_text_variants")
+        timeout_seconds = None if timeout is None else as_seconds(timeout)
+        start_time = time.monotonic()
         with self._managed_screenshot() as screenshot_path:
-            return perform_ocr_variants_on_screenshot(screenshot_path)
+            remaining = (
+                None
+                if timeout_seconds is None
+                else max(0, timeout_seconds - (time.monotonic() - start_time))
+            )
+            return perform_ocr_variants_on_screenshot(
+                screenshot_path, timeout=remaining
+            )
 
-    def get_screen_text(self) -> str:
+    def get_screen_text(self, timeout: Duration | None = None) -> str:
         """
         Return a textual representation of what is currently visible on the
         machine's screen using optical character recognition.
 
+        If timeout is set, the OCR operation is limited to that many seconds
+        and returns an empty string when it times out.
+
         ::: {.note}
         This requires [`enableOCR`](#test-opt-enableOCR) to be set to `true`.
         :::
         """
+        _warn_if_numeric_duration(timeout, "get_screen_text")
+        timeout_seconds = None if timeout is None else as_seconds(timeout)
+        start_time = time.monotonic()
         with self._managed_screenshot() as screenshot_path:
-            return perform_ocr_on_screenshot(screenshot_path)
+            remaining = (
+                None
+                if timeout_seconds is None
+                else max(0, timeout_seconds - (time.monotonic() - start_time))
+            )
+            return perform_ocr_on_screenshot(screenshot_path, remaining)
 
     def wait_for_text(
-        self, regex: str, timeout: Duration = dt.timedelta(minutes=15)
+        self, regex: str, timeout: Duration | None = dt.timedelta(minutes=15)
     ) -> None:
         """
         Wait until the supplied regular expressions matches the textual
         contents of the screen by using optical character recognition (see
         `get_screen_text` and `get_screen_text_variants`).
 
+        A timeout of None waits indefinitely.
+
         ::: {.note}
         This requires [`enableOCR`](#test-opt-enableOCR) to be set to `true`.
         :::
@@ -1271,9 +1297,14 @@ class QemuMachine(BaseMachine):
 
         last_variants: list[str] = []
 
-        def screen_matches(_timeout: float | None) -> bool:
+        def screen_matches(attempt_timeout: float | None) -> bool:
             nonlocal last_variants
-            last_variants = self.get_screen_text_variants()
+            ocr_timeout = (
+                None
+                if attempt_timeout is None
+                else dt.timedelta(seconds=attempt_timeout)
+            )
+            last_variants = self.get_screen_text_variants(ocr_timeout)
             for text in last_variants:
                 if re.search(regex, text) is not None:
                     return True
@@ -1282,7 +1313,10 @@ class QemuMachine(BaseMachine):
 
         with self.nested(f"waiting for {regex} to appear on screen"):
             try:
-                retry(screen_matches, timeout=as_timedelta(timeout))
+                retry(
+                    screen_matches,
+                    timeout=None if timeout is None else as_timedelta(timeout),
+                )
             except RequestedAssertionFailed:
                 self.log(
                     f"OCR timed out. Text from the last attempt was: {last_variants}"
diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
index 9f56f9c901e4..0b417fac29eb 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/ocr.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
@@ -1,31 +1,50 @@
 import os
 import shutil
 import subprocess
+import time
 from concurrent.futures import Future, ThreadPoolExecutor
+from concurrent.futures import TimeoutError as FuturesTimeoutError
 from pathlib import Path
 
 from test_driver.errors import MachineError
 
 
-def perform_ocr_on_screenshot(screenshot_path: Path) -> str:
+def perform_ocr_on_screenshot(
+    screenshot_path: Path, timeout: float | None = None
+) -> str:
     """
     Perform OCR on a screenshot that contains text.
-    Returns a string with all words that could be found.
+    If timeout is set, the OCR operation is limited to that many seconds.
+    Returns a string with all words that could be found, or an empty string if
+    OCR times out.
     """
-    return perform_ocr_variants_on_screenshot(screenshot_path, False)[0]
+    return perform_ocr_variants_on_screenshot(screenshot_path, False, timeout)[0]
 
 
 def perform_ocr_variants_on_screenshot(
-    screenshot_path: Path, variants: bool = True
+    screenshot_path: Path, variants: bool = True, timeout: float | None = None
 ) -> list[str]:
     """
     Same as perform_ocr_on_screenshot but will create variants of the images
     that can lead to more words being detected.
-    Returns a string with words for each variant.
+    If timeout is set, preprocessing and all variants share that time budget.
+    Returns recognized text for each variant. A timed-out variant produces an
+    empty string.
     """
     if shutil.which("tesseract") is None:
         raise MachineError("OCR requested but `tesseract` is not available")
 
+    processed_inversions = (False, True) if variants else ()
+    if timeout is not None and timeout <= 0:
+        return [""] * (1 + len(processed_inversions))
+
+    deadline = None if timeout is None else time.monotonic() + timeout
+
+    def remaining_time() -> float | None:
+        if deadline is None:
+            return None
+        return max(0, deadline - time.monotonic())
+
     # Tesseract runs parallel on up to 4 cores.
     # Docs suggest to run it with OMP_THREAD_LIMIT=1 for hundreds of parallel
     # runs. Our average test run is somewhere inbetween.
@@ -34,21 +53,54 @@ def perform_ocr_variants_on_screenshot(
     cores: int = os.cpu_count() or 1 if nix_cores is None else int(nix_cores)
     workers: int = max(1, int(cores / 4))
 
-    with ThreadPoolExecutor(max_workers=workers) as e:
+    executor = ThreadPoolExecutor(max_workers=workers)
+    try:
         # The idea here is to let the first tesseract call run on the raw image
         # while the other two are preprocessed + tesseracted in parallel
-        future_results: list[Future] = [e.submit(_run_tesseract, screenshot_path)]
-        if variants:
-
-            def tesseract_processed(inverted: bool) -> str:
-                return _run_tesseract(_preprocess_screenshot(screenshot_path, inverted))
 
-            future_results.append(e.submit(tesseract_processed, False))
-            future_results.append(e.submit(tesseract_processed, True))
-        return [future.result() for future in future_results]
+        def tesseract_raw() -> str:
+            worker_timeout = remaining_time()
+            if worker_timeout is not None and worker_timeout <= 0:
+                return ""
+            return _run_tesseract(screenshot_path, worker_timeout)
 
+        future_results: list[Future[str]] = [executor.submit(tesseract_raw)]
+        if processed_inversions:
 
-def _run_tesseract(image: Path) -> str:
+            def tesseract_processed(inverted: bool) -> str:
+                preprocess_timeout = remaining_time()
+                if preprocess_timeout is not None and preprocess_timeout <= 0:
+                    return ""
+                try:
+                    processed = _preprocess_screenshot(
+                        screenshot_path, inverted, preprocess_timeout
+                    )
+                except subprocess.TimeoutExpired:
+                    return ""
+                return _run_tesseract(
+                    processed,
+                    remaining_time(),
+                )
+
+            future_results.extend(
+                executor.submit(tesseract_processed, inverted)
+                for inverted in processed_inversions
+            )
+
+        results: list[str] = []
+        for future in future_results:
+            try:
+                results.append(future.result(timeout=remaining_time()))
+            except FuturesTimeoutError:
+                results.append("")
+        return results
+    finally:
+        # Each running worker has the same deadline. Wait for subprocess timeout
+        # cleanup before the screenshot's temporary directory is removed.
+        executor.shutdown(wait=True, cancel_futures=True)
+
+
+def _run_tesseract(image: Path, timeout: float | None = None) -> str:
     # tesseract --help-oem
     # OCR Engine modes (OEM):
     #  0|tesseract_only          Legacy engine only.
@@ -57,26 +109,34 @@ def _run_tesseract(image: Path) -> str:
     #  3|default                 Default, based on what is available.
     ocr_engine_mode = 2
 
-    ret = subprocess.run(
-        [
-            "tesseract",
-            image,
-            "-",
-            "--oem",
-            str(ocr_engine_mode),
-            "-c",
-            "debug_file=/dev/null",
-            "--psm",
-            "11",
-        ],
-        capture_output=True,
-    )
+    try:
+        ret = subprocess.run(
+            [
+                "tesseract",
+                image,
+                "-",
+                "--oem",
+                str(ocr_engine_mode),
+                "-c",
+                "debug_file=/dev/null",
+                "--psm",
+                "11",
+            ],
+            capture_output=True,
+            timeout=timeout,
+        )
+    except subprocess.TimeoutExpired:
+        return ""
     if ret.returncode != 0:
         raise MachineError(f"OCR failed with exit code {ret.returncode}")
     return ret.stdout.decode("utf-8")
 
 
-def _preprocess_screenshot(screenshot_path: Path, negate: bool = False) -> Path:
+def _preprocess_screenshot(
+    screenshot_path: Path,
+    negate: bool = False,
+    timeout: float | None = None,
+) -> Path:
     if shutil.which("magick") is None:
         raise MachineError("OCR requested but `magick` is not available")
 
@@ -115,6 +175,7 @@ def _preprocess_screenshot(screenshot_path: Path, negate: bool = False) -> Path:
     ret = subprocess.run(
         ["magick", "convert"] + magick_args + [screenshot_path, out_file],
         capture_output=True,
+        timeout=timeout,
     )
 
     if ret.returncode != 0:
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 660ab4449d4c..58d07c3d141a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -156,6 +156,7 @@ in
     multi-arch-test = runTest ./nixos-test-driver/multi-arch-test.nix;
     skip-typecheck = runTest ./nixos-test-driver/skip-typecheck.nix;
     console-timeout = runTest ./nixos-test-driver/console-timeout.nix;
+    ocr = runTest ./nixos-test-driver/ocr.nix;
     retry = runTest ./nixos-test-driver/retry.nix;
     options-doc-regression = import ./nixos-test-driver/options-doc-regression.nix { inherit pkgs; };
     driver-timeout =
diff --git a/nixos/tests/nixos-test-driver/ocr.nix b/nixos/tests/nixos-test-driver/ocr.nix
new file mode 100644
index 000000000000..b0aca4866943
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/ocr.nix
@@ -0,0 +1,86 @@
+{
+  name = "ocr";
+
+  nodes = { };
+
+  testScript = ''
+    import subprocess
+    import threading
+    import time
+    from pathlib import Path
+    from unittest.mock import patch
+
+    from test_driver.machine import ocr
+
+
+    timeout = 0.01
+    expired = subprocess.TimeoutExpired(["tesseract"], timeout)
+    with patch.object(ocr.subprocess, "run", side_effect=expired) as run:
+        assert ocr._run_tesseract(Path("input.png"), timeout) == ""
+        assert run.call_args.kwargs["timeout"] == timeout
+
+    completed = subprocess.CompletedProcess(["tesseract"], 0, stdout=b"text")
+    with patch.object(ocr.subprocess, "run", return_value=completed) as run:
+        assert ocr._run_tesseract(Path("input.png")) == "text"
+        assert run.call_args.kwargs["timeout"] is None
+
+    input_path = Path("input.png")
+    variant_timeouts = {}
+
+    def record_timeout(image: Path, worker_timeout: float | None) -> str:
+        variant_timeouts[image] = worker_timeout
+        return "text"
+
+    def slow_preprocessing(
+        image: Path, inverted: bool, _timeout: float | None
+    ) -> Path:
+        time.sleep(0.03)
+        suffix = "negative" if inverted else "positive"
+        return image.with_name(f"{image.name}.{suffix}")
+
+    with (
+        patch.dict(ocr.os.environ, {"NIX_BUILD_CORES": "12"}),
+        patch.object(ocr.shutil, "which", return_value="/bin/true"),
+        patch.object(ocr, "_run_tesseract", side_effect=record_timeout),
+        patch.object(
+            ocr, "_preprocess_screenshot", side_effect=slow_preprocessing
+        ),
+    ):
+        assert ocr.perform_ocr_variants_on_screenshot(
+            input_path, timeout=0.1
+        ) == ["text", "text", "text"]
+
+    raw_timeout = variant_timeouts[input_path]
+    assert raw_timeout is not None
+    processed_timeouts = [
+        value
+        for path, value in variant_timeouts.items()
+        if path != input_path and value is not None
+    ]
+    assert len(processed_timeouts) == 2
+    assert max(processed_timeouts) < raw_timeout - 0.02
+
+    worker_threads = []
+
+    def slow_worker(_image: Path, _timeout: float | None) -> str:
+        worker_threads.append(threading.current_thread())
+        time.sleep(0.05)
+        return "late"
+
+    with (
+        patch.object(ocr.shutil, "which", return_value="/bin/true"),
+        patch.object(ocr, "_run_tesseract", side_effect=slow_worker),
+    ):
+        assert ocr.perform_ocr_variants_on_screenshot(
+            Path("input.png"), variants=False, timeout=0.01
+        ) == [""]
+
+    assert worker_threads
+    assert all(not worker.is_alive() for worker in worker_threads)
+
+    with patch.object(ocr.shutil, "which", return_value="/bin/true"):
+        assert ocr.perform_ocr_variants_on_screenshot(
+            Path("input.png"), timeout=0
+        ) == ["", "", ""]
+  '';
+}
