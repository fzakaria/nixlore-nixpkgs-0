From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] python3Packages.actdiag: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:37 +0000
Message-ID: <482889.patch.d10c9febfb1c@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/d10c9febfb1c4a456124ee0dc0d9c48271ec75dd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ac/actdiag/fix_test_generate.patch        | 22 +++++++++
 pkgs/by-name/ac/actdiag/package.nix           |  4 ++
 pkgs/by-name/ac/actdiag/unwrapped.nix         | 49 +++++++++++++++++++
 .../python-modules/actdiag/default.nix        | 49 -------------------
 .../actdiag/fix_test_generate.patch           | 22 ---------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 7 files changed, 76 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/ac/actdiag/fix_test_generate.patch
 create mode 100644 pkgs/by-name/ac/actdiag/package.nix
 create mode 100644 pkgs/by-name/ac/actdiag/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/actdiag/default.nix
 delete mode 100644 pkgs/development/python-modules/actdiag/fix_test_generate.patch

diff --git a/pkgs/by-name/ac/actdiag/fix_test_generate.patch b/pkgs/by-name/ac/actdiag/fix_test_generate.patch
new file mode 100644
index 000000000000..95dbf5887268
--- /dev/null
+++ b/pkgs/by-name/ac/actdiag/fix_test_generate.patch
@@ -0,0 +1,22 @@
+diff --git a/src/actdiag/tests/test_generate_diagram.py b/src/actdiag/tests/test_generate_diagram.py
+index c5ee3d5..a74a151 100644
+--- a/src/actdiag/tests/test_generate_diagram.py
++++ b/src/actdiag/tests/test_generate_diagram.py
+@@ -16,16 +16,6 @@
+ import os
+ 
+ from blockdiag.tests.test_generate_diagram import (get_diagram_files,
+-                                                   testcase_generator)
++                                                   test_generate_with_separate)
+ 
+-import actdiag.command
+ 
+-
+-def test_generate():
+-    mainfunc = actdiag.command.main
+-    basepath = os.path.dirname(__file__)
+-    files = get_diagram_files(basepath)
+-    options = []
+-
+-    for testcase in testcase_generator(basepath, mainfunc, files, options):
+-        yield testcase
diff --git a/pkgs/by-name/ac/actdiag/package.nix b/pkgs/by-name/ac/actdiag/package.nix
new file mode 100644
index 000000000000..bba6abed40cf
--- /dev/null
+++ b/pkgs/by-name/ac/actdiag/package.nix
@@ -0,0 +1,4 @@
+{
+  python3Packages,
+}:
+python3Packages.toPythonApplication python3Packages.actdiag
diff --git a/pkgs/by-name/ac/actdiag/unwrapped.nix b/pkgs/by-name/ac/actdiag/unwrapped.nix
new file mode 100644
index 000000000000..2f25a2f79e2c
--- /dev/null
+++ b/pkgs/by-name/ac/actdiag/unwrapped.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  blockdiag,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "actdiag";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "blockdiag";
+    repo = "actdiag";
+    tag = version;
+    hash = "sha256-WmprkHOgvlsOIg8H77P7fzEqxGnj6xaL7Df7urRkg3o=";
+  };
+
+  patches = [ ./fix_test_generate.patch ];
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [ blockdiag ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  enabledTestPaths = [ "src/actdiag/tests/" ];
+
+  disabledTests = [
+    # AttributeError: 'TestRstDirectives' object has no attribute 'assertRegexpMatches'
+    "svg"
+    "noviewbox"
+  ];
+
+  pythonImportsCheck = [ "actdiag" ];
+
+  meta = {
+    description = "Generate activity-diagram image from spec-text file (similar to Graphviz)";
+    homepage = "http://blockdiag.com/";
+    changelog = "https://github.com/blockdiag/actdiag/blob/${version}/CHANGES.rst";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bjornfor ];
+    mainProgram = "actdiag";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/python-modules/actdiag/default.nix b/pkgs/development/python-modules/actdiag/default.nix
deleted file mode 100644
index 2f25a2f79e2c..000000000000
--- a/pkgs/development/python-modules/actdiag/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  blockdiag,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "actdiag";
-  version = "3.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "blockdiag";
-    repo = "actdiag";
-    tag = version;
-    hash = "sha256-WmprkHOgvlsOIg8H77P7fzEqxGnj6xaL7Df7urRkg3o=";
-  };
-
-  patches = [ ./fix_test_generate.patch ];
-
-  build-system = [ setuptools ];
-
-  propagatedBuildInputs = [ blockdiag ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  enabledTestPaths = [ "src/actdiag/tests/" ];
-
-  disabledTests = [
-    # AttributeError: 'TestRstDirectives' object has no attribute 'assertRegexpMatches'
-    "svg"
-    "noviewbox"
-  ];
-
-  pythonImportsCheck = [ "actdiag" ];
-
-  meta = {
-    description = "Generate activity-diagram image from spec-text file (similar to Graphviz)";
-    homepage = "http://blockdiag.com/";
-    changelog = "https://github.com/blockdiag/actdiag/blob/${version}/CHANGES.rst";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ bjornfor ];
-    mainProgram = "actdiag";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/python-modules/actdiag/fix_test_generate.patch b/pkgs/development/python-modules/actdiag/fix_test_generate.patch
deleted file mode 100644
index 95dbf5887268..000000000000
--- a/pkgs/development/python-modules/actdiag/fix_test_generate.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/src/actdiag/tests/test_generate_diagram.py b/src/actdiag/tests/test_generate_diagram.py
-index c5ee3d5..a74a151 100644
---- a/src/actdiag/tests/test_generate_diagram.py
-+++ b/src/actdiag/tests/test_generate_diagram.py
-@@ -16,16 +16,6 @@
- import os
- 
- from blockdiag.tests.test_generate_diagram import (get_diagram_files,
--                                                   testcase_generator)
-+                                                   test_generate_with_separate)
- 
--import actdiag.command
- 
--
--def test_generate():
--    mainfunc = actdiag.command.main
--    basepath = os.path.dirname(__file__)
--    files = get_diagram_files(basepath)
--    options = []
--
--    for testcase in testcase_generator(basepath, mainfunc, files, options):
--        yield testcase
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe27fbb01918..ef4fc1bf8952 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -973,8 +973,6 @@ with pkgs;
 
   _7zz-rar = _7zz.override { enableUnfree = true; };
 
-  actdiag = with python3.pkgs; toPythonApplication actdiag;
-
   opnplug = adlplug.override { type = "OPN"; };
 
   aflplusplus = callPackage ../tools/security/aflplusplus { wine = null; };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7233c869f65a..0beb8bc76847 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -59,7 +59,7 @@ self: super: with self; {
 
   acres = callPackage ../development/python-modules/acres { };
 
-  actdiag = callPackage ../development/python-modules/actdiag { };
+  actdiag = callPackage ../by-name/ac/actdiag/unwrapped.nix { };
 
   actron-neo-api = callPackage ../development/python-modules/actron-neo-api { };
 
