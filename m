From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mixing-station: use stdenvNoCC
Date: Wed, 02 Dec 2026 13:07:05 +0000
Message-ID: <596596.patch.d57d2bfbd591@nixpkgs.nixlore.dev>
In-Reply-To: <596596@nixpkgs.nixlore.dev>
References: <596596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596596/commits/d57d2bfbd591df339c5ad8e5f8ec1f654eb37df9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixing-station/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
index 595986a16349..d1ede6962ec4 100644
--- a/pkgs/by-name/mi/mixing-station/package.nix
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchzip,
   makeWrapper,
   makeDesktopItem,
@@ -22,7 +22,7 @@
   yad,
   which,
 }:
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mixing-station";
   version = "3.2.1";
 
@@ -55,8 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  dontBuild = true;
-
   installPhase =
     let
       runtimeLibs = lib.makeLibraryPath [
