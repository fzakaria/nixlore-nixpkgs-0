From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokefinder: move icon to spec-compliant location
Date: Mon, 16 Feb 2026 02:04:09 +0000
Message-ID: <490904.patch.bdef41b8a19c@nixpkgs.nixlore.dev>
In-Reply-To: <490904@nixpkgs.nixlore.dev>
References: <490904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490904/commits/bdef41b8a19cfc70bf1bdd78817102b98dc99132
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokefinder/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/pokefinder/package.nix b/pkgs/by-name/po/pokefinder/package.nix
index 5a2671ae2e73..3c30de2aab9e 100644
--- a/pkgs/by-name/po/pokefinder/package.nix
+++ b/pkgs/by-name/po/pokefinder/package.nix
@@ -7,7 +7,7 @@
   cmake,
   python3,
   qt6,
-  imagemagick,
+  iconConvTools,
   gitUpdater,
 }:
 
@@ -40,8 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     install -D Source/PokeFinder $out/bin/PokeFinder
-    mkdir -p $out/share/pixmaps
-    convert "$src/Source/Form/Images/pokefinder.ico[-1]" $out/share/pixmaps/pokefinder.png
+    icoFileToHiColorTheme $src/Source/Form/Images/pokefinder.ico pokefinder $out
   ''
   + ''
     runHook postInstall
@@ -54,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     copyDesktopItems
-    imagemagick
+    iconConvTools
   ];
 
   desktopItems = [
