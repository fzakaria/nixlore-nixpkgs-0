From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Pakcages.pynfsclient: migrate to finalAttrs
Date: Sat, 11 Apr 2026 21:15:48 +0000
Message-ID: <509088.patch.0b225d39b3d7@nixpkgs.nixlore.dev>
In-Reply-To: <509088@nixpkgs.nixlore.dev>
References: <509088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509088/commits/0b225d39b3d785427c9d221c7fc20dffeb9abdd0
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynfsclient/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pynfsclient/default.nix b/pkgs/development/python-modules/pynfsclient/default.nix
index 6b5a2a455a2c..68e528c95d01 100644
--- a/pkgs/development/python-modules/pynfsclient/default.nix
+++ b/pkgs/development/python-modules/pynfsclient/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pynfsclient";
   version = "1.0.6";
   pyproject = true;
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Pennyw0rth";
     repo = "NfsClient";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-9PV/RpK/rOI9jpTDy0FmkXY2Cf54vve6j1kM5dcZgV8=";
   };
 
@@ -27,11 +27,11 @@ buildPythonPackage rec {
   meta = {
     description = "Pure python library to simulate NFS client";
     homepage = "https://github.com/Pennyw0rth/NfsClient";
-    changelog = "https://github.com/Pennyw0rth/NfsClient/releases/tag/v${version}";
+    changelog = "https://github.com/Pennyw0rth/NfsClient/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       fab
       letgamer
     ];
   };
-}
+})
