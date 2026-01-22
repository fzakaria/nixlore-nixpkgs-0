From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.csvw: modernize
Date: Thu, 22 Jan 2026 23:43:02 +0000
Message-ID: <482851.patch.93d1d04afc92@nixpkgs.nixlore.dev>
In-Reply-To: <482851@nixpkgs.nixlore.dev>
References: <482851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482851/commits/93d1d04afc921ae401875b62a33bb52ab760bb8b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/csvw/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/csvw/default.nix b/pkgs/development/python-modules/csvw/default.nix
index 7872d1b5985e..7c768d3b08e7 100644
--- a/pkgs/development/python-modules/csvw/default.nix
+++ b/pkgs/development/python-modules/csvw/default.nix
@@ -12,6 +12,7 @@
   rdflib,
   requests,
   rfc3986,
+  setuptools,
   termcolor,
   uritemplate,
   pytestCheckHook,
@@ -20,15 +21,15 @@
   requests-mock,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "csvw";
   version = "3.7.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cldf";
     repo = "csvw";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HftvI4xJy/MX0WTIFNyZqNqIJIlHsWhhURpeQ1XqrT0=";
   };
 
@@ -37,7 +38,9 @@ buildPythonPackage rec {
       --replace-fail "'frictionless'" "'${lib.getExe frictionless}'"
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     attrs
     babel
     frictionless
@@ -59,6 +62,8 @@ buildPythonPackage rec {
     requests-mock
   ];
 
+  pythonRelaxDeps = [ "rfc3986" ];
+
   disabledTests = [
     # this test is flaky on darwin because it depends on the resolution of filesystem mtimes
     # https://github.com/cldf/csvw/blob/45584ad63ff3002a9b3a8073607c1847c5cbac58/tests/test_db.py#L257
@@ -78,4 +83,4 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})
