From: "Gon Solo" <gonsolo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gdsfactory: 9.20.1 -> 9.32.1
Date: Fri, 30 Jan 2026 16:20:30 +0000
Message-ID: <485393.patch.468d9b621d1a@nixpkgs.nixlore.dev>
In-Reply-To: <485393@nixpkgs.nixlore.dev>
References: <485393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485393/commits/468d9b621d1af5955369e11be3faa9fdb07ea461
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gdsfactory/default.nix     | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/gdsfactory/default.nix b/pkgs/development/python-modules/gdsfactory/default.nix
index 7e35b8d2decd..2929dacda135 100644
--- a/pkgs/development/python-modules/gdsfactory/default.nix
+++ b/pkgs/development/python-modules/gdsfactory/default.nix
@@ -5,11 +5,13 @@
 
   # build-system
   flit-core,
+  pythonRelaxDepsHook,
 
   # dependencies
   jinja2,
   loguru,
   matplotlib,
+  natsort,
   numpy,
   orjson,
   pandas,
@@ -44,24 +46,31 @@
   pytest-regressions,
   pytestCheckHook,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gdsfactory";
-  version = "9.20.1";
+  version = "9.32.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gdsfactory";
     repo = "gdsfactory";
-    tag = "v${version}";
-    hash = "sha256-TpMi0Rv6sQA8uAPGl6iR1qgTU7havBlWmdz98DROoSk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uXFH+6uZx+fFo1QfozI/JVomchFlnWx805CwbAj7CPQ=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [
+    flit-core
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
 
   dependencies = [
     jinja2
     loguru
     matplotlib
+    natsort
     numpy
     orjson
     pandas
@@ -101,6 +110,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "pydantic"
     "trimesh"
+    "kfactory"
   ];
 
   # tests require >32GB of RAM
@@ -111,8 +121,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library to generate GDS layouts";
     homepage = "https://github.com/gdsfactory/gdsfactory";
-    changelog = "https://github.com/gdsfactory/gdsfactory/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/gdsfactory/gdsfactory/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fbeffa ];
   };
-}
+})
