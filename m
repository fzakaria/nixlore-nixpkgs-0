From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python3Packages.evohome-async: 2.1.0 -> 3.1.0
Date: Fri, 06 Nov 2026 01:24:37 +0000
Message-ID: <583840.patch.3ad65acfdd96@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/3ad65acfdd9633f90f26ac018e98eb4fe3b1567a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zxdavb/evohome-async/releases/tag/v3.1.0
---
 .../python-modules/evohome-async/default.nix         | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/evohome-async/default.nix b/pkgs/development/python-modules/evohome-async/default.nix
index f6f8daa0df96..69b30b725633 100644
--- a/pkgs/development/python-modules/evohome-async/default.nix
+++ b/pkgs/development/python-modules/evohome-async/default.nix
@@ -2,7 +2,6 @@
   lib,
   aiofiles,
   aiohttp,
-  aioresponses,
   aiozoneinfo,
   asyncclick,
   buildPythonPackage,
@@ -11,26 +10,28 @@
   hatchling,
   hatch-vcs,
   keyring,
+  probatio,
   pytest-asyncio,
   pytest-freezer,
   pytestCheckHook,
   pyyaml,
   syrupy,
-  voluptuous,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "evohome-async";
-  version = "2.1.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zxdavb";
     repo = "evohome-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1wWUYhDj8lO8q8YF251z9uQDQTozTf5kIUjrNLrNdQA=";
+    hash = "sha256-NoaW5wSOdYcWXPuK/mqSwaVoeh8N0uyNw08ih/729WM=";
   };
 
+  pythonRelaxDeps = [ "aiohttp" ];
+
   build-system = [
     hatchling
     hatch-vcs
@@ -39,7 +40,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohttp
     aiozoneinfo
-    voluptuous
+    probatio
   ];
 
   optional-dependencies = {
@@ -52,7 +53,6 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
-    aioresponses
     pytest-asyncio
     pytest-freezer
     pytestCheckHook
