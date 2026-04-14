From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/test-driver: add golden test for junitXml test report
Date: Tue, 14 Apr 2026 16:34:18 +0000
Message-ID: <510018.patch.1d0d653824c9@nixpkgs.nixlore.dev>
In-Reply-To: <510018@nixpkgs.nixlore.dev>
References: <510018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510018/commits/1d0d653824c9d37ce55ff20779dfc5061fa40e1d
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix             |  3 ++
 nixos/lib/test-driver/src/pyproject.toml      |  3 ++
 .../src/tests/golden/junit_xml_output.xml     | 21 ++++++++
 .../test-driver/src/tests/test_junit_xml.py   | 49 +++++++++++++++++++
 4 files changed, 76 insertions(+)
 create mode 100644 nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml
 create mode 100644 nixos/lib/test-driver/src/tests/test_junit_xml.py

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 69967ccf325e..222e3d3e7ac8 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -74,6 +74,7 @@ buildPythonApplication {
   doCheck = true;
 
   nativeCheckInputs = [
+    python.pkgs.pytest
     ruff
     ty
   ];
@@ -85,5 +86,7 @@ buildPythonApplication {
     ruff check .
     echo -e "\x1b[32m## run ruff format\x1b[0m"
     ruff format --check --diff .
+    echo -e "\x1b[32m## run pytest\x1b[0m"
+    pytest
   '';
 }
diff --git a/nixos/lib/test-driver/src/pyproject.toml b/nixos/lib/test-driver/src/pyproject.toml
index c348bf1e4dfb..c87a153ed10f 100644
--- a/nixos/lib/test-driver/src/pyproject.toml
+++ b/nixos/lib/test-driver/src/pyproject.toml
@@ -22,3 +22,6 @@ line-length = 88
 
 lint.select = ["E", "F", "I", "U", "N"]
 lint.ignore = ["E501", "N818"]
+
+[tool.pytest.ini_options]
+testpaths = ["tests"]
diff --git a/nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml b/nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml
new file mode 100644
index 000000000000..b13bad6e8b96
--- /dev/null
+++ b/nixos/lib/test-driver/src/tests/golden/junit_xml_output.xml
@@ -0,0 +1,21 @@
+<?xml version="1.0" ?>
+<testsuites disabled="0" errors="0" failures="1" tests="3" time="0.0">
+	<testsuite disabled="0" errors="0" failures="1" name="NixOS integration test" skipped="0" tests="3" time="0">
+		<testcase name="main">
+			<system-out>Starting test...
+Log message 1
+</system-out>
+		</testcase>
+		<testcase name="my subtest">
+			<system-out>Subtest log
+</system-out>
+		</testcase>
+		<testcase name="failing subtest">
+			<failure type="failure" message="test case failed"/>
+			<system-out>Some output
+</system-out>
+			<system-err>Error occurred
+</system-err>
+		</testcase>
+	</testsuite>
+</testsuites>
diff --git a/nixos/lib/test-driver/src/tests/test_junit_xml.py b/nixos/lib/test-driver/src/tests/test_junit_xml.py
new file mode 100644
index 000000000000..54afd037fd1c
--- /dev/null
+++ b/nixos/lib/test-driver/src/tests/test_junit_xml.py
@@ -0,0 +1,49 @@
+import tempfile
+from pathlib import Path
+
+from test_driver.logger import JunitXMLLogger
+
+GOLDEN_DIR = Path(__file__).parent / "golden"
+
+
+def test_junit_xml_output() -> None:
+    """Test that JunitXMLLogger produces expected JUnit XML output."""
+    with tempfile.NamedTemporaryFile(mode="w", suffix=".xml", delete=False) as f:
+        outfile = Path(f.name)
+
+    logger = JunitXMLLogger(outfile)
+
+    # Log some messages to main test case
+    logger.log("Starting test...")
+    logger.info("Log message 1")
+
+    # Create a subtest
+    with logger.subtest("my subtest"):
+        logger.log("Subtest log")
+
+    # Create a failing subtest
+    with logger.subtest("failing subtest"):
+        logger.log("Some output")
+        logger.error("Error occurred")
+
+    # Manually close to write the file (normally done via atexit)
+    import atexit
+
+    atexit.unregister(logger.close)
+    logger.close()
+
+    actual = outfile.read_text()
+    golden_file = GOLDEN_DIR / "junit_xml_output.xml"
+
+    if not golden_file.exists():
+        golden_file.parent.mkdir(parents=True, exist_ok=True)
+        golden_file.write_text(actual)
+        raise AssertionError(
+            f"Golden file did not exist, created it at {golden_file}. "
+            "Please verify the output and re-run the test."
+        )
+
+    expected = golden_file.read_text()
+    assert actual == expected, f"JUnit XML output differs from golden file:\n{actual}"
+
+    outfile.unlink()
