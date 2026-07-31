From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] python3Packages.yappi: 1.7.3 -> 1.7.7
Date: Fri, 31 Jul 2026 10:02:29 +0000
Message-ID: <547702.patch.3f72780c6303@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/3f72780c63033f677def1232a2466b56d1d14ad8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/yappi/default.nix          | 25 ++++++++-----------
 .../python-modules/yappi/tests.patch          | 14 -----------
 2 files changed, 11 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/development/python-modules/yappi/tests.patch

diff --git a/pkgs/development/python-modules/yappi/default.nix b/pkgs/development/python-modules/yappi/default.nix
index 19fd8a2aac01..d99637785d3f 100644
--- a/pkgs/development/python-modules/yappi/default.nix
+++ b/pkgs/development/python-modules/yappi/default.nix
@@ -2,33 +2,29 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  gevent,
-  python,
+  pytestCheckHook,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "yappi";
-  version = "1.7.3";
+  version = "1.7.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sumerc";
     repo = "yappi";
-    tag = version;
-    hash = "sha256-YbWPx5Wf1s1UCCiDCInw66VnZ005LfON81MN3phT+fU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sY5USlhJiopKdnobsL47bcfzKY6bB3TpdmIhfjnKuis=";
   };
 
-  patches = [ ./tests.patch ];
-
   build-system = [ setuptools ];
 
-  nativeCheckInputs = [ gevent ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  checkPhase = ''
-    runHook preCheck
-    ${python.interpreter} run_tests.py
-    runHook postCheck
+  preCheck = ''
+    export PYTHONPATH=$PYTHONPATH:$PWD/tests
+    export PATH=$PATH:$out/bin
   '';
 
   pythonImportsCheck = [ "yappi" ];
@@ -36,8 +32,9 @@ buildPythonPackage rec {
   meta = {
     description = "Python profiler that supports multithreading and measuring CPU time";
     mainProgram = "yappi";
+    changelog = "https://github.com/sumerc/yappi/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/sumerc/yappi";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
diff --git a/pkgs/development/python-modules/yappi/tests.patch b/pkgs/development/python-modules/yappi/tests.patch
deleted file mode 100644
index 96419e01a26e..000000000000
--- a/pkgs/development/python-modules/yappi/tests.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/tests/test_functionality.py
-+++ b/tests/test_functionality.py
-@@ -262,1 +262,2 @@ class BasicUsage(utils.YappiUnitTestCase):
-+    @unittest.skip('wall-clock-time-sensitive')
-     def test_get_clock(self):
-@@ -363,2 +363,3 @@ class BasicUsage(utils.YappiUnitTestCase):
-     @unittest.skipIf(os.name == "nt", "do not run on Windows")
-+    @unittest.skip('broken-path')
-     def test_run_as_script(self):
---- a/tests/test_hooks.py
-+++ b/tests/test_hooks.py
-@@ -127,1 +127,2 @@ class ContextIdCallbackTest(utils.YappiUnitTestCase):
-+    @unittest.skip('wall-clock-time-sensitive')
-     def test_pause_resume(self):
