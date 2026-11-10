From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clize: fix tests
Date: Tue, 10 Nov 2026 21:08:48 +0000
Message-ID: <586402.patch.794a17902ef0@nixpkgs.nixlore.dev>
In-Reply-To: <586402@nixpkgs.nixlore.dev>
References: <586402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586402/commits/794a17902ef081b815b088749a0060ad35ad232f
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../python-modules/clize/default.nix          | 28 +++++++------------
 1 file changed, 10 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/clize/default.nix b/pkgs/development/python-modules/clize/default.nix
index fd8d7d6cb36c..846a9fa39302 100644
--- a/pkgs/development/python-modules/clize/default.nix
+++ b/pkgs/development/python-modules/clize/default.nix
@@ -6,7 +6,6 @@
   fetchPypi,
   od,
   pygments,
-  pythonAtLeast,
   python-dateutil,
   repeated-test,
   setuptools-scm,
@@ -36,6 +35,12 @@ buildPythonPackage (finalAttrs: {
     datetime = [ python-dateutil ];
   };
 
+  postPatch = ''
+    # the simulated old docutils only ignores the 0.21 wording of these deprecation warnings
+    substituteInPlace clize/tests/test_help.py \
+      --replace-fail '"message": r".*Option.*\b0\.21\b.*"' '"message": r"The frontend\.Option(Parser)? class .*"'
+  '';
+
   nativeCheckInputs = [
     pygments
     unittestCheckHook
@@ -43,23 +48,10 @@ buildPythonPackage (finalAttrs: {
     repeated-test
   ];
 
-  unittestFlags =
-    let
-      disabledTests = [
-        "test_help.ElementsFromAutodetectedDocstringTests.test_sphinx_has_sphinx_error_in_param_desc"
-        "test_help.ElementsFromAutodetectedDocstringTests.test_sphinx_has_sphinx_error_in_free_text"
-        "test_help.ElementsFromAutodetectedDocstringTests.test_clize_sphinx_error"
-        "test_help.ElementsFromAutodetectedDocstringTests.test_clize_has_sphinx_error"
-      ]
-      ++ lib.optionals (pythonAtLeast "3.14") [
-        "test_help.ClizeWholeHelpTests.test_custom_param_help"
-      ];
-      matchingPattern = builtins.concatStringsSep "|" disabledTests;
-    in
-    [
-      "-s clize/tests"
-      "-k [!(${matchingPattern})]"
-    ];
+  unittestFlags = [
+    "-s"
+    "clize/tests"
+  ];
 
   pythonImportsCheck = [ "clize" ];
 
