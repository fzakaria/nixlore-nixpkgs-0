From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnubg: modernize
Date: Tue, 25 Aug 2026 04:42:22 +0000
Message-ID: <556306.patch.e14a117114e4@nixpkgs.nixlore.dev>
In-Reply-To: <556306@nixpkgs.nixlore.dev>
References: <556306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556306/commits/e14a117114e4d05ae80df44626af22ced1acc443
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnubg/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gn/gnubg/package.nix b/pkgs/by-name/gn/gnubg/package.nix
index 27f594a625c0..f1bdff23d053 100644
--- a/pkgs/by-name/gn/gnubg/package.nix
+++ b/pkgs/by-name/gn/gnubg/package.nix
@@ -13,12 +13,12 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnubg";
   version = "1.08.003";
 
   src = fetchurl {
-    url = "mirror://gnu/gnubg/gnubg-release-${version}-sources.tar.gz";
+    url = "mirror://gnu/gnubg/gnubg-release-${finalAttrs.version}-sources.tar.gz";
     hash = "sha256-b32WmxPP/3hvupD/jMXl1WS5f08Kppr+Tzg48YxEWXk=";
   };
 
@@ -46,11 +46,11 @@ stdenv.mkDerivation rec {
   desktopItems = [
     (makeDesktopItem {
       desktopName = "GNU Backgammon";
-      name = pname;
+      name = "gnubg";
       genericName = "Backgammon";
-      comment = meta.description;
-      exec = pname;
-      icon = pname;
+      comment = "World class backgammon application";
+      exec = "gnubg";
+      icon = "gnubg";
       categories = [
         "Game"
         "GTK"
@@ -65,4 +65,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
   };
-}
+})
