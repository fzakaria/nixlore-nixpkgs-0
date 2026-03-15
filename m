From: "arch-fan" <juanserracines@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pear-desktop: make comment specific
Date: Sun, 15 Mar 2026 17:35:33 +0000
Message-ID: <500157.patch.d64e5afc0dd4@nixpkgs.nixlore.dev>
In-Reply-To: <500157@nixpkgs.nixlore.dev>
References: <500157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500157/commits/d64e5afc0dd4c305696029c4faf1943801eb9138
X-GitHub-Login: arch-fan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pear-desktop/package.nix | 33 ++++++++++++------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
index 1baa63f38b50..b88d5bc46d6a 100644
--- a/pkgs/by-name/pe/pear-desktop/package.nix
+++ b/pkgs/by-name/pe/pear-desktop/package.nix
@@ -13,7 +13,7 @@
   makeDesktopItem,
   nix-update-script,
 
-  # Extra Chromium/Electron flags for driver-specific GPU tuning.
+  # Extra Chromium/Electron flags for eg driver-specific GPU tuning
   commandLineArgs ? "",
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -98,22 +98,21 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postFixup =
-    lib.optionalString (!stdenv.hostPlatform.isDarwin) (
-      ''
-        makeWrapper ${electron}/bin/electron $out/bin/pear-desktop \
-      ''
-      + lib.optionalString (commandLineArgs != "") ''
-          --add-flags ${lib.escapeShellArg commandLineArgs} \
-        ''
-      + ''
-          --add-flags $out/share/pear-desktop/resources/app.asar \
-          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-          --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
-          --set-default ELECTRON_IS_DEV 0 \
-          --inherit-argv0
-      ''
-    );
+  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) (
+    ''
+      makeWrapper ${electron}/bin/electron $out/bin/pear-desktop \
+    ''
+    + lib.optionalString (commandLineArgs != "") ''
+      --add-flags ${lib.escapeShellArg commandLineArgs} \
+    ''
+    + ''
+      --add-flags $out/share/pear-desktop/resources/app.asar \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+    ''
+  );
 
   passthru.updateScript = nix-update-script { };
 
