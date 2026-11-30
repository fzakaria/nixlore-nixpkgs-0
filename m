From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ijs: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 18:53:46 +0000
Message-ID: <595715.patch.bd89cff53034@nixpkgs.nixlore.dev>
In-Reply-To: <595715@nixpkgs.nixlore.dev>
References: <595715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595715/commits/bd89cff53034b03d1ee2dd36c71ca1d81b7560c1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ij/ijs/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ij/ijs/package.nix b/pkgs/by-name/ij/ijs/package.nix
index 9cdd6324c3d4..9916bc62297e 100644
--- a/pkgs/by-name/ij/ijs/package.nix
+++ b/pkgs/by-name/ij/ijs/package.nix
@@ -3,9 +3,10 @@
   stdenv,
   autoreconfHook,
   ghostscript,
+  testers,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ijs";
   inherit (ghostscript) version src;
 
@@ -17,6 +18,11 @@ stdenv.mkDerivation {
 
   configureFlags = [ "--enable-shared" ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     homepage = "https://www.openprinting.org/download/ijs/";
     description = "Raster printer driver architecture";
@@ -25,5 +31,6 @@ stdenv.mkDerivation {
 
     platforms = lib.platforms.all;
     maintainers = [ ];
+    pkgConfigModules = [ "ijs" ];
   };
-}
+})
