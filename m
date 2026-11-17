From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mrrescue: switch to finalAttrs, inline let bindings, hardcode lua_5_2_compat
Date: Tue, 17 Nov 2026 21:25:13 +0000
Message-ID: <589642.patch.5bdee1e74d05@nixpkgs.nixlore.dev>
In-Reply-To: <589642@nixpkgs.nixlore.dev>
References: <589642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589642/commits/5bdee1e74d051539bdd729dedb99f5728f9297aa
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrrescue/package.nix | 26 ++++++++++----------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/mr/mrrescue/package.nix b/pkgs/by-name/mr/mrrescue/package.nix
index d6d83862ce86..e8c487c8b908 100644
--- a/pkgs/by-name/mr/mrrescue/package.nix
+++ b/pkgs/by-name/mr/mrrescue/package.nix
@@ -11,29 +11,23 @@
   zip,
 }:
 
-let
-  lua = lua5_2_compat;
-  icon = fetchurl {
-    url = "http://tangramgames.dk/img/thumb/mrrescue.png";
-    sha256 = "1y5ahf0m01i1ch03axhvp2kqc6lc1yvh59zgvgxw4w7y3jryw20k";
-  };
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mrrescue";
+  version = "1.02d-unstable-2018-08-18";
 
   desktopItem = makeDesktopItem {
     name = "mrrescue";
     exec = "mrrescue";
-    icon = icon;
+    icon = fetchurl {
+      url = "http://tangramgames.dk/img/thumb/mrrescue.png";
+      sha256 = "1y5ahf0m01i1ch03axhvp2kqc6lc1yvh59zgvgxw4w7y3jryw20k";
+    };
     comment = "Arcade-style fire fighting game";
     desktopName = "Mr. Rescue";
     genericName = "mrrescue";
     categories = [ "Game" ];
   };
 
-in
-
-stdenv.mkDerivation {
-  pname = "mrrescue";
-  version = "1.02d-unstable-2018-08-18";
-
   src = fetchFromGitHub {
     owner = "SimonLarsen";
     repo = "mrrescue";
@@ -42,7 +36,7 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
-    lua
+    lua5_2_compat
     love
     makeWrapper
     strip-nondeterminism
@@ -66,7 +60,7 @@ stdenv.mkDerivation {
 
     chmod +x $out/bin/mrrescue
     mkdir -p $out/share/applications
-    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+    ln -s ${finalAttrs.desktopItem}/share/applications/* $out/share/applications/
   '';
 
   meta = {
@@ -79,4 +73,4 @@ stdenv.mkDerivation {
     downloadPage = "http://tangramgames.dk/games/mrrescue";
   };
 
-}
+})
