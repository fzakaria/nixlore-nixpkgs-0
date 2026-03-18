From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libretranslate: modernize
Date: Wed, 18 Mar 2026 18:10:14 +0000
Message-ID: <501086.patch.a16e7472d5b0@nixpkgs.nixlore.dev>
In-Reply-To: <501086@nixpkgs.nixlore.dev>
References: <501086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501086/commits/a16e7472d5b04a26f0358a8f28ddfc45d59817d7
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Avoid recursive attribute set.
- Use writeableTmpDirAsHomeHook
---
 .../python-modules/libretranslate/default.nix | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
index 296b45f6dc20..c9495a15f214 100644
--- a/pkgs/development/python-modules/libretranslate/default.nix
+++ b/pkgs/development/python-modules/libretranslate/default.nix
@@ -3,7 +3,7 @@
   pkgs,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+  writableTmpDirAsHomeHook,
   runCommand,
   hatchling,
   argostranslate,
@@ -32,7 +32,7 @@
   lndir,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "libretranslate";
   version = "1.9.0";
   pyproject = true;
@@ -40,8 +40,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "LibreTranslate";
     repo = "LibreTranslate";
-    tag = "v${version}";
     hash = "sha256-bBs7gG42H4MNca5RUiedKNQkLjKpBm2SbPMRyh2gh6c=";
+    tag = "v${finalAttrs.version}";
   };
 
   build-system = [
@@ -80,13 +80,8 @@ buildPythonPackage rec {
     ln -s $out/${python.sitePackages}/libretranslate/static $out/share/libretranslate/static
   '';
 
-  doCheck = false; # needs network access
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  # required for import check to work (argostranslate)
-  env.HOME = "/tmp";
-
+  # needed to import the argostranslate module
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
   pythonImportsCheck = [ "libretranslate" ];
 
   passthru = {
@@ -112,8 +107,8 @@ buildPythonPackage rec {
   meta = {
     description = "Free and Open Source Machine Translation API. Self-hosted, no limits, no ties to proprietary services";
     homepage = "https://libretranslate.com";
-    changelog = "https://github.com/LibreTranslate/LibreTranslate/releases/tag/${src.tag}";
+    changelog = "https://github.com/LibreTranslate/LibreTranslate/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ misuzu ];
   };
-}
+})
