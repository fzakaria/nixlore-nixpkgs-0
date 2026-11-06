From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.aiotractive: 1.2.0 -> 2.0.0
Date: Fri, 06 Nov 2026 01:24:46 +0000
Message-ID: <583840.patch.d05ca56b3ca2@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/d05ca56b3ca2201dac038783823fce586ec35b1e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zhulik/aiotractive/releases/tag/v2.0.0
---
 pkgs/development/python-modules/aiotractive/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiotractive/default.nix b/pkgs/development/python-modules/aiotractive/default.nix
index ef9cc06a1cef..80c3c7e08d74 100644
--- a/pkgs/development/python-modules/aiotractive/default.nix
+++ b/pkgs/development/python-modules/aiotractive/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiotractive";
-  version = "1.2.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zhulik";
     repo = "aiotractive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OoJwKzJK9pAW+hgZMVJayeJ36T7clojIifijvmUExqs=";
+    hash = "sha256-mYf8WoY2GNaVuLnDMYhbLK4h1CUvZsKKegiM0hXfWtQ=";
   };
 
   build-system = [ setuptools ];
@@ -27,7 +27,10 @@ buildPythonPackage (finalAttrs: {
     pyprojectVersionPatchHook
   ];
 
-  pythonRelaxDeps = [ "orjson" ];
+  pythonRelaxDeps = [
+    "aiohttp"
+    "orjson"
+  ];
 
   dependencies = [
     aiohttp
