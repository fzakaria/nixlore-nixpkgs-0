From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/73] python3Packages.easyenergy: 2.2.0 -> 3.0.0
Date: Wed, 06 May 2026 16:41:53 +0000
Message-ID: <517365.patch.1aeb2bca2a47@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/1aeb2bca2a47423d73392f9f45ca2f81e30c32e1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/klaasnicolaas/python-easyenergy/compare/v2.2.0...v3.0.0

Changelog: https://github.com/klaasnicolaas/python-easyenergy/releases/tag/v3.0.0
---
 .../python-modules/easyenergy/default.nix     | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/easyenergy/default.nix b/pkgs/development/python-modules/easyenergy/default.nix
index 876a30e16942..d58b5b9b98b6 100644
--- a/pkgs/development/python-modules/easyenergy/default.nix
+++ b/pkgs/development/python-modules/easyenergy/default.nix
@@ -4,25 +4,27 @@
   aresponses,
   buildPythonPackage,
   fetchFromGitHub,
+  mashumaro,
   poetry-core,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-freezer,
   pytestCheckHook,
   syrupy,
+  typer,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "easyenergy";
-  version = "2.2.0";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "klaasnicolaas";
     repo = "python-easyenergy";
     tag = "v${version}";
-    hash = "sha256-AFEygSSHr7YJK4Yx4dvBVGR3wBswAeUNrC/7NndzfBg=";
+    hash = "sha256-aCRXL//hGJyG1eIonz/HJqFyG9eGKOoFhd6yD5zAR3s=";
   };
 
   postPatch = ''
@@ -30,13 +32,23 @@ buildPythonPackage rec {
       --replace '"0.0.0"' '"${version}"'
   '';
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  pythonRelaxDeps = [
+    "aiohttp"
+    "mashumaro"
+  ];
+
+  dependencies = [
     aiohttp
+    mashumaro
     yarl
   ];
 
+  optional-dependencies = {
+    cli = [ typer ];
+  };
+
   nativeCheckInputs = [
     aresponses
     pytest-asyncio
@@ -44,7 +56,8 @@ buildPythonPackage rec {
     pytest-freezer
     pytestCheckHook
     syrupy
-  ];
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
 
   pythonImportsCheck = [ "easyenergy" ];
 
@@ -68,6 +81,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/klaasnicolaas/python-easyenergy";
     changelog = "https://github.com/klaasnicolaas/python-easyenergy/releases/tag/${src.tag}";
     license = lib.licenses.mit;
+    mainProgram = "easyenergy";
     maintainers = with lib.maintainers; [ fab ];
   };
 }
