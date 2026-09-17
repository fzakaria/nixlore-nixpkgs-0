From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome-device-builder: 1.12.1 -> 1.14.9; esphome-device-builder-frontend: 0.1.311 -> 0.1.329
Date: Thu, 17 Sep 2026 04:11:21 +0000
Message-ID: <564098.patch.8aaa40d7157d@nixpkgs.nixlore.dev>
In-Reply-To: <564098@nixpkgs.nixlore.dev>
References: <564098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564098/commits/8aaa40d7157df956b5f74ad72f3a71f5fff26e37
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

esphome-device-builder
* diff: https://github.com/esphome/device-builder/compare/1.12.1...1.14.9
* changelog: https://github.com/esphome/device-builder/releases/tag/1.14.9

esphome-device-builder-frontend
* diff: https://github.com/esphome/device-builder-frontend/compare/0.1.311...0.1.329
* changelog: https://github.com/esphome/device-builder-frontend/releases/tag/0.1.329
---
 pkgs/by-name/es/esphome-device-builder/frontend.nix | 6 +++---
 pkgs/by-name/es/esphome-device-builder/package.nix  | 8 ++++++--
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/es/esphome-device-builder/frontend.nix b/pkgs/by-name/es/esphome-device-builder/frontend.nix
index 949bbc81bce2..4cb5b98d240d 100644
--- a/pkgs/by-name/es/esphome-device-builder/frontend.nix
+++ b/pkgs/by-name/es/esphome-device-builder/frontend.nix
@@ -14,7 +14,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "esphome-device-builder-frontend";
-  version = "0.1.311";
+  version = "0.1.329";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -23,14 +23,14 @@ buildPythonPackage (finalAttrs: {
     owner = "esphome";
     repo = "device-builder-frontend";
     tag = finalAttrs.version;
-    hash = "sha256-mCzWCoxm3yIgBhuEF9N3+5dk5PxKNcPhw0b2zQH9Hc0=";
+    hash = "sha256-Zai2wwrexO9H+LCfEuckfRffuqyKOkG7p/42NeVGcsc=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-91LytgWi+vHmsZjorw9QM1mcZAEvAOJXNz2rarAE4Vc=";
+    hash = "sha256-w18G+v511uGXJyhQxnVvBVKfRIfnxJmOP2BCd4mcveo=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
index 700cac1a5f00..2921b4a2ab5d 100644
--- a/pkgs/by-name/es/esphome-device-builder/package.nix
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -4,6 +4,7 @@
   python3Packages,
   fetchFromGitHub,
   gitMinimal,
+  coreutils,
   versionCheckHook,
   esptool,
   esphome,
@@ -32,14 +33,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "esphome-device-builder";
-  version = "1.12.1";
+  version = "1.14.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "esphome";
     repo = "device-builder";
     tag = finalAttrs.version;
-    hash = "sha256-vPL2ynVoPIDu66NaWIgmOtOq8NlUl6xeeSezbva7Ztw=";
+    hash = "sha256-G2zY0ilXCAFiSkQvaSN7rdlSBH8WkjKXkkDQqvTfvI0=";
   };
 
   __structuredAttrs = true;
@@ -93,6 +94,9 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       --replace-fail 'shutil.which("git")' '"${lib.getExe gitMinimal}"'
     substituteInPlace tests/test_editor_controller.py \
       --replace-fail 'controller._esphome_cmd = ["esphome"]' 'controller._esphome_cmd = ["${lib.getExe pythonPackages.esphome}"]'
+
+    substituteInPlace tests/helpers/test_orphan_reaper.py \
+      --replace-fail '/bin/sleep' '${lib.getExe' coreutils "sleep"}'
   '';
 
   # Needed for tests
