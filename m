From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] python3Packages.aio-geojson-generic-client: 0.5 -> 2026.6.0
Date: Sat, 11 Jul 2026 07:05:48 +0000
Message-ID: <540649.patch.73ee1fa281e5@nixpkgs.nixlore.dev>
In-Reply-To: <540649@nixpkgs.nixlore.dev>
References: <540649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540649/commits/73ee1fa281e5d953c4be2a82eec57d4c6cdaa0d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/exxamalte/python-aio-geojson-generic-client/blob/v2026.6.0/CHANGELOG.md
---
 .../aio-geojson-generic-client/default.nix            | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aio-geojson-generic-client/default.nix b/pkgs/development/python-modules/aio-geojson-generic-client/default.nix
index bc3d30ab869d..90fb28845297 100644
--- a/pkgs/development/python-modules/aio-geojson-generic-client/default.nix
+++ b/pkgs/development/python-modules/aio-geojson-generic-client/default.nix
@@ -2,6 +2,7 @@
   lib,
   aio-geojson-client,
   aiohttp,
+  aiointercept,
   aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
@@ -14,25 +15,20 @@
 
 buildPythonPackage rec {
   pname = "aio-geojson-generic-client";
-  version = "0.5";
+  version = "2026.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exxamalte";
     repo = "python-aio-geojson-generic-client";
     tag = "v${version}";
-    hash = "sha256-/I/n/XXRvm7G16WqVmU+KkyP5DeadqhEpy2EAtDFlCk=";
+    hash = "sha256-ZRPagyzFAa7f6liT1hWVf6FtabxPKfOzMS/Id14Jpv0=";
   };
 
   __darwinAllowLocalNetworking = true;
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    # geojson>=2.4.0,<3, but we have 3.x
-    "geojson"
-  ];
-
   dependencies = [
     aiohttp
     aio-geojson-client
@@ -42,6 +38,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     aioresponses
+    aiointercept
     pytest-asyncio
     pytestCheckHook
   ];
