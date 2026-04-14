From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wip
Date: Tue, 14 Apr 2026 16:34:20 +0000
Message-ID: <510018.patch.00db7852dd6d@nixpkgs.nixlore.dev>
In-Reply-To: <510018@nixpkgs.nixlore.dev>
References: <510018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510018/commits/00db7852dd6dc188644b76f6af91565a2950ae1e
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lib/test-driver/src/test_driver/driver.py | 25 +++++++-
 .../lib/test-driver/src/test_driver/logger.py | 62 +++++++++++++++++--
 .../src/test_driver/test_reporter.py          | 15 ++++-
 .../src/tests/golden/junit_xml_output.xml     | 18 +++---
 .../test-driver/src/tests/test_junit_xml.py   | 45 ++++++++------
 5 files changed, 125 insertions(+), 40 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 7f7809249106..3981c58521c6 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -17,7 +17,7 @@ from colorama import Style
 
 from test_driver.debug import DebugAbstract, DebugNop
 from test_driver.errors import MachineError, RequestedAssertionFailed
-from test_driver.logger import AbstractLogger
+from test_driver.logger import AbstractLogger, BufferLogger, CompositeLogger
 from test_driver.machine import (
     BaseMachine,
     NspawnMachine,
@@ -295,17 +295,36 @@ class Driver:
         """Group logs under a given test name"""
         reporter = self.reporter
         tc = reporter.start(name) if reporter else None
+
+        # Capture logs if we have a reporter and a composite logger
+        capture: BufferLogger | None = None
+        if reporter and isinstance(self.logger, CompositeLogger):
+            capture = BufferLogger()
+            self.logger.add_logger(capture)
+
         with self.logger.subtest(name):
             try:
                 yield
             except Exception as e:
                 if reporter and tc:
-                    reporter.finish(tc, str(e))
+                    reporter.finish(
+                        tc,
+                        failure_message=str(e),
+                        stdout=capture.buffer if capture else None,
+                        stderr=capture.errors if capture else None,
+                    )
                 self.logger.log_test_error(f'Test "{name}" failed with error: "{e}"')
                 raise e
             else:
                 if reporter and tc:
-                    reporter.finish(tc)
+                    reporter.finish(
+                        tc,
+                        stdout=capture.buffer if capture else None,
+                        stderr=capture.errors if capture else None,
+                    )
+            finally:
+                if capture and isinstance(self.logger, CompositeLogger):
+                    self.logger.remove_logger(capture)
 
     def test_symbols(self) -> dict[str, Any]:
         @contextmanager
diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
index eb5bbb4b156b..ccc8d97596ae 100644
--- a/nixos/lib/test-driver/src/test_driver/logger.py
+++ b/nixos/lib/test-driver/src/test_driver/logger.py
@@ -1,4 +1,3 @@
-import codecs
 import sys
 import time
 import unicodedata
@@ -69,6 +68,51 @@ class AbstractLogger(ABC):
         pass
 
 
+class BufferLogger(AbstractLogger):
+    """A logger that captures output to a string buffer."""
+
+    def __init__(self) -> None:
+        self.buffer = ""
+        self.errors = ""
+
+    def log(self, message: str, attributes: dict[str, str] = {}) -> None:
+        self.buffer += message + "\n"
+
+    @contextmanager
+    def subtest(self, name: str, attributes: dict[str, str] = {}) -> Iterator[None]:
+        self.buffer += f"subtest: {name}\n"
+        yield
+
+    @contextmanager
+    def nested(self, message: str, attributes: dict[str, str] = {}) -> Iterator[None]:
+        self.buffer += message + "\n"
+        yield
+
+    def debug(self, *args, **kwargs) -> None:
+        self.buffer += args[0] + "\n"
+
+    def info(self, *args, **kwargs) -> None:
+        self.buffer += args[0] + "\n"
+
+    def warning(self, *args, **kwargs) -> None:
+        self.buffer += args[0] + "\n"
+
+    def error(self, *args, **kwargs) -> None:
+        self.errors += args[0] + "\n"
+
+    def log_test_error(self, *args, **kwargs) -> None:
+        self.errors += args[0] + "\n"
+
+    def log_serial(self, message: str, machine: str) -> None:
+        self.buffer += f"{machine} # {message}\n"
+
+    def print_serial_logs(self, enable: bool) -> None:
+        pass
+
+    def set_log_level(self, level: LogLevel) -> None:
+        pass
+
+
 class CompositeLogger(AbstractLogger):
     def __init__(self, logger_list: list[AbstractLogger]) -> None:
         self.logger_list = logger_list
@@ -76,6 +120,9 @@ class CompositeLogger(AbstractLogger):
     def add_logger(self, logger: AbstractLogger) -> None:
         self.logger_list.append(logger)
 
+    def remove_logger(self, logger: AbstractLogger) -> None:
+        self.logger_list.remove(logger)
+
     def log(self, message: str, attributes: dict[str, str] = {}) -> None:
         for logger in self.logger_list:
             logger.log(message, attributes)
@@ -154,7 +201,10 @@ class TerminalLogger(AbstractLogger):
     def nested(self, message: str, attributes: dict[str, str] = {}) -> Iterator[None]:
         self._eprint(
             self.maybe_prefix(
-                Style.BRIGHT + Fore.GREEN + message + Style.RESET_ALL,  # ty: ignore[unsupported-operator]
+                Style.BRIGHT
+                + Fore.GREEN
+                + message
+                + Style.RESET_ALL,  # ty: ignore[unsupported-operator]
                 attributes,
             )
         )
@@ -167,7 +217,9 @@ class TerminalLogger(AbstractLogger):
     def debug(self, *args, **kwargs) -> None:
         if self._log_level <= LogLevel.DEBUG:
             self._eprint(
-                Style.DIM + self.maybe_prefix(args[0], kwargs) + Style.RESET_ALL  # ty: ignore[unsupported-operator]
+                Style.DIM
+                + self.maybe_prefix(args[0], kwargs)
+                + Style.RESET_ALL  # ty: ignore[unsupported-operator]
             )
 
     def info(self, *args, **kwargs) -> None:
@@ -191,7 +243,9 @@ class TerminalLogger(AbstractLogger):
         if not self._print_serial_logs:
             return
 
-        self._eprint(Style.DIM + f"{machine} # {message}" + Style.RESET_ALL)  # ty: ignore[unsupported-operator]
+        self._eprint(
+            Style.DIM + f"{machine} # {message}" + Style.RESET_ALL
+        )  # ty: ignore[unsupported-operator]
 
     def log_test_error(self, *args, **kwargs) -> None:
         prefix = Fore.RED + "!!! " + Style.RESET_ALL  # ty: ignore[unsupported-operator]
diff --git a/nixos/lib/test-driver/src/test_driver/test_reporter.py b/nixos/lib/test-driver/src/test_driver/test_reporter.py
index bcd401d52488..1623fb059bab 100644
--- a/nixos/lib/test-driver/src/test_driver/test_reporter.py
+++ b/nixos/lib/test-driver/src/test_driver/test_reporter.py
@@ -21,10 +21,20 @@ class TestReporter:
         self._suite.add_testcase(tc)
         return tc
 
-    def finish(self, tc: TestCase, failure_message: str | None = None) -> None:
+    def finish(
+        self,
+        tc: TestCase,
+        failure_message: str | None = None,
+        stdout: str | None = None,
+        stderr: str | None = None,
+    ) -> None:
         tc.time = time.time() - tc.time
         if failure_message:
             tc.result = [Failure(failure_message)]
+        if stdout:
+            tc.system_out = stdout
+        if stderr:
+            tc.system_err = stderr
 
     def close(self) -> None:
         self._main.time = time.time() - self._main_start
@@ -32,5 +42,6 @@ class TestReporter:
 
         xml = JUnitXml()
         xml.add_testsuite(self._suite)
+        xml.update_statistics()
         self.outfile.parent.mkdir(parents=True, exist_ok=True)
-        xml.write(str(self.outfile))
+        xml.write(str(self.outfile), pretty=True)
diff --git a/nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml b/nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml
index b13bad6e8b96..2ec58c0d5596 100644
--- a/nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml
+++ b/nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml
@@ -1,21 +1,17 @@
-<?xml version="1.0" ?>
-<testsuites disabled="0" errors="0" failures="1" tests="3" time="0.0">
-	<testsuite disabled="0" errors="0" failures="1" name="NixOS integration test" skipped="0" tests="3" time="0">
-		<testcase name="main">
-			<system-out>Starting test...
-Log message 1
-</system-out>
-		</testcase>
-		<testcase name="my subtest">
+<?xml version="1.0" encoding="utf-8"?>
+<testsuites tests="3" failures="1" errors="0" skipped="0" time="0">
+	<testsuite name="NixOS integration test" tests="3" errors="0" failures="1" skipped="0" time="0">
+		<testcase name="my subtest" time="0">
 			<system-out>Subtest log
 </system-out>
 		</testcase>
-		<testcase name="failing subtest">
-			<failure type="failure" message="test case failed"/>
+		<testcase name="failing subtest" time="0">
+			<failure message="test case failed"/>
 			<system-out>Some output
 </system-out>
 			<system-err>Error occurred
 </system-err>
 		</testcase>
+		<testcase name="main" time="0"/>
 	</testsuite>
 </testsuites>
diff --git a/nixos/lib/test-driver/src/tests/test_junit_xml.py b/nixos/lib/test-driver/src/tests/test_junit_xml.py
index 54afd037fd1c..8dfdd6ee12df 100644
--- a/nixos/lib/test-driver/src/tests/test_junit_xml.py
+++ b/nixos/lib/test-driver/src/tests/test_junit_xml.py
@@ -1,38 +1,43 @@
+import atexit
+import re
 import tempfile
 from pathlib import Path
 
-from test_driver.logger import JunitXMLLogger
+from test_driver.test_reporter import TestReporter
 
 GOLDEN_DIR = Path(__file__).parent / "golden"
 
 
+def normalize_xml(xml: str) -> str:
+    """Remove time attributes since they vary between runs."""
+    return re.sub(r'\btime="[^"]*"', 'time="0"', xml)
+
+
 def test_junit_xml_output() -> None:
-    """Test that JunitXMLLogger produces expected JUnit XML output."""
+    """Test that TestReporter produces expected JUnit XML output."""
     with tempfile.NamedTemporaryFile(mode="w", suffix=".xml", delete=False) as f:
         outfile = Path(f.name)
 
-    logger = JunitXMLLogger(outfile)
+    reporter = TestReporter(outfile)
 
-    # Log some messages to main test case
-    logger.log("Starting test...")
-    logger.info("Log message 1")
+    # Create a passing subtest with stdout
+    tc1 = reporter.start("my subtest")
+    reporter.finish(tc1, stdout="Subtest log\n")
 
-    # Create a subtest
-    with logger.subtest("my subtest"):
-        logger.log("Subtest log")
-
-    # Create a failing subtest
-    with logger.subtest("failing subtest"):
-        logger.log("Some output")
-        logger.error("Error occurred")
+    # Create a failing subtest with stdout and stderr
+    tc2 = reporter.start("failing subtest")
+    reporter.finish(
+        tc2,
+        failure_message="test case failed",
+        stdout="Some output\n",
+        stderr="Error occurred\n",
+    )
 
     # Manually close to write the file (normally done via atexit)
-    import atexit
-
-    atexit.unregister(logger.close)
-    logger.close()
+    atexit.unregister(reporter.close)
+    reporter.close()
 
-    actual = outfile.read_text()
+    actual = normalize_xml(outfile.read_text())
     golden_file = GOLDEN_DIR / "junit_xml_output.xml"
 
     if not golden_file.exists():
@@ -43,7 +48,7 @@ def test_junit_xml_output() -> None:
             "Please verify the output and re-run the test."
         )
 
-    expected = golden_file.read_text()
+    expected = normalize_xml(golden_file.read_text())
     assert actual == expected, f"JUnit XML output differs from golden file:\n{actual}"
 
     outfile.unlink()
