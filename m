From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python313Packages.maison: 2.0.0 -> 2.0.2
Date: Fri, 03 Oct 2025 07:59:00 +0000
Message-ID: <448168.patch.b9e92a663752@nixpkgs.nixlore.dev>
In-Reply-To: <448168@nixpkgs.nixlore.dev>
References: <448168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448168/commits/b9e92a6637521aadbca1093aec58c46344fc4dc9
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dbatten5/maison/releases/tag/v2.0.2
---
 .../python-modules/maison/default.nix         | 33 +++++++++----------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/maison/default.nix b/pkgs/development/python-modules/maison/default.nix
index 72abcafee704..8202ab42651a 100644
--- a/pkgs/development/python-modules/maison/default.nix
+++ b/pkgs/development/python-modules/maison/default.nix
@@ -1,51 +1,50 @@
 {
   lib,
   buildPythonPackage,
-  click,
   fetchFromGitHub,
-  poetry-core,
+  loguru,
+  platformdirs,
   pydantic,
   pytestCheckHook,
-  pythonOlder,
-  toml,
+  setuptools,
+  typer,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "maison";
-  version = "2.0.0";
+  version = "2.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "dbatten5";
     repo = "maison";
     tag = "v${version}";
-    hash = "sha256-1hsnSYDoCO5swWm3B4R5eXs0Mn4s8arlCQKfsS1OWRk=";
+    hash = "sha256-F0mxOeLFDCiPhhKaaUy4qV//Pb2JXCtOLNB1uW2KWZY=";
   };
 
-  pythonRelaxDeps = [ "pydantic" ];
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [
-    poetry-core
+  dependencies = [
+    loguru
+    platformdirs
+    typer
+    typing-extensions
   ];
 
-  propagatedBuildInputs = [
-    click
+  checkInputs = [
     pydantic
-    toml
+    pytestCheckHook
   ];
 
-  checkInputs = [ pytestCheckHook ];
-
   pythonImportsCheck = [ "maison" ];
 
   meta = with lib; {
     description = "Library to read settings from config files";
-    mainProgram = "maison";
     homepage = "https://github.com/dbatten5/maison";
     changelog = "https://github.com/dbatten5/maison/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    mainProgram = "maison";
   };
 }
