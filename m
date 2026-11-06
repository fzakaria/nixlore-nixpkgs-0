From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.pysmhi: 2.0.0 -> 2.1.0
Date: Fri, 06 Nov 2026 01:24:15 +0000
Message-ID: <583840.patch.0a5d2eaeefe2@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/0a5d2eaeefe25e661b22ce38852f7156fc176246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gjohansson-ST/pysmhi/compare/v2.0.0...2.1.0

Changelog: https://github.com/gjohansson-ST/pysmhi/releases/tag/2.1.0
---
 pkgs/development/python-modules/pysmhi/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pysmhi/default.nix b/pkgs/development/python-modules/pysmhi/default.nix
index 3b714485dfe8..948d78c8ae02 100644
--- a/pkgs/development/python-modules/pysmhi/default.nix
+++ b/pkgs/development/python-modules/pysmhi/default.nix
@@ -1,12 +1,13 @@
 {
   aiohttp,
-  aresponses,
+  aiointercept,
   buildPythonPackage,
   fetchFromGitHub,
   freezegun,
   lib,
   poetry-core,
   pyprojectVersionPatchHook,
+  pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
   syrupy,
@@ -14,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pysmhi";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gjohansson-ST";
     repo = "pysmhi";
-    tag = "v${version}";
-    hash = "sha256-9t/mhmQfNwuX2QVS1OOeKZOARXK9otjGtwJEfVeizPU=";
+    tag = version;
+    hash = "sha256-QGpheSXmYWLgrIYg98qBgR2R6pFCH1eB0HQPK1T3/qo=";
   };
 
   nativeBuildInputs = [
@@ -37,8 +38,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "pysmhi" ];
 
   nativeCheckInputs = [
-    aresponses
+    aiointercept
     freezegun
+    pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
     syrupy
