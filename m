From: "puzzlewolf" <nixos@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.reqif: fix runtime dependency, minor cleanup
Date: Thu, 28 Aug 2025 11:58:27 +0000
Message-ID: <437894.patch.fff977b945d8@nixpkgs.nixlore.dev>
In-Reply-To: <437894@nixpkgs.nixlore.dev>
References: <437894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437894/commits/fff977b945d817c19ed41d1529eb5fe65e4be4dc
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reqif/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/reqif/default.nix b/pkgs/development/python-modules/reqif/default.nix
index b45ca4d2bad6..0e6424ab85e7 100644
--- a/pkgs/development/python-modules/reqif/default.nix
+++ b/pkgs/development/python-modules/reqif/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  beautifulsoup4,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
@@ -8,7 +7,6 @@
   lxml,
   pytestCheckHook,
   python,
-  pythonOlder,
   xmlschema,
 }:
 
@@ -17,8 +15,6 @@ buildPythonPackage rec {
   version = "0.0.46";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "reqif";
@@ -32,15 +28,15 @@ buildPythonPackage rec {
       "\"${placeholder "out"}/${python.sitePackages}/reqif\""
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     hatchling
   ];
 
-  propagatedBuildInputs = [
-    beautifulsoup4
+  dependencies = with python.pkgs; [
     lxml
     jinja2
     xmlschema
+    openpyxl
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
