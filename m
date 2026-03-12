From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vital: move icon to spec-compliant location
Date: Thu, 12 Mar 2026 19:55:22 +0000
Message-ID: <499361.patch.925e2743c972@nixpkgs.nixlore.dev>
In-Reply-To: <499361@nixpkgs.nixlore.dev>
References: <499361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499361/commits/925e2743c97295164b0aa80a635fa3ba970488d9
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vital/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vital/package.nix b/pkgs/by-name/vi/vital/package.nix
index 1d131fb5104b..ed5b25e06021 100644
--- a/pkgs/by-name/vi/vital/package.nix
+++ b/pkgs/by-name/vi/vital/package.nix
@@ -16,6 +16,7 @@
   zenity,
   makeDesktopItem,
   copyDesktopItems,
+  imagemagick,
 }:
 let
   icon = fetchurl {
@@ -52,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook
     makeBinaryWrapper
     copyDesktopItems
+    imagemagick
   ];
 
   buildInputs = [
@@ -70,7 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm444 ${icon} $out/share/pixmaps/Vital.png
+    mkdir -p $out/share/icons/hicolor/128x128/apps
+    magick ${icon} -resize 128x128 $out/share/icons/hicolor/128x128/apps/Vital.png
 
     # copy each output to its destination (individually)
     mkdir -p $out/{bin,lib/{clap,vst,vst3}}
