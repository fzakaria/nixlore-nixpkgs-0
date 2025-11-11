From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cx-freeze: 8.3.0 -> 8.5.0
Date: Tue, 11 Nov 2025 04:20:37 +0000
Message-ID: <460563.patch.18979948a66f@nixpkgs.nixlore.dev>
In-Reply-To: <460563@nixpkgs.nixlore.dev>
References: <460563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460563/commits/18979948a66fdb08bd1534dac70f42d98fa6614e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/marcelotduarte/cx_Freeze/compare/8.3.0...8.5.0

Changelog: https://github.com/marcelotduarte/cx_Freeze/releases/tag/8.4.0
           https://github.com/marcelotduarte/cx_Freeze/releases/tag/8.4.1
           https://github.com/marcelotduarte/cx_Freeze/releases/tag/8.5.0
---
 .../python-modules/cx-freeze/default.nix      | 36 +++++++++++++++----
 .../cx-freeze/fix-tests-relative-path.patch   | 19 +++++-----
 2 files changed, 39 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
index 48dacf09a566..e480fd4df4bd 100644
--- a/pkgs/development/python-modules/cx-freeze/default.nix
+++ b/pkgs/development/python-modules/cx-freeze/default.nix
@@ -9,6 +9,7 @@
 
   # dependencies
   filelock,
+  freeze-core,
   packaging,
   tomli,
 
@@ -19,23 +20,30 @@
   dmgbuild,
 
   # tests
-  ensureNewerSourcesForZipFilesHook,
+  backports-zstd,
+  numpy,
+  pillow,
   pytest-mock,
   pytestCheckHook,
+  pytz,
+  scikit-image,
+  scikit-learn,
+  scipy,
+  tzdata,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "cx-freeze";
-  version = "8.3.0";
+  version = "8.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marcelotduarte";
     repo = "cx_Freeze";
     tag = version;
-    hash = "sha256-PhUzHSn9IqUcb11D0kRT8zhmZ/KusTBDpAempiDN4Rc=";
+    hash = "sha256-wGsI1Z5bcpmxnJLvgorzWxosh5+xtDZsK1YWvt7tggc=";
   };
 
   patches = [
@@ -46,7 +54,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=77.0.3,<=80.4.0" "setuptools>=77.0.3"
+      --replace-fail "setuptools>=78.1.1,<81" "setuptools>=78.1.1"
   '';
 
   build-system = [
@@ -60,8 +68,9 @@ buildPythonPackage rec {
   pythonRemoveDeps = [ "patchelf" ];
 
   dependencies = [
-    distutils
+    #distutils
     filelock
+    freeze-core
     packaging
     setuptools
   ]
@@ -84,21 +93,34 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    numpy
+    pillow
     pytest-mock
     pytestCheckHook
+    pytz
+    scikit-image
+    scikit-learn
+    scipy
+    tzdata
     writableTmpDirAsHomeHook
     versionCheckHook
+  ]
+  ++ lib.optionals (pythonOlder "3.14") [
+    backports-zstd
   ];
-  versionCheckProgram = "${placeholder "out"}/bin/cxfreeze";
-  versionCheckProgramArg = "--version";
 
   preCheck = ''
     rm -rf cx_Freeze
   '';
 
+  disabledTestPaths = [
+    "samples"
+  ];
+
   disabledTests = [
     # Require internet access
     "test_bdist_appimage_download_appimagetool"
+    "test_bdist_appimage_download_runtime"
     "test_bdist_appimage_target_name"
     "test_bdist_appimage_target_name_and_version"
     "test_bdist_appimage_target_name_and_version_none"
diff --git a/pkgs/development/python-modules/cx-freeze/fix-tests-relative-path.patch b/pkgs/development/python-modules/cx-freeze/fix-tests-relative-path.patch
index 4fdd64676a8c..4f6c4d1dc3a8 100644
--- a/pkgs/development/python-modules/cx-freeze/fix-tests-relative-path.patch
+++ b/pkgs/development/python-modules/cx-freeze/fix-tests-relative-path.patch
@@ -1,15 +1,16 @@
 diff --git a/tests/conftest.py b/tests/conftest.py
-index 04400a17..1facf55d 100644
+index de76c5f3..841b83b7 100644
 --- a/tests/conftest.py
 +++ b/tests/conftest.py
-@@ -46,9 +46,7 @@ class TempPackage:
-         # environment
+@@ -80,9 +80,9 @@ class TempPackage:
+         self.python: Path = sysexe
          self.system_path: Path = Path(os.getcwd())
-         self.system_prefix: Path = Path(sys.prefix)
--        self.relative_site = Path(pytest.__file__).parent.parent.relative_to(
--            self.system_prefix
--        )
-+        self.relative_site = Path(pytest.__file__).resolve().parent.parent
+         self.system_prefix: Path = prefix
+-        self.relative_bin: str = sysexe.parent.relative_to(prefix).as_posix()
++        self.relative_bin: str = sysexe.resolve().parent
+         self.relative_site: str = (
+-            Path(pytest.__file__).parent.parent.relative_to(prefix).as_posix()
++            Path(pytest.__file__).resolve().parent.parent
+         )
  
          # make a temporary directory and set it as current
-         name = request.node.name
