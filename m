From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nexia: 2.11.1 -> 2.12.0
Date: Tue, 23 Jun 2026 19:23:04 +0000
Message-ID: <534712.patch.fb9e7833a51d@nixpkgs.nixlore.dev>
In-Reply-To: <534712@nixpkgs.nixlore.dev>
References: <534712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534712/commits/fb9e7833a51d4a14f98768afa09276f77768bae4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bdraco/nexia/releases/tag/2.12.0
---
 pkgs/development/python-modules/nexia/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nexia/default.nix b/pkgs/development/python-modules/nexia/default.nix
index c4a6703a865b..c842aac5d206 100644
--- a/pkgs/development/python-modules/nexia/default.nix
+++ b/pkgs/development/python-modules/nexia/default.nix
@@ -1,29 +1,30 @@
 {
   lib,
+  aiohttp,
+  aiointercept,
   aioresponses,
   buildPythonPackage,
-  orjson,
   fetchFromGitHub,
+  orjson,
+  poetry-core,
   propcache,
   pytest-asyncio,
   pytestCheckHook,
-  aiohttp,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "nexia";
-  version = "2.11.1";
+  version = "2.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "nexia";
     tag = version;
-    hash = "sha256-rGBfmFgSInp1+2FNFS0OZSyj53kMOK6MxWIra7VNYcM=";
+    hash = "sha256-d3mV7kzUoM6JvZ82FLNxapkRZDjFH7V/rf4qjIyf2is=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ poetry-core ];
 
   dependencies = [
     aiohttp
@@ -32,6 +33,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    aiointercept
     aioresponses
     pytest-asyncio
     pytestCheckHook
