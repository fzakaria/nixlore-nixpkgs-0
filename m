From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.pysmhi: 2.1.0 -> 3.0.1
Date: Thu, 03 Dec 2026 01:25:37 +0000
Message-ID: <596878.patch.7ff70f1f6d8e@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/7ff70f1f6d8e4809fb84c1be51b4e02a93e45f62
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gjohansson-ST/pysmhi/compare/2.1.0...3.0.1

Changelog: https://github.com/gjohansson-ST/pysmhi/releases/tag/3.0.1
---
 pkgs/development/python-modules/pysmhi/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmhi/default.nix b/pkgs/development/python-modules/pysmhi/default.nix
index 720c4ce0c356..2ecfe9b3a17e 100644
--- a/pkgs/development/python-modules/pysmhi/default.nix
+++ b/pkgs/development/python-modules/pysmhi/default.nix
@@ -5,24 +5,26 @@
   fetchFromGitHub,
   freezegun,
   lib,
+  pillow,
   poetry-core,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
+  shapely,
   syrupy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pysmhi";
-  version = "2.1.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gjohansson-ST";
     repo = "pysmhi";
     tag = finalAttrs.version;
-    hash = "sha256-QGpheSXmYWLgrIYg98qBgR2R6pFCH1eB0HQPK1T3/qo=";
+    hash = "sha256-es+FA5rCOu8zTDnoyAY8zFCuogcKs8nDL2tqJR4xgR8=";
   };
 
   nativeBuildInputs = [
@@ -33,6 +35,8 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     aiohttp
+    pillow
+    shapely
   ];
 
   pythonImportsCheck = [ "pysmhi" ];
