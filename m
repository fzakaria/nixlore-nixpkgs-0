From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/test-driver: use junitparser to generate junit reports
Date: Tue, 14 Apr 2026 16:34:19 +0000
Message-ID: <510018.patch.dbdda78773dc@nixpkgs.nixlore.dev>
In-Reply-To: <510018@nixpkgs.nixlore.dev>
References: <510018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510018/commits/dbdda78773dcfc1fffcc5727bbd3f677eb40d5b5
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix             |  4 +-
 .../test-driver/src/test_driver/__init__.py   |  8 +-
 .../lib/test-driver/src/test_driver/driver.py | 11 +++
 .../lib/test-driver/src/test_driver/logger.py | 88 +------------------
 .../src/test_driver/test_reporter.py          | 36 ++++++++
 nixos/lib/testing/run.nix                     | 15 +++-
 6 files changed, 69 insertions(+), 93 deletions(-)
 create mode 100644 nixos/lib/test-driver/src/test_driver/test_reporter.py

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 222e3d3e7ac8..9d73c3f7725a 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -6,7 +6,7 @@
   coreutils,
   imagemagick_light,
   ipython,
-  junit-xml,
+  junitparser,
   ptpython,
   python,
   remote-pdb,
@@ -44,7 +44,7 @@ buildPythonApplication {
   dependencies = [
     colorama
     ipython
-    junit-xml
+    junitparser
     ptpython
     remote-pdb
   ]
diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 2000bcdbcc2c..c188678fa5ff 100644
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -11,11 +11,11 @@ from test_driver.debug import Debug, DebugAbstract, DebugNop
 from test_driver.driver import Driver
 from test_driver.logger import (
     CompositeLogger,
-    JunitXMLLogger,
     LogLevel,
     TerminalLogger,
     XMLLogger,
 )
+from test_driver.test_reporter import TestReporter
 
 
 class EnvDefault(argparse.Action):
@@ -176,8 +176,9 @@ def main() -> None:
     if "LOGFILE" in os.environ.keys():
         logger.add_logger(XMLLogger(os.environ["LOGFILE"]))
 
-    if args.junit_xml:
-        logger.add_logger(JunitXMLLogger(output_directory / args.junit_xml))
+    reporter = (
+        TestReporter(output_directory / args.junit_xml) if args.junit_xml else None
+    )
 
     if args.log_level:
         logger.set_log_level(log_level_map[args.log_level])
@@ -211,6 +212,7 @@ def main() -> None:
         global_timeout=args.global_timeout,
         debug=debugger,
         enable_ssh_backdoor=args.enable_ssh_backdoor,
+        reporter=reporter,
     ) as driver:
         if args.enable_ssh_backdoor:
             driver.dump_machine_ssh()
diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 50b6fdb2170d..7f7809249106 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -25,6 +25,7 @@ from test_driver.machine import (
     retry,
 )
 from test_driver.polling_condition import PollingCondition
+from test_driver.test_reporter import TestReporter
 from test_driver.vlan import VLan
 
 SENTINEL = object()
@@ -119,6 +120,7 @@ class Driver:
     vlan_ids: list[int]
     keep_machine_state: bool
     logger: AbstractLogger
+    reporter: TestReporter | None
     debug: DebugAbstract
     vhost_vsock: VHostDeviceVsock | None = None
     enable_ssh_backdoor: bool
@@ -137,11 +139,13 @@ class Driver:
         global_timeout: int = 24 * 60 * 60 * 7,
         debug: DebugAbstract = DebugNop(),
         enable_ssh_backdoor: bool = False,
+        reporter: TestReporter | None = None,
     ):
         self.tests = tests
         self.out_dir = out_dir
         self.global_timeout = global_timeout
         self.logger = logger
+        self.reporter = reporter
         self.debug = debug
         self.vlan_ids = list(set(vlans))
         self.polling_conditions = []
@@ -289,12 +293,19 @@ class Driver:
 
     def subtest(self, name: str) -> Iterator[None]:
         """Group logs under a given test name"""
+        reporter = self.reporter
+        tc = reporter.start(name) if reporter else None
         with self.logger.subtest(name):
             try:
                 yield
             except Exception as e:
+                if reporter and tc:
+                    reporter.finish(tc, str(e))
                 self.logger.log_test_error(f'Test "{name}" failed with error: "{e}"')
                 raise e
+            else:
+                if reporter and tc:
+                    reporter.finish(tc)
 
     def test_symbols(self) -> dict[str, Any]:
         @contextmanager
diff --git a/nixos/lib/test-driver/src/test_driver/logger.py b/nixos/lib/test-driver/src/test_driver/logger.py
index a5bf7c61c1a4..eb5bbb4b156b 100644
--- a/nixos/lib/test-driver/src/test_driver/logger.py
+++ b/nixos/lib/test-driver/src/test_driver/logger.py
@@ -1,5 +1,4 @@
-import atexit
-import os
+import codecs
 import sys
 import time
 import unicodedata
@@ -7,14 +6,12 @@ from abc import ABC, abstractmethod
 from collections.abc import Iterator
 from contextlib import ExitStack, contextmanager
 from enum import IntEnum
-from pathlib import Path
 from queue import Empty, Queue
 from typing import Any
 from xml.sax.saxutils import XMLGenerator
 from xml.sax.xmlreader import AttributesImpl
 
 from colorama import Fore, Style
-from junit_xml import TestCase, TestSuite
 
 
 class LogLevel(IntEnum):
@@ -72,89 +69,6 @@ class AbstractLogger(ABC):
         pass
 
 
