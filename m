From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unstructured-client: 0.42.12 -> 0.43.2
Date: Mon, 27 Apr 2026 22:42:50 +0000
Message-ID: <514241.patch.6e77c4bdd24f@nixpkgs.nixlore.dev>
In-Reply-To: <514241@nixpkgs.nixlore.dev>
References: <514241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514241/commits/6e77c4bdd24f6c6b7646cff4e12675a47cfd6533
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Unstructured-IO/unstructured-python-client/compare/v0.42.12...v0.43.2

Changelog: https://github.com/Unstructured-IO/unstructured-python-client/blob/v0.43.2/RELEASES.md
---
 .../python-modules/unstructured-client/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured-client/default.nix b/pkgs/development/python-modules/unstructured-client/default.nix
index 7959204b7581..5c6c951288a5 100644
--- a/pkgs/development/python-modules/unstructured-client/default.nix
+++ b/pkgs/development/python-modules/unstructured-client/default.nix
@@ -1,13 +1,11 @@
 {
   aiofiles,
   buildPythonPackage,
-  cryptography,
   deepdiff,
   fetchFromGitHub,
   httpcore,
   httpx,
   lib,
-  poetry-core,
   pydantic,
   pypdf,
   pypdfium2,
@@ -15,33 +13,29 @@
   pytestCheckHook,
   python,
   requests-toolbelt,
+  setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "unstructured-client";
-  version = "0.42.12";
+  version = "0.43.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Unstructured-IO";
     repo = "unstructured-python-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xuaGvQEu1QpLn33AUgdWW120pVVNVPL08U/SCA7kGvc=";
+    hash = "sha256-Y/qhgm+mmKNPZhx/km02i7sc31izQH72REXYrKY++OM=";
   };
 
   preBuild = ''
     ${python.interpreter} scripts/prepare_readme.py
   '';
 
-  build-system = [ poetry-core ];
-
-  pythonRelaxDeps = [
-    "pydantic"
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     aiofiles
-    cryptography
     httpcore
     httpx
     pydantic
