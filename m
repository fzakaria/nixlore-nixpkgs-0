From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/91] python3Packages.pywmspro: 0.3.4 -> 0.3.5
Date: Wed, 03 Jun 2026 02:53:35 +0000
Message-ID: <527384.patch.3119aa934015@nixpkgs.nixlore.dev>
In-Reply-To: <527384@nixpkgs.nixlore.dev>
References: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384/commits/3119aa9340159b0f4a1127071041493ac1878f83
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mback2k/pywmspro/releases/tag/0.3.5
---
 pkgs/development/python-modules/pywmspro/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pywmspro/default.nix b/pkgs/development/python-modules/pywmspro/default.nix
index 91e3537a43e3..39209509a011 100644
--- a/pkgs/development/python-modules/pywmspro/default.nix
+++ b/pkgs/development/python-modules/pywmspro/default.nix
@@ -7,16 +7,16 @@
   aiohttp,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pywmspro";
-  version = "0.3.4";
+  version = "0.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mback2k";
     repo = "pywmspro";
-    tag = version;
-    hash = "sha256-vEuJPJrGJffnk7FogcOXEiYNnciAFkzgAeJkjWZWt4M=";
+    tag = finalAttrs.version;
+    hash = "sha256-01jXkSZfmBIzrz0B/4/KLcAU4jUQGDfle4sE4saraJo=";
   };
 
   build-system = [
@@ -32,9 +32,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "wmspro" ];
 
   meta = {
+    changelog = "https://github.com/mback2k/pywmspro/releases/tag/${finalAttrs.src.tag}";
     description = "Python library for WMS WebControl pro API";
     homepage = "https://github.com/mback2k/pywmspro";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
-}
+})
