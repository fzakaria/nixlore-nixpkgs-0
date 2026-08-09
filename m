From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mutagen: 1.47.0 -> 1.48.1
Date: Sun, 09 Aug 2026 16:34:16 +0000
Message-ID: <550845.patch.0b2788231866@nixpkgs.nixlore.dev>
In-Reply-To: <550845@nixpkgs.nixlore.dev>
References: <550845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550845/commits/0b278823186660c22079b36f7c0fff9ed740acab
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/quodlibet/mutagen/compare/release-1.47.0...release-1.48.1

Changelog: https://mutagen.readthedocs.io/en/latest/changelog.html#release-1-48-1
---
 .../python-modules/mutagen/default.nix        | 52 ++++++-------------
 1 file changed, 17 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/python-modules/mutagen/default.nix b/pkgs/development/python-modules/mutagen/default.nix
index 677fa4fee99c..fa2a976603e9 100644
--- a/pkgs/development/python-modules/mutagen/default.nix
+++ b/pkgs/development/python-modules/mutagen/default.nix
@@ -1,15 +1,13 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  fetchpatch,
+  fetchFromGitHub,
 
   # build-system
   setuptools,
 
   # docs
-  python,
-  sphinx,
+  sphinxHook,
   sphinx-rtd-theme,
 
   # tests
@@ -17,53 +15,37 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mutagen";
-  version = "1.47.0";
+  version = "1.48.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-cZ+t7wqXjDG0zzyVYmGzxYtpSLMgIweKIRex3gnw/Jk=";
+  src = fetchFromGitHub {
+    owner = "quodlibet";
+    repo = "mutagen";
+    tag = "release-${finalAttrs.version}";
+    hash = "sha256-CasNC5oW59WOUr7WSu4lUnYYzs6ow8RuJAylqNW7geA=";
   };
 
-  patches = [
-    # fix compatibility with hypothesis CI profile
-    # (remove on next release)
-    (fetchpatch {
-      url = "https://github.com/quodlibet/mutagen/commit/967212631719de1aeccbd6855c5b6d03f271fdfe.patch";
-      hash = "sha256-jfCz8qTGZpnP6ICMB9K/Dgyp9TQeMuDq+V6kPFA3Q44=";
-    })
-  ];
-
   outputs = [
     "out"
     "doc"
   ];
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
-    sphinx
-    sphinx-rtd-theme
   ];
 
-  postInstall = ''
-    ${python.pythonOnBuildForHost.interpreter} setup.py build_sphinx --build-dir=$doc
-  '';
+  nativeBuildInputs = [
+    sphinxHook
+    sphinx-rtd-theme
+  ];
 
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # Hypothesis produces unreliable results: Falsified on the first call but did not on a subsequent one
-    "test_test_fileobj_save"
-    "test_test_fileobj_load"
-    "test_test_fileobj_delete"
-    "test_mock_fileobj"
-  ];
-
   pythonImportsCheck = [ "mutagen" ];
 
   meta = {
@@ -80,9 +62,9 @@ buildPythonPackage rec {
     '';
     homepage = "https://mutagen.readthedocs.io";
     changelog = "https://mutagen.readthedocs.io/en/latest/changelog.html#release-${
-      lib.replaceStrings [ "." ] [ "-" ] version
+      lib.replaceString "." "-" finalAttrs.version
     }";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
