From: "Thomas" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 18.21.2 -> 19.0.1, use finalAttrs
Date: Tue, 15 Sep 2026 09:39:37 +0000
Message-ID: <563527.patch.bd1e42c527bb@nixpkgs.nixlore.dev>
In-Reply-To: <563527@nixpkgs.nixlore.dev>
References: <563527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563527/commits/bd1e42c527bbc93aa947d906d4880667f69cdb0d
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/super-productivity/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index bfd17e9ada87..1865e14e4d8d 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -18,17 +18,17 @@ let
   electron = electron_43;
   nodejs = nodejs_22;
 in
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "super-productivity";
-  version = "18.21.2";
+  version = "19.0.1";
 
   inherit nodejs;
 
   src = fetchFromGitHub {
     owner = "super-productivity";
     repo = "super-productivity";
-    tag = "v${version}";
-    hash = "sha256-q95UwzY1G2FxxHrg6eWxGD/C4iy/nbSMzRUMCfunL3s=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-42Q+nv2zgS5dCS4hlDNqvU//hEgmFOgDLv2covy2P74=";
   };
 
   # Use custom fetcher for deps because super-productivity uses multiple
@@ -38,7 +38,7 @@ buildNpmPackage rec {
   npmDeps = stdenv.mkDerivation (
     lib.fetchers.normalizeHash { } {
       pname = "super-productivity-deps";
-      inherit version src;
+      inherit (finalAttrs) version src;
 
       nativeBuildInputs = [
         prefetch-npm-deps
@@ -74,7 +74,7 @@ buildNpmPackage rec {
       dontInstall = true;
 
       outputHashMode = "recursive";
-      hash = "sha256-mKsIhYGYqI5iStaT/G+UssnbJjdwol2xXpno+oZ1Sek=";
+      hash = "sha256-ApSPWa9t/xWM7oqbgmUI9mHrS+TyCoBP2sxCJLGFe7s=";
     }
   );
 
@@ -83,7 +83,7 @@ buildNpmPackage rec {
 
   cargoRoot = "electron/wayland-idle-helper";
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit
+    inherit (finalAttrs)
       pname
       version
       src
@@ -211,4 +211,4 @@ buildNpmPackage rec {
     ];
     mainProgram = "superproductivity";
   };
-}
+})
