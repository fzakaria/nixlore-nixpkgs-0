From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] python3Packages.clize: use disabledTests by unittestCheckHook
Date: Fri, 29 May 2026 05:29:14 +0000
Message-ID: <525430.patch.b55cd9eae5c8@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430/commits/b55cd9eae5c88ab244a2d176c766427bceeeff71
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clize/default.nix          | 28 ++++++++-----------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/clize/default.nix b/pkgs/development/python-modules/clize/default.nix
index fd8d7d6cb36c..b5bee24bb683 100644
--- a/pkgs/development/python-modules/clize/default.nix
+++ b/pkgs/development/python-modules/clize/default.nix
@@ -43,23 +43,17 @@ buildPythonPackage (finalAttrs: {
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
+  unittestStartDir = "clize/tests";
+
+  disabledTests = [
+    "test_help.ElementsFromAutodetectedDocstringTests.test_sphinx_has_sphinx_error_in_param_desc"
+    "test_help.ElementsFromAutodetectedDocstringTests.test_sphinx_has_sphinx_error_in_free_text"
+    "test_help.ElementsFromAutodetectedDocstringTests.test_clize_sphinx_error"
+    "test_help.ElementsFromAutodetectedDocstringTests.test_clize_has_sphinx_error"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    "test_help.ClizeWholeHelpTests.test_custom_param_help"
+  ];
 
   pythonImportsCheck = [ "clize" ];
 
