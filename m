From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rocketchat-desktop: Migrate to wrapElectronHook
Date: Fri, 06 Feb 2026 18:01:41 +0000
Message-ID: <487711.patch.e339f291f110@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711/commits/e339f291f110c77fe0d0efadc1fe4da186eeb05a
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rocketchat-desktop/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/ro/rocketchat-desktop/package.nix b/pkgs/by-name/ro/rocketchat-desktop/package.nix
index 6d7b61b7d0b3..653b11828c33 100644
--- a/pkgs/by-name/ro/rocketchat-desktop/package.nix
+++ b/pkgs/by-name/ro/rocketchat-desktop/package.nix
@@ -61,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     vips
+    electron.wrapElectronHook
   ];
 
   postPatch = ''
@@ -133,11 +134,6 @@ stdenv.mkDerivation (finalAttrs: {
       install -Dm644 $icon $out/share/icons/hicolor/$(basename ''${icon%.png})/apps/rocketchat-desktop.png
     done
 
-    makeWrapper '${lib.getExe electron}' $out/bin/rocketchat-desktop \
-      --set-default ELECTRON_IS_DEV 0 \
-      --add-flags $out/share/rocketchat-desktop/app.asar \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-
     runHook postInstall
   '';
 
