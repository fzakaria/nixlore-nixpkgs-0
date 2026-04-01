From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.weatherflow4py: 1.4.1 -> 1.5.2
Date: Wed, 01 Apr 2026 20:02:29 +0000
Message-ID: <505792.patch.5111a972d9fe@nixpkgs.nixlore.dev>
In-Reply-To: <505792@nixpkgs.nixlore.dev>
References: <505792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505792/commits/5111a972d9fe31a9f5ab05aaf6bc3fe8667b25af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jeeftor/weatherflow4py/releases/tag/v1.5.2
---
 .../python-modules/weatherflow4py/default.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/weatherflow4py/default.nix b/pkgs/development/python-modules/weatherflow4py/default.nix
index 35e4e1883e86..0f10d74990d3 100644
--- a/pkgs/development/python-modules/weatherflow4py/default.nix
+++ b/pkgs/development/python-modules/weatherflow4py/default.nix
@@ -5,29 +5,26 @@
   buildPythonPackage,
   dataclasses-json,
   fetchFromGitHub,
+  hatchling,
   marshmallow,
-  poetry-core,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
   websockets,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "weatherflow4py";
-  version = "1.4.1";
+  version = "1.5.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.12";
-
   src = fetchFromGitHub {
     owner = "jeeftor";
     repo = "weatherflow4py";
-    tag = "v${version}";
-    hash = "sha256-nHpLdzO49HhX5+gtYrgche4whs7Onzp4HeRNFwLHcVI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cfQWdQhjW6KjBLQWO9BSAVZ2btRCMjx1CpUifoOwPsU=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
@@ -54,8 +51,8 @@ buildPythonPackage rec {
   meta = {
     description = "Module to interact with the WeatherFlow REST API";
     homepage = "https://github.com/jeeftor/weatherflow4py";
-    changelog = "https://github.com/jeeftor/weatherflow4py/releases/tag/${src.tag}";
+    changelog = "https://github.com/jeeftor/weatherflow4py/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
