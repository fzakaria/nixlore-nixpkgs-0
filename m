From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.nyt-games: 0.5.0 -> 1.0.0
Date: Wed, 07 Oct 2026 16:29:39 +0000
Message-ID: <571402.patch.35a05bab74c9@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/35a05bab74c95d64f0f53840cfbfda59fc67c934
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/joostlek/python-nyt-games/releases/tag/v1.0.0
---
 .../development/python-modules/nyt-games/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nyt-games/default.nix b/pkgs/development/python-modules/nyt-games/default.nix
index 12249abf7c4e..64b65ddeab88 100644
--- a/pkgs/development/python-modules/nyt-games/default.nix
+++ b/pkgs/development/python-modules/nyt-games/default.nix
@@ -1,12 +1,12 @@
 {
   aiohttp,
-  aioresponses,
+  aiointercept,
   buildPythonPackage,
   fetchFromGitHub,
   lib,
   mashumaro,
   orjson,
-  poetry-core,
+  hatchling,
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
@@ -17,17 +17,17 @@
 
 buildPythonPackage rec {
   pname = "nyt-games";
-  version = "0.5.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-nyt-games";
     tag = "v${version}";
-    hash = "sha256-bpamhrTBDFp1c/RvvbVjRFXEn5HoxY+3jGH7NkfsFxo=";
+    hash = "sha256-u0Sc3q+9X47aM4mjNDO5ALqaL1vUujq8L6HFhv2snA4=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   nativeBuildInputs = [
     pyprojectVersionPatchHook
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "nyt_games" ];
 
   nativeCheckInputs = [
-    aioresponses
+    aiointercept
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
