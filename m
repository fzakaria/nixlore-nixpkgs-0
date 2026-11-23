From: "Zane Helton" <zane99@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] harmony: use transparent desktop icon
Date: Mon, 23 Nov 2026 17:01:26 +0000
Message-ID: <592192.patch.1c953952124c@nixpkgs.nixlore.dev>
In-Reply-To: <592192@nixpkgs.nixlore.dev>
References: <592192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592192/commits/1c953952124c75216846ab8f4b7e991336674b2c
X-GitHub-Login: ZaneH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/ha/harmony/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ha/harmony/package.nix b/pkgs/by-name/ha/harmony/package.nix
index 74adf2198d3e..c0defa898f0e 100644
--- a/pkgs/by-name/ha/harmony/package.nix
+++ b/pkgs/by-name/ha/harmony/package.nix
@@ -26,6 +26,7 @@
   libGL,
   libpulseaudio,
   libva,
+  libwebp,
   libx11,
   libxcb,
   libxcomposite,
@@ -46,6 +47,15 @@
 }:
 
 let
+  version = "1.9.7";
+
+  # The deb's hicolor PNGs have a white background and a smaller bear. Use the
+  # transparent 512px icon that the web manifest ships, converted to PNG below.
+  pwaIcon = fetchurl {
+    url = "https://raw.githubusercontent.com/y4my4my4m/harmony/v${version}/public/img/app_icon_square.webp";
+    hash = "sha256-lnUqjQ3zopearXndqbrpATpM2e2z9H3/RB0JSFGWz0E=";
+  };
+
   # dlopen'd by Chromium/CEF, not listed in any DT_NEEDED entry (getLib picks
   # the runtime output; libva's default output is "dev").
   dlopenLibs = [
@@ -60,7 +70,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "harmony";
-  version = "1.9.7";
+  inherit version;
 
   src = fetchurl {
     url = "https://github.com/y4my4my4m/harmony/releases/download/v${finalAttrs.version}/Harmony_Linux_V${finalAttrs.version}.deb";
@@ -72,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     dpkg
+    libwebp
     autoPatchelfHook
     makeWrapper
     wrapGAppsHook4
@@ -156,12 +167,8 @@ stdenv.mkDerivation (finalAttrs: {
       exit 1
     }
 
-    install -Dm644 usr/share/icons/hicolor/32x32/apps/harmony.png \
-      $out/share/icons/hicolor/32x32/apps/harmony.png
-    install -Dm644 usr/share/icons/hicolor/128x128/apps/harmony.png \
-      $out/share/icons/hicolor/128x128/apps/harmony.png
-    install -Dm644 usr/share/icons/hicolor/256x256@2/apps/harmony.png \
-      $out/share/icons/hicolor/256x256@2/apps/harmony.png
+    dwebp -quiet ${pwaIcon} -o harmony.png
+    install -Dm644 harmony.png $out/share/icons/hicolor/512x512/apps/harmony.png
 
     runHook postInstall
   '';
