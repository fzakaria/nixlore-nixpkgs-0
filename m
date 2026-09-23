From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtas: drop redundant desktopItems
Date: Wed, 23 Sep 2026 12:14:24 +0000
Message-ID: <566166.patch.cfbf2181a7fe@nixpkgs.nixlore.dev>
In-Reply-To: <566166@nixpkgs.nixlore.dev>
References: <566166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566166/commits/cfbf2181a7feebe404b9e9242133998ee466f918
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtas/package.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
index 73b0593ae33b..90e7c80c16a6 100644
--- a/pkgs/by-name/li/libtas/package.nix
+++ b/pkgs/by-name/li/libtas/package.nix
@@ -14,7 +14,6 @@
   libxi,
   file,
   binutils,
-  makeDesktopItem,
 
   # Forces libTAS to run in X11.
   # Enabled by default because libTAS does not support Wayland.
@@ -87,17 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
       --set-default LIBTAS_SO_PATH $out/lib/libtas.so
   '';
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "libTAS";
-      desktopName = "libTAS";
-      exec = "libTAS %U";
-      icon = "libTAS";
-      startupWMClass = "libTAS";
-      keywords = [ "libTAS" ];
-    })
-  ];
-
   meta = {
     homepage = "https://clementgallet.github.io/libTAS/";
     changelog = "https://github.com/clementgallet/libTAS/blob/${finalAttrs.src.rev}/CHANGELOG.md";
