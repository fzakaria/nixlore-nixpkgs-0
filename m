From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.fuzzywuzzy: enable tests
Date: Thu, 25 Jun 2026 11:32:37 +0000
Message-ID: <535254.patch.0149e7ce8bb9@nixpkgs.nixlore.dev>
In-Reply-To: <535254@nixpkgs.nixlore.dev>
References: <535254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535254/commits/0149e7ce8bb9c0a80d608f5e738a00db34f79192
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fuzzywuzzy/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fuzzywuzzy/default.nix b/pkgs/development/python-modules/fuzzywuzzy/default.nix
index b6181f23f9af..28dad040f86b 100644
--- a/pkgs/development/python-modules/fuzzywuzzy/default.nix
+++ b/pkgs/development/python-modules/fuzzywuzzy/default.nix
@@ -2,11 +2,10 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pytestCheckHook,
   setuptools,
   levenshtein,
   pycodestyle,
-  hypothesis,
-  pytest,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -27,9 +26,12 @@ buildPythonPackage (finalAttrs: {
   dependencies = [ levenshtein ];
 
   nativeCheckInputs = [
+    pytestCheckHook
     pycodestyle
-    hypothesis
-    pytest
+  ];
+
+  pythonImportsCheck = [
+    "fuzzywuzzy"
   ];
 
   meta = {
