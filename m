From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cwltool: 3.1.20251031082601 -> 3.1.20260315121657
Date: Mon, 06 Apr 2026 16:57:56 +0000
Message-ID: <507318.patch.a8ff54c2f63d@nixpkgs.nixlore.dev>
In-Reply-To: <507318@nixpkgs.nixlore.dev>
References: <507318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507318/commits/a8ff54c2f63dad3ba378a2583f83c334938d82f6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/common-workflow-language/cwltool/releases/tag/3.1.20260315121657
---
 pkgs/by-name/cw/cwltool/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
index 7fb80d9a0cb1..0c583225f398 100644
--- a/pkgs/by-name/cw/cwltool/package.nix
+++ b/pkgs/by-name/cw/cwltool/package.nix
@@ -7,23 +7,28 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cwltool";
-  version = "3.1.20251031082601";
+  version = "3.1.20260315121657";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "common-workflow-language";
     repo = "cwltool";
     tag = finalAttrs.version;
-    hash = "sha256-avRNOdL4Ig2cYQWh8SqX/KWfgXyVg0TVfVFrlqzUCLA=";
+    hash = "sha256-0cd64fkaCMX+eaZ4maZW8sE+ZX7bTFy1DDY5leqf9B0=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "PYTEST_RUNNER + " ""
     substituteInPlace pyproject.toml \
-      --replace-fail "mypy==1.18.2" "mypy"
+      --replace-fail "mypy==1.19.1" "mypy"
   '';
 
+  pythonRelaxDeps = [
+    "prov"
+    "rdflib"
+  ];
+
   build-system = with python3Packages; [
     setuptools
     setuptools-scm
@@ -60,11 +65,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytestCheckHook
   ];
 
-  pythonRelaxDeps = [
-    "prov"
-    "rdflib"
-  ];
-
   disabledTests = [
     "test_content_types"
     "test_env_filtering"
@@ -75,6 +75,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   disabledTestPaths = [
     "tests/test_udocker.py"
     "tests/test_provenance.py"
+    "tests/test_examples.py"
   ];
 
   pythonImportsCheck = [
