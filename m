From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] ivpn-ui: update electron to 44
Date: Thu, 22 Oct 2026 22:07:33 +0000
Message-ID: <577550.patch.44bc4696e13e@nixpkgs.nixlore.dev>
In-Reply-To: <577550@nixpkgs.nixlore.dev>
References: <577550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577550/commits/44bc4696e13ed65c807d68a7662fb72f1b2a0a02
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b6a624e43cad2920b24a4069c6b5d3b98fa804e)
---
 pkgs/by-name/iv/ivpn-ui/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn-ui/package.nix b/pkgs/by-name/iv/ivpn-ui/package.nix
index 07c12b3d8ef5..ae9b2213245b 100644
--- a/pkgs/by-name/iv/ivpn-ui/package.nix
+++ b/pkgs/by-name/iv/ivpn-ui/package.nix
@@ -2,13 +2,16 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  electron_42,
+  electron_44,
   copyDesktopItems,
   makeDesktopItem,
   nix-update-script,
   makeWrapper,
   ivpn-service,
 }:
+let
+  electron = electron_44;
+in
 buildNpmPackage (finalAttrs: {
   pname = "ivpn-ui";
   version = "3.16.1";
@@ -40,13 +43,13 @@ buildNpmPackage (finalAttrs: {
 
   postBuild = ''
     electron_dist="$(mktemp -d)"
-    cp -r ${electron_42.dist}/. "$electron_dist"
+    cp -r ${electron.dist}/. "$electron_dist"
     chmod -R u+w "$electron_dist"
 
     npm exec electron-builder -- \
       --dir \
       -c.electronDist="$electron_dist" \
-      -c.electronVersion=${electron_42.version} \
+      -c.electronVersion=${electron.version} \
       --config electron-builder.config.js
   '';
 
@@ -58,7 +61,7 @@ buildNpmPackage (finalAttrs: {
 
     install -Dm644 $src/ui/References/Linux/ui/ivpnicon.svg $out/share/icons/hicolor/scalable/apps/ivpn-ui.svg
 
-    makeWrapper ${lib.getExe electron_42} $out/bin/ivpn-ui \
+    makeWrapper ${lib.getExe electron} $out/bin/ivpn-ui \
       --prefix PATH : ${lib.makeBinPath [ ivpn-service ]} \
       --add-flags $out/share/ivpn-ui/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
