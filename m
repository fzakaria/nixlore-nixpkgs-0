From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/52] andika: use finalAttrs, update URL/doc paths, fully qualify lib attrs in meta
Date: Sat, 21 Feb 2026 14:28:10 +0000
Message-ID: <492790.patch.6eef837e3970@nixpkgs.nixlore.dev>
In-Reply-To: <492790@nixpkgs.nixlore.dev>
References: <492790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492790/commits/6eef837e3970c7935c177dcd8d92888f4b4f68d2
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to finalAttrs form, reference finalAttrs.version in URL and doc install
path, and replace broad `with lib;` with explicit lib-qualified attributes.
---
 pkgs/by-name/an/andika/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/an/andika/package.nix b/pkgs/by-name/an/andika/package.nix
index 481426a3d502..b71bafa3408d 100644
--- a/pkgs/by-name/an/andika/package.nix
+++ b/pkgs/by-name/an/andika/package.nix
@@ -4,12 +4,12 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "andika";
   version = "7.000";
 
   src = fetchzip {
-    url = "https://software.sil.org/downloads/r/andika/Andika-${version}.zip";
+    url = "https://software.sil.org/downloads/r/andika/Andika-${finalAttrs.version}.zip";
     hash = "sha256-46kbzFxNEpSuqyUwpScnxxgZi1dJlwK+AUkdULcinok=";
   };
 
@@ -17,7 +17,7 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
 
     install -Dm644 *.ttf -t $out/share/fonts/truetype
-    install -Dm644 OFL.txt OFL-FAQ.txt README.txt FONTLOG.txt -t $out/share/doc/${pname}-${version}
+    install -Dm644 OFL.txt OFL-FAQ.txt README.txt FONTLOG.txt -t $out/share/doc/andika-${finalAttrs.version}
 
     runHook postInstall
   '';
@@ -34,4 +34,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.f--t ];
   };
-}
+})
