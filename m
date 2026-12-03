From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.brother: 6.2.0 -> 7.0.0
Date: Thu, 03 Dec 2026 01:24:46 +0000
Message-ID: <596878.patch.88ae88d204cc@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/88ae88d204ccfbc2e0ae01c41b785ee41e56309a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bieniu/brother/compare/6.2.0...7.0.0

Changelog: https://github.com/bieniu/brother/releases/tag/7.0.0
---
 pkgs/development/python-modules/brother/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brother/default.nix b/pkgs/development/python-modules/brother/default.nix
index 3bc6f6d4753a..fe905afe9172 100644
--- a/pkgs/development/python-modules/brother/default.nix
+++ b/pkgs/development/python-modules/brother/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   freezegun,
   dacite,
+  pyasn1,
   pyprojectVersionPatchHook,
   pysnmp,
   pytest-asyncio,
@@ -12,11 +13,12 @@
   pythonOlder,
   setuptools,
   syrupy,
+  tenacity,
 }:
 
 buildPythonPackage rec {
   pname = "brother";
-  version = "6.2.0";
+  version = "7.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -25,7 +27,7 @@ buildPythonPackage rec {
     owner = "bieniu";
     repo = "brother";
     tag = version;
-    hash = "sha256-VMdKcm8XUqNL3W02G9fclBUYkNKHQQb1bq1ZhpiRYs8=";
+    hash = "sha256-m+4WdqAMcaTigQDtsuidb20oAClB6ogyTXHhih8/il0=";
   };
 
   nativeBuildInputs = [
@@ -36,7 +38,9 @@ buildPythonPackage rec {
 
   dependencies = [
     dacite
+    pyasn1
     pysnmp
+    tenacity
   ];
 
   nativeCheckInputs = [
