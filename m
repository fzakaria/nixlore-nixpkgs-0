From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/33] bakoma_ttf: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:04:56 +0000
Message-ID: <568021.patch.f26bcaafded4@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/f26bcaafded465e227726ca7d0926d5d3856415b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bakoma_ttf/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bakoma_ttf/package.nix b/pkgs/by-name/ba/bakoma_ttf/package.nix
index c5921e39ea1f..7bf993a4d54e 100644
--- a/pkgs/by-name/ba/bakoma_ttf/package.nix
+++ b/pkgs/by-name/ba/bakoma_ttf/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenvNoCC,
   fetchurl,
   installFonts,
@@ -19,11 +20,9 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "TrueType versions of the Computer Modern and AMS TeX Fonts";
     homepage = "https://www.ctan.org/tex-archive/fonts/cm/ps-type1/bakoma/ttf/";
-    license = {
+    license = lib.licenses.mkLicense {
       shortName = "bakoma-fonts";
       fullName = "BaKoMa Fonts Licence";
-      free = true;
-      redistributable = true;
     };
   };
 }
