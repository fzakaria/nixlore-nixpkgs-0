From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.meteo-lt-pkg: 0.2.4 -> 0.7.3
Date: Wed, 05 Aug 2026 17:37:35 +0000
Message-ID: <549606.patch.9feb7356753f@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/9feb7356753fc4723fb1456ede9e04a03b56486c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Brunas/meteo_lt-pkg/blob/v0.7.3/CHANGELOG.md
---
 .../python-modules/meteo-lt-pkg/default.nix            | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/meteo-lt-pkg/default.nix b/pkgs/development/python-modules/meteo-lt-pkg/default.nix
index 8b9cc97c733f..b84021421cf9 100644
--- a/pkgs/development/python-modules/meteo-lt-pkg/default.nix
+++ b/pkgs/development/python-modules/meteo-lt-pkg/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
-  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
   setuptools,
@@ -11,22 +10,18 @@
 
 buildPythonPackage rec {
   pname = "meteo-lt-pkg";
-  version = "0.2.4";
+  version = "0.7.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Brunas";
     repo = "meteo_lt-pkg";
     tag = "v${version}";
-    hash = "sha256-OjIBgIOSJ65ryIF4D/UUUa1Oq0sPkKnaQEJeviimqhE=";
+    hash = "sha256-BOLmU4Hj/vL8HUrRJ0mC2s/rPOXI5kqPQPsL7a8rip8=";
   };
 
   build-system = [ setuptools ];
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
-
   dependencies = [
     aiohttp
   ];
@@ -40,6 +35,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     # tests contact api.meteo.lt
+    "test_context_manager"
     "test_get_forecast"
     "test_get_nearest_place"
   ];
