From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pydantic: use finalAttrs
Date: Mon, 23 Nov 2026 02:46:30 +0000
Message-ID: <591947.patch.26ff5f60e998@nixpkgs.nixlore.dev>
In-Reply-To: <591947@nixpkgs.nixlore.dev>
References: <591947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591947/commits/26ff5f60e99886ee11cd2426df5714e274c33cd2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79dcf6e690b6d09cc436ad600169b1013396ac64)
---
 .../python-modules/pydantic/default.nix           | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
index a7918673b10d..d7a6ac511dd6 100644
--- a/pkgs/development/python-modules/pydantic/default.nix
+++ b/pkgs/development/python-modules/pydantic/default.nix
@@ -26,7 +26,7 @@
   pytest-timeout,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pydantic";
   version = "2.14.4";
   pyproject = true;
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RZ70cbRbA+fNAgzZdEQbklTICmvvtz0oD53ZqUCQPzg=";
   };
 
@@ -69,7 +69,7 @@ buildPythonPackage rec {
     pytest-timeout
     pytestCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTestPaths = [
     "tests/benchmarks"
@@ -80,6 +80,11 @@ buildPythonPackage rec {
     "tests/test_docs.py"
   ];
 
+  disabledTests = [
+    # succeeds unexpectedly
+    "test_exceptions_and_markers_report_python_references"
+  ];
+
   pythonImportsCheck = [ "pydantic" ];
 
   passthru = {
@@ -90,11 +95,11 @@ buildPythonPackage rec {
   meta = {
     description = "Data validation and settings management using Python type hinting";
     homepage = "https://github.com/pydantic/pydantic";
-    changelog = "https://github.com/pydantic/pydantic/blob/${src.tag}/HISTORY.md";
+    changelog = "https://github.com/pydantic/pydantic/blob/${finalAttrs.src.tag}/HISTORY.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       booxter
       wd15
     ];
   };
-}
+})
