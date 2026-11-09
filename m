From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.volvocarapi: migrate to finalAttrs
Date: Mon, 09 Nov 2026 03:13:35 +0000
Message-ID: <585242.patch.f37a78248221@nixpkgs.nixlore.dev>
In-Reply-To: <585242@nixpkgs.nixlore.dev>
References: <585242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585242/commits/f37a78248221f064e938624ab599fd55700c276f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/volvocarsapi/default.nix   | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/volvocarsapi/default.nix b/pkgs/development/python-modules/volvocarsapi/default.nix
index df56876f2603..8b32e382effc 100644
--- a/pkgs/development/python-modules/volvocarsapi/default.nix
+++ b/pkgs/development/python-modules/volvocarsapi/default.nix
@@ -8,7 +8,7 @@
   hatchling,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "volvocarsapi";
   version = "0.5.0";
   pyproject = true;
@@ -16,17 +16,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "thomasddn";
     repo = "volvo-cars-api";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-KxDgtGe7SrrYdj+dT4/C/xH85mkih9PDzFxj6QqFleU=";
   };
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
 
-  build-system = [
-    hatchling
-  ];
+  build-system = [ hatchling ];
 
   dependencies = [
     aiohttp
@@ -36,15 +32,13 @@ buildPythonPackage rec {
   # Package has no tests
   doCheck = false;
 
-  pythonImportsCheck = [
-    "volvocarsapi"
-  ];
+  pythonImportsCheck = [ "volvocarsapi" ];
 
   meta = {
     description = "Python client for the Volvo Cars API";
     homepage = "https://github.com/thomasddn/volvo-cars-api";
-    changelog = "https://github.com/thomasddn/volvo-cars-api/releases/tag/v${version}";
+    changelog = "https://github.com/thomasddn/volvo-cars-api/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
-}
+})
