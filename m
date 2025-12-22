From: "Nicholas Romero" <ncrmro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhk-agent: fix permission denied error on NixOS
Date: Mon, 22 Dec 2025 04:39:04 +0000
Message-ID: <473167.patch.480cb1724b76@nixpkgs.nixlore.dev>
In-Reply-To: <473167@nixpkgs.nixlore.dev>
References: <473167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473167/commits/480cb1724b761633e1ff068c423b17b9c6dd594b
X-GitHub-Login: ncrmro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Files copied from the Nix store to ~/.config/uhk-agent/smart-macro-docs
preserve read-only permissions. When uhk-agent tries to update these
files on subsequent launches, it fails with EACCES permission denied.

This adds a pre-launch command to ensure the smart-macro-docs directory
is writable before launching the application.

Fixes: https://github.com/UltimateHackingKeyboard/agent/issues/2679
Fixes: https://github.com/UltimateHackingKeyboard/agent/issues/2652
---
 pkgs/by-name/uh/uhk-agent/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/uh/uhk-agent/package.nix b/pkgs/by-name/uh/uhk-agent/package.nix
index f638a6b3691e..7bcb65dff4fe 100644
--- a/pkgs/by-name/uh/uhk-agent/package.nix
+++ b/pkgs/by-name/uh/uhk-agent/package.nix
@@ -13,12 +13,12 @@
 
 let
   pname = "uhk-agent";
-  version = "8.0.0";
+  version = "8.0.1";
 
   src = fetchurl {
     url = "https://github.com/UltimateHackingKeyboard/agent/releases/download/v${version}/UHK.Agent-${version}-linux-x86_64.AppImage";
     name = "${pname}-${version}.AppImage";
-    sha256 = "sha256-1XgmGAjLoxJ9ZyeaDSk8UC9fVVwkY83i+DRBRIQz7/M=";
+    sha256 = "sha256-3oyVz+DG35YlUwsMhp80QRm67FBsLRj0tQXjZH9asI8=";
   };
 
   appimageContents = appimageTools.extract {
@@ -61,6 +61,7 @@ stdenvNoCC.mkDerivation {
     rm           "$out/opt/${pname}/app.asar"
 
     makeWrapper "${electron}/bin/electron" "$out/bin/${pname}" \
+      --run 'if [ -d "$HOME/.config/uhk-agent/smart-macro-docs" ]; then chmod -R u+w "$HOME/.config/uhk-agent/smart-macro-docs" 2>/dev/null || true; fi' \
       --add-flags "$out/opt/${pname}/app.asar.unpacked" \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --set-default ELECTRON_IS_DEV 0 \
@@ -69,12 +70,11 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Configuration application of the Ultimate Hacking Keyboard";
     homepage = "https://github.com/UltimateHackingKeyboard/agent";
-    license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [
-      ngiger
+    license = lib.licenses.unfreeRedistributable;
+    maintainers = with lib.maintainers; [
       nickcao
     ];
     platforms = [ "x86_64-linux" ];
