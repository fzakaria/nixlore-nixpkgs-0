From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] esphome-device-builder: 1.6.1 -> 1.12.1
Date: Thu, 06 Aug 2026 00:55:24 +0000
Message-ID: <549709.patch.d2ae6a556bde@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709/commits/d2ae6a556bde1cc4e1465718c2c19bb880113380
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esphome/device-builder/releases/tag/1.6.2
https://github.com/esphome/device-builder/releases/tag/1.6.3
https://github.com/esphome/device-builder/releases/tag/1.6.4
https://github.com/esphome/device-builder/releases/tag/1.6.5
https://github.com/esphome/device-builder/releases/tag/1.6.6
https://github.com/esphome/device-builder/releases/tag/1.6.7
https://github.com/esphome/device-builder/releases/tag/1.6.8
https://github.com/esphome/device-builder/releases/tag/1.6.9
https://github.com/esphome/device-builder/releases/tag/1.6.10
https://github.com/esphome/device-builder/releases/tag/1.7.0
https://github.com/esphome/device-builder/releases/tag/1.8.0
https://github.com/esphome/device-builder/releases/tag/1.8.1
https://github.com/esphome/device-builder/releases/tag/1.8.2
https://github.com/esphome/device-builder/releases/tag/1.9.0
https://github.com/esphome/device-builder/releases/tag/1.9.1
https://github.com/esphome/device-builder/releases/tag/1.9.2
https://github.com/esphome/device-builder/releases/tag/1.9.3
https://github.com/esphome/device-builder/releases/tag/1.9.4
https://github.com/esphome/device-builder/releases/tag/1.9.5
https://github.com/esphome/device-builder/releases/tag/1.9.6
https://github.com/esphome/device-builder/releases/tag/1.10.0
https://github.com/esphome/device-builder/releases/tag/1.11.0
https://github.com/esphome/device-builder/releases/tag/1.11.1
https://github.com/esphome/device-builder/releases/tag/1.11.2
https://github.com/esphome/device-builder/releases/tag/1.11.3
https://github.com/esphome/device-builder/releases/tag/1.11.4
https://github.com/esphome/device-builder/releases/tag/1.11.5
https://github.com/esphome/device-builder/releases/tag/1.12.0
https://github.com/esphome/device-builder/releases/tag/1.12.1
---
 .../es/esphome-device-builder/frontend.nix    | 22 +++++++++++--------
 .../es/esphome-device-builder/package.nix     |  6 ++---
 2 files changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/es/esphome-device-builder/frontend.nix b/pkgs/by-name/es/esphome-device-builder/frontend.nix
index e4c68ecffd1f..0c7be1eb61ad 100644
--- a/pkgs/by-name/es/esphome-device-builder/frontend.nix
+++ b/pkgs/by-name/es/esphome-device-builder/frontend.nix
@@ -2,8 +2,9 @@
   buildPythonPackage,
   fetchFromGitHub,
   nodejs,
-  fetchNpmDeps,
-  npmHooks,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  pnpm,
   pyprojectVersionPatchHook,
   setuptools,
   meta,
@@ -11,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "esphome-device-builder-frontend";
-  version = "0.1.251";
+  version = "0.1.311";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,18 +21,21 @@ buildPythonPackage (finalAttrs: {
     owner = "esphome";
     repo = "device-builder-frontend";
     tag = finalAttrs.version;
-    hash = "sha256-lt7uDtoKcymm5wWygS44ff6TmSs1lPM1WdbygsEHcUc=";
+    hash = "sha256-mCzWCoxm3yIgBhuEF9N3+5dk5PxKNcPhw0b2zQH9Hc0=";
   };
 
-  npmDeps = fetchNpmDeps {
-    inherit (finalAttrs) src;
-    hash = "sha256-JDpUk/aEgPpx8X2AuPlm7rCpvfOX0vfLHpSDlBRN/5o=";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname src;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-91LytgWi+vHmsZjorw9QM1mcZAEvAOJXNz2rarAE4Vc=";
   };
 
   nativeBuildInputs = [
     nodejs
-    npmHooks.npmConfigHook
+    pnpmConfigHook
     pyprojectVersionPatchHook
+    pnpm
   ];
 
   build-system = [
@@ -39,7 +43,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   preBuild = ''
-    npm run build
+    pnpm run build
   '';
 
   pythonImportsCheck = [
diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
index 1a8dfbfae2d4..700cac1a5f00 100644
--- a/pkgs/by-name/es/esphome-device-builder/package.nix
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -32,14 +32,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "esphome-device-builder";
-  version = "1.6.1";
+  version = "1.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "device-builder";
     tag = finalAttrs.version;
-    hash = "sha256-vzHG5nsECN3qAwpDGcELf9adgGiebr99pcdDqet79s4=";
+    hash = "sha256-vPL2ynVoPIDu66NaWIgmOtOq8NlUl6xeeSezbva7Ztw=";
   };
 
   __structuredAttrs = true;
@@ -82,7 +82,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace esphome_device_builder/controllers/firmware/helpers.py \
+    substituteInPlace esphome_device_builder/helpers/sibling_cli.py \
       --replace-fail 'list(_find_sibling_cli("esphome"))' '["${lib.getExe pythonPackages.esphome}"]' \
       --replace-fail 'list(_find_sibling_cli("esptool"))' '["${lib.getExe esptool}"]'
 