-class JunitXMLLogger(AbstractLogger):
-    class TestCaseState:
-        def __init__(self) -> None:
-            self.stdout = ""
-            self.stderr = ""
-            self.failure = False
-
-    def __init__(self, outfile: Path) -> None:
-        self.tests: dict[str, JunitXMLLogger.TestCaseState] = {
-            "main": self.TestCaseState()
-        }
-        self.currentSubtest = "main"
-        self.outfile: Path = outfile
-        self._print_serial_logs = True
-        self._log_level = LogLevel.INFO
-        atexit.register(self.close)
-
-    def log(self, message: str, attributes: dict[str, str] = {}) -> None:
-        self.tests[self.currentSubtest].stdout += message + os.linesep
-
-    @contextmanager
-    def subtest(self, name: str, attributes: dict[str, str] = {}) -> Iterator[None]:
-        old_test = self.currentSubtest
-        self.tests.setdefault(name, self.TestCaseState())
-        self.currentSubtest = name
-
-        yield
-
-        self.currentSubtest = old_test
-
-    @contextmanager
-    def nested(self, message: str, attributes: dict[str, str] = {}) -> Iterator[None]:
-        self.log(message)
-        yield
-
-    def debug(self, *args, **kwargs) -> None:
-        if self._log_level <= LogLevel.DEBUG:
-            self.tests[self.currentSubtest].stdout += args[0] + os.linesep
-
-    def info(self, *args, **kwargs) -> None:
-        if self._log_level <= LogLevel.INFO:
-            self.tests[self.currentSubtest].stdout += args[0] + os.linesep
-
-    def warning(self, *args, **kwargs) -> None:
-        if self._log_level <= LogLevel.WARNING:
-            self.tests[self.currentSubtest].stdout += args[0] + os.linesep
-
-    def error(self, *args, **kwargs) -> None:
-        self.tests[self.currentSubtest].stderr += args[0] + os.linesep
-        self.tests[self.currentSubtest].failure = True
-
-    def log_test_error(self, *args, **kwargs) -> None:
-        self.error(*args, **kwargs)
-
-    def log_serial(self, message: str, machine: str) -> None:
-        if not self._print_serial_logs:
-            return
-
-        self.log(f"{machine} # {message}")
-
-    def print_serial_logs(self, enable: bool) -> None:
-        self._print_serial_logs = enable
-
-    def set_log_level(self, level: LogLevel) -> None:
-        self._log_level = level
-
-    def close(self) -> None:
-        with open(self.outfile, "w") as f:
-            test_cases = []
-            for name, test_case_state in self.tests.items():
-                tc = TestCase(
-                    name,
-                    stdout=test_case_state.stdout,
-                    stderr=test_case_state.stderr,
-                )
-                if test_case_state.failure:
-                    tc.add_failure_info("test case failed")
-
-                test_cases.append(tc)
-            ts = TestSuite("NixOS integration test", test_cases)
-            f.write(TestSuite.to_xml_string([ts]))
-
-
 class CompositeLogger(AbstractLogger):
     def __init__(self, logger_list: list[AbstractLogger]) -> None:
         self.logger_list = logger_list
diff --git a/nixos/lib/test-driver/src/test_driver/test_reporter.py b/nixos/lib/test-driver/src/test_driver/test_reporter.py
new file mode 100644
index 000000000000..bcd401d52488
--- /dev/null
+++ b/nixos/lib/test-driver/src/test_driver/test_reporter.py
@@ -0,0 +1,36 @@
+import atexit
+import time
+from pathlib import Path
+
+from junitparser import Failure, JUnitXml, TestCase, TestSuite
+
+
+class TestReporter:
+    """Records test results and writes JUnit XML on close."""
+
+    def __init__(self, outfile: Path) -> None:
+        self.outfile = outfile
+        self._suite = TestSuite("NixOS integration test")
+        self._main = TestCase("main")
+        self._main_start = time.time()
+        atexit.register(self.close)
+
+    def start(self, name: str) -> TestCase:
+        tc = TestCase(name)
+        tc.time = time.time()  # store start time, replaced with duration on finish
+        self._suite.add_testcase(tc)
+        return tc
+
+    def finish(self, tc: TestCase, failure_message: str | None = None) -> None:
+        tc.time = time.time() - tc.time
+        if failure_message:
+            tc.result = [Failure(failure_message)]
+
+    def close(self) -> None:
+        self._main.time = time.time() - self._main_start
+        self._suite.add_testcase(self._main)
+
+        xml = JUnitXml()
+        xml.add_testsuite(self._suite)
+        self.outfile.parent.mkdir(parents=True, exist_ok=True)
+        xml.write(str(self.outfile))
diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index fcdd81412123..1881560bc2c7 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -98,6 +98,11 @@ in
       {
         name = "vm-test-run-${config.name}";
 
+        outputs = [
+          "out"
+          "junitXmlReport"
+        ];
+
         requiredSystemFeatures = [
           "nixos-test"
         ]
@@ -126,7 +131,11 @@ in
 
           ${config.driver}/bin/nixos-test-driver \
             -o $out \
-            ${lib.optionalString config.enableDebugHook "--debug-hook=${hostPkgs.breakpointHook.attach}"}
+            ${lib.optionalString config.enableDebugHook "--debug-hook=${hostPkgs.breakpointHook.attach}"} \
+            --junit-xml results.xml
+
+          mkdir -p $junitXmlReport
+          cp $out/results.xml $junitXmlReport/
         '';
 
         passthru = config.passthru;
@@ -137,6 +146,10 @@ in
       # lazyDerivation improves performance when only passthru items and/or meta are used.
       derivation = lib.asserts.checkAssertWarn config.assertions config.warnings config.rawTestDerivation;
       inherit (config) passthru meta;
+      outputs = [
+        "out"
+        "junitXmlReport"
+      ];
     };
 
     # useful for inspection (debugging / exploration)
