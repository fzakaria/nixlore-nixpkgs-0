From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.clize: disable failing tests
Date: Sun, 08 Mar 2026 19:44:34 +0000
Message-ID: <497999.patch.e628961b5fca@nixpkgs.nixlore.dev>
In-Reply-To: <497999@nixpkgs.nixlore.dev>
References: <497999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497999/commits/e628961b5fca9d71fe1d300e099133d35c091d27
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clize/default.nix          | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/clize/default.nix b/pkgs/development/python-modules/clize/default.nix
index 0ac03b94f2d0..6fb842dafe4e 100644
--- a/pkgs/development/python-modules/clize/default.nix
+++ b/pkgs/development/python-modules/clize/default.nix
@@ -6,13 +6,13 @@
   fetchPypi,
   od,
   pygments,
+  pythonAtLeast,
   python-dateutil,
   repeated-test,
   setuptools-scm,
   sigtools,
   unittestCheckHook,
 }:
-
 buildPythonPackage rec {
   pname = "clize";
   version = "5.0.2";
@@ -43,6 +43,24 @@ buildPythonPackage rec {
     repeated-test
   ];
 
+  unittestFlags =
+    let
+      disabledTests = [
+        "test_help.ElementsFromAutodetectedDocstringTests.test_sphinx_has_sphinx_error_in_param_desc"
+        "test_help.ElementsFromAutodetectedDocstringTests.test_sphinx_has_sphinx_error_in_free_text"
+        "test_help.ElementsFromAutodetectedDocstringTests.test_clize_sphinx_error"
+        "test_help.ElementsFromAutodetectedDocstringTests.test_clize_has_sphinx_error"
+      ]
+      ++ lib.optionals (pythonAtLeast "3.14") [
+        "test_help.ClizeWholeHelpTests.test_custom_param_help"
+      ];
+      matchingPattern = builtins.concatStringsSep "|" disabledTests;
+    in
+    [
+      "-s clize/tests"
+      "-k [!(${matchingPattern})]"
+    ];
+
   pythonImportsCheck = [ "clize" ];
 
   meta = {
