From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] duckmarines: switch to finalAttrs, inline let bindings
Date: Tue, 17 Nov 2026 21:15:03 +0000
Message-ID: <589639.patch.2a30a54d4dfb@nixpkgs.nixlore.dev>
In-Reply-To: <589639@nixpkgs.nixlore.dev>
References: <589639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589639/commits/2a30a54d4dfb258de4dffb394d406b8de45ffdd7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckmarines/package.nix | 23 +++++++++--------------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/du/duckmarines/package.nix b/pkgs/by-name/du/duckmarines/package.nix
index 6dc33196c296..c2cc6eeb37bc 100644
--- a/pkgs/by-name/du/duckmarines/package.nix
+++ b/pkgs/by-name/du/duckmarines/package.nix
@@ -10,23 +10,18 @@
   strip-nondeterminism,
   zip,
 }:
-let
-  lua = lua5_2_compat;
-in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "duckmarines";
   version = "1.0c";
 
-  icon = fetchurl {
-    url = "http://tangramgames.dk/img/thumb/duckmarines.png";
-    sha256 = "07ypbwqcgqc5f117yxy9icix76wlybp1cmykc8f3ivdps66hl0k5";
-  };
-
   desktopItem = makeDesktopItem {
     name = "duckmarines";
     exec = "duckmarines";
-    icon = icon;
+    icon = fetchurl {
+      url = "http://tangramgames.dk/img/thumb/duckmarines.png";
+      sha256 = "07ypbwqcgqc5f117yxy9icix76wlybp1cmykc8f3ivdps66hl0k5";
+    };
     comment = "Duck-themed action puzzle video game";
     desktopName = "Duck Marines";
     genericName = "duckmarines";
@@ -36,7 +31,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "SimonLarsen";
     repo = "duckmarines";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-0WzqYbK18IL8VY7NsVONwJCI5+me5SPulfkkLCifLvY=";
   };
 
@@ -51,7 +46,7 @@ stdenv.mkDerivation rec {
     zip
   ];
   buildInputs = [
-    lua
+    lua5_2_compat
     love
   ];
 
@@ -72,7 +67,7 @@ stdenv.mkDerivation rec {
 
     chmod +x $out/bin/duckmarines
     mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+    ln -s ${finalAttrs.desktopItem}/share/applications/* $out/share/applications/
   '';
 
   meta = {
@@ -97,4 +92,4 @@ stdenv.mkDerivation rec {
     downloadPage = "http://tangramgames.dk/games/duckmarines";
   };
 
-}
+})
