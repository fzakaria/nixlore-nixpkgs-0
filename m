From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/32] python3Packages.openccu-loom-client: 2026.8.26 -> 2026.9.3
Date: Sun, 06 Sep 2026 01:29:06 +0000
Message-ID: <560380.patch.35912e39928d@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/35912e39928da77d776be0483cccc044f2e9b0ed
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/openccu-loom-client/compare/2026.8.26...2026.9.3

Changelog: https://github.com/SukramJ/openccu-loom-client/blob/2026.9.3/changelog.md
---
 .../python-modules/openccu-loom-client/default.nix     | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/openccu-loom-client/default.nix b/pkgs/development/python-modules/openccu-loom-client/default.nix
index 3dc3688e97ea..d39d7c21cd09 100644
--- a/pkgs/development/python-modules/openccu-loom-client/default.nix
+++ b/pkgs/development/python-modules/openccu-loom-client/default.nix
@@ -3,18 +3,19 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
+  gitMinimal,
   lib,
-  openccu-loom-types,
   pydantic,
   pytest-asyncio,
   pytestCheckHook,
   python-slugify,
+  pyyaml,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "openccu-loom-client";
-  version = "2026.8.26";
+  version = "2026.9.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "openccu-loom-client";
     tag = finalAttrs.version;
-    hash = "sha256-DjJqT13U2q7ubCWAWLd4Jcw/YShPcoIfVlK5KtbVtOg=";
+    hash = "sha256-7aC5YNsfiAPDnJUlvXHBCxJttIFJ969Iqs7fwLf9UC4=";
   };
 
   build-system = [ setuptools ];
@@ -30,7 +31,6 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     aiohomematic
     aiohttp
-    openccu-loom-types
     pydantic
     python-slugify
   ];
@@ -38,8 +38,10 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "openccu_loom_client" ];
 
   nativeCheckInputs = [
+    gitMinimal
     pytest-asyncio
     pytestCheckHook
+    pyyaml
   ];
 
   __darwinAllowLocalNetworking = true;
