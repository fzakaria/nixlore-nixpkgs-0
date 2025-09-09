From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docformatter: modernize
Date: Tue, 09 Sep 2025 21:34:57 +0000
Message-ID: <441594.patch.8e15fff54133@nixpkgs.nixlore.dev>
In-Reply-To: <441594@nixpkgs.nixlore.dev>
References: <441594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441594/commits/8e15fff541333de3a7486695980d6a0a9307e079
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docformatter/default.nix   | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/docformatter/default.nix b/pkgs/development/python-modules/docformatter/default.nix
index 6031ee190f68..09f0c930c4f9 100644
--- a/pkgs/development/python-modules/docformatter/default.nix
+++ b/pkgs/development/python-modules/docformatter/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   poetry-core,
   charset-normalizer,
-  tomli,
   untokenize,
   mock,
   pytestCheckHook,
@@ -14,10 +13,7 @@
 buildPythonPackage rec {
   pname = "docformatter";
   version = "1.7.7";
-
-  disabled = pythonOlder "3.7";
-
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyCQA";
@@ -29,17 +25,14 @@ buildPythonPackage rec {
   patches = [ ./test-path.patch ];
 
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace 'charset_normalizer = "^2.0.0"' 'charset_normalizer = ">=2.0.0"'
     substituteInPlace tests/conftest.py \
       --subst-var-by docformatter $out/bin/docformatter
   '';
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     charset-normalizer
-    tomli
     untokenize
   ];
 
@@ -49,10 +42,8 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # Disable failing tests until https://github.com/PyCQA/docformatter/issues/274 is fixed upstream
-    "test_do_format_code.py"
-    "test_docformatter.py"
-    # some different issue
+    # AssertionError: assert 'utf_16' == 'latin-1'
+    # fixed by https://github.com/PyCQA/docformatter/pull/323
     "test_detect_encoding_with_undetectable_encoding"
   ];
 
