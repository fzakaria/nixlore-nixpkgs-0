From: "bepz" <bepz@bepz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aigpy: use finalAttrs and dependencies
Date: Sat, 18 Jul 2026 10:45:05 +0000
Message-ID: <543190.patch.21e4b18a701f@nixpkgs.nixlore.dev>
In-Reply-To: <543190@nixpkgs.nixlore.dev>
References: <543190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543190/commits/21e4b18a701fc57306485f256ed8ebc3319766ea
X-GitHub-Login: bepz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aigpy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aigpy/default.nix b/pkgs/development/python-modules/aigpy/default.nix
index 1edd7c40b371..f64620255bc9 100644
--- a/pkgs/development/python-modules/aigpy/default.nix
+++ b/pkgs/development/python-modules/aigpy/default.nix
@@ -11,19 +11,19 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aigpy";
   version = "2022.7.8.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-1kQced6YdC/wvegqFVhZfej4+4aemGXvKysKjejP13w=";
   };
 
   build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     mutagen
     requests
     colorama
@@ -39,4 +39,4 @@ buildPythonPackage rec {
     maintainers = [ lib.maintainers.misterio77 ];
     platforms = lib.platforms.all;
   };
-}
+})
