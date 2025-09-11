From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.flasgger: run tests
Date: Thu, 11 Sep 2025 16:38:27 +0000
Message-ID: <442086.patch.21ac7151511c@nixpkgs.nixlore.dev>
In-Reply-To: <442086@nixpkgs.nixlore.dev>
References: <442086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442086/commits/21ac7151511cd8152151c75f0a6e61da304ec968
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flasgger/default.nix       | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flasgger/default.nix b/pkgs/development/python-modules/flasgger/default.nix
index dab9287e1b3e..1cc0d1fb7648 100644
--- a/pkgs/development/python-modules/flasgger/default.nix
+++ b/pkgs/development/python-modules/flasgger/default.nix
@@ -2,12 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
+
+  # build-system
+  setuptools,
 
   # dependencies
   flask,
   jsonschema,
   mistune,
+  packaging,
   pyyaml,
   six,
   werkzeug,
@@ -19,7 +22,7 @@
 buildPythonPackage rec {
   pname = "flasgger";
   version = "0.9.7.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "flasgger";
@@ -28,10 +31,13 @@ buildPythonPackage rec {
     hash = "sha256-ULEf9DJiz/S2wKlb/vjGto8VCI0QDcm0pkU5rlOwtiE=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     flask
     jsonschema
     mistune
+    packaging
     pyyaml
     six
     werkzeug
@@ -41,7 +47,14 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  doCheck = false; # missing flex dependency
+  enabledTestPaths = [
+    "tests"
+  ];
+
+  disabledTestPaths = [
+    # missing flex dependency
+    "tests/test_examples.py"
+  ];
 
   meta = with lib; {
     description = "Easy OpenAPI specs and Swagger UI for your Flask API";
