From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/test-driver: add golden test for junitXml test report
Date: Fri, 17 Apr 2026 12:35:35 +0000
Message-ID: <510884.patch.17e11bdaeb28@nixpkgs.nixlore.dev>
In-Reply-To: <510884@nixpkgs.nixlore.dev>
References: <510884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510884/commits/17e11bdaeb28159d722dae6412b349cb85b2f954
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix             |  3 +
 .../src/tests/golden/junit_xml_output.xml     | 21 +++++++
 .../test-driver/src/tests/test_junit_xml.py   | 55 +++++++++++++++++++
 3 files changed, 79 insertions(+)
 create mode 100644 nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml
 create mode 100644 nixos/lib/test-driver/src/tests/test_junit_xml.py

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index f68d1f041810..c35bb5560c20 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -73,6 +73,7 @@ buildPythonApplication {
   doCheck = true;
 
   nativeCheckInputs = [
+    python.pkgs.pytest
     ruff
     ty
   ];
@@ -84,5 +85,7 @@ buildPythonApplication {
     ruff check .
     echo -e "\x1b[32m## run ruff format\x1b[0m"
     ruff format --check --diff .
+    echo -e "\x1b[32m## run pytest\x1b[0m"
+    pytest
   '';
 }
diff --git a/nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml b/nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml
new file mode 100644
index 000000000000..409c88fb248d
--- /dev/null
+++ b/nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml
@@ -0,0 +1,21 @@
+<?xml version="1.0" ?>
+<testsuites disabled="0" errors="0" failures="1" tests="3" time="0.0">
+  <testsuite disabled="0" errors="0" failures="1" name="NixOS integration test" skipped="0" tests="3" time="0">
+    <testcase name="main">
+      <system-out>Starting test...
+Log message 1
+</system-out>
+    </testcase>
+    <testcase name="my subtest">
+      <system-out>Subtest log
+</system-out>
+    </testcase>
+    <testcase name="failing subtest">
+      <failure type="failure" message="test case failed"/>
+      <system-out>Some output
+</system-out>
+      <system-err>Error occurred
+</system-err>
+    </testcase>
+  </testsuite>
+</testsuites>
diff --git a/nixos/lib/test-driver/src/tests/test_junit_xml.py b/nixos/lib/test-driver/src/tests/test_junit_xml.py
new file mode 100644
index 000000000000..09e467725129
--- /dev/null
+++ b/nixos/lib/test-driver/src/tests/test_junit_xml.py
@@ -0,0 +1,55 @@
+import atexit
+import tempfile
+import xml.etree.ElementTree as ET
+from pathlib import Path
+
+from test_driver.logger import JunitXMLLogger
+
+GOLDEN_FILE = Path(__file__).parent / "golden" / "junit_xml_output.xml"
+
+
+def elements_equal(e1: ET.Element, e2: ET.Element) -> bool:
+    """Recursively compare two XML elements for equality."""
+    if e1.tag != e2.tag:
+        return False
+    if e1.attrib != e2.attrib:
+        return False
+    if (e1.text or "").strip() != (e2.text or "").strip():
+        return False
+    if (e1.tail or "").strip() != (e2.tail or "").strip():
+        return False
+    if len(e1) != len(e2):
+        return False
+    return all(elements_equal(c1, c2) for c1, c2 in zip(e1, e2, strict=True))
+
+
+def test_junit_xml_output() -> None:
+    """Test that JunitXMLLogger produces expected JUnit XML output."""
+    with tempfile.TemporaryDirectory() as tmpdir:
+        outfile = Path(tmpdir) / "output.xml"
+
+        logger = JunitXMLLogger(outfile)
+
+        # Log some messages to main test case
+        logger.log("Starting test...")
+        logger.info("Log message 1")
+
+        # Create a subtest
+        with logger.subtest("my subtest"):
+            logger.log("Subtest log")
+
+        # Create a failing subtest
+        with logger.subtest("failing subtest"):
+            logger.log("Some output")
+            logger.error("Error occurred")
+
+        # Manually close to write the file (normally done via atexit)
+        atexit.unregister(logger.close)
+        logger.close()
+
+        actual_tree = ET.parse(outfile)
+        expected_tree = ET.parse(GOLDEN_FILE)
+
+        assert elements_equal(actual_tree.getroot(), expected_tree.getroot()), (
+            f"JUnit XML output differs from golden file:\n{outfile.read_text()}"
+        )
