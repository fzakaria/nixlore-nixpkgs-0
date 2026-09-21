From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/44] folo: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:18 +0000
Message-ID: <565437.patch.33c371a1b46a@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/33c371a1b46af34d1dbf6350709daa60fb2f0df5
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folo/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
index b5c36b0cd7a8..abf78960fcaf 100644
--- a/pkgs/by-name/fo/folo/package.nix
+++ b/pkgs/by-name/fo/folo/package.nix
@@ -5,6 +5,7 @@
   imagemagick,
   lib,
   makeDesktopItem,
+  copyDesktopItems,
   makeWrapper,
   nodejs,
   pnpm_11,
@@ -30,6 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm_11
     makeWrapper
     imagemagick
+    copyDesktopItems
   ];
 
   pnpmDeps = fetchPnpmDeps {
@@ -84,15 +86,17 @@ stdenv.mkDerivation (finalAttrs: {
     echo 'verifyDepsBeforeRun: false' >> pnpm-workspace.yaml
   '';
 
-  desktopItem = makeDesktopItem {
-    name = "folo";
-    desktopName = "Folo";
-    comment = "Next generation information browser";
-    icon = "follow";
-    exec = "follow";
-    categories = [ "Utility" ];
-    mimeTypes = [ "x-scheme-handler/follow" ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "folo";
+      desktopName = "Folo";
+      comment = "Next generation information browser";
+      icon = "follow";
+      exec = "follow";
+      categories = [ "Utility" ];
+      mimeTypes = [ "x-scheme-handler/follow" ];
+    })
+  ];
 
   icon = finalAttrs.src + "/apps/desktop/resources/icon.png";
 
@@ -126,9 +130,6 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags $out/share/follow/apps/desktop \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
-    install -m 444 -D "${finalAttrs.desktopItem}/share/applications/"* \
-        -t $out/share/applications/
-
     for size in 16 24 32 48 64 128 256 512; do
       mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
       convert -background none -resize "$size"x"$size" ${finalAttrs.icon} $out/share/icons/hicolor/"$size"x"$size"/apps/follow.png
