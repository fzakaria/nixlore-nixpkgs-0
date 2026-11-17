From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.trmnl: 0.1.1 -> 0.2.0
Date: Tue, 17 Nov 2026 16:40:26 +0000
Message-ID: <589577.patch.d02fed37e020@nixpkgs.nixlore.dev>
In-Reply-To: <589577@nixpkgs.nixlore.dev>
References: <589577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589577/commits/d02fed37e020586828190da6130676902a627df8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/joostlek/python-trmnl/releases/tag/v0.2.0
---
 pkgs/development/python-modules/trmnl/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/trmnl/default.nix b/pkgs/development/python-modules/trmnl/default.nix
index 4b9f1c266999..e24fced9f2f7 100644
--- a/pkgs/development/python-modules/trmnl/default.nix
+++ b/pkgs/development/python-modules/trmnl/default.nix
@@ -2,13 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
   pyprojectVersionPatchHook,
   aiohttp,
+  aiointercept,
   mashumaro,
   orjson,
   yarl,
-  aioresponses,
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
@@ -17,21 +17,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trmnl";
-  version = "0.1.1";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-trmnl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Gpyhp+d27/IxDOTFxcN9ltYbOJOg9scf17qVb/ArBw0=";
+    hash = "sha256-jWGEloiWnDIr5SJ7cAoux+fOdptTVXuH4/WeypBaYcg=";
   };
 
   nativeBuildInputs = [
     pyprojectVersionPatchHook
   ];
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    aioresponses
+    aiointercept
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
