From: "arch-fan" <juanserracines@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pear-desktop: add configurable launch flags
Date: Sun, 15 Mar 2026 17:35:32 +0000
Message-ID: <500157.patch.7853fa902379@nixpkgs.nixlore.dev>
In-Reply-To: <500157@nixpkgs.nixlore.dev>
References: <500157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500157/commits/7853fa902379e0f97425aa54dc42aff050a1038e
X-GitHub-Login: arch-fan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pear-desktop/package.nix | 27 +++++++++++++++++-------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
index 6be7ed05d005..1baa63f38b50 100644
--- a/pkgs/by-name/pe/pear-desktop/package.nix
+++ b/pkgs/by-name/pe/pear-desktop/package.nix
@@ -12,6 +12,9 @@
   pnpmConfigHook,
   makeDesktopItem,
   nix-update-script,
+
+  # Extra Chromium/Electron flags for driver-specific GPU tuning.
+  commandLineArgs ? "",
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "pear-desktop";
@@ -95,14 +98,22 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postFixup = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    makeWrapper ${electron}/bin/electron $out/bin/pear-desktop \
-      --add-flags $out/share/pear-desktop/resources/app.asar \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
-      --set-default ELECTRON_IS_DEV 0 \
-      --inherit-argv0
-  '';
+  postFixup =
+    lib.optionalString (!stdenv.hostPlatform.isDarwin) (
+      ''
+        makeWrapper ${electron}/bin/electron $out/bin/pear-desktop \
+      ''
+      + lib.optionalString (commandLineArgs != "") ''
+          --add-flags ${lib.escapeShellArg commandLineArgs} \
+        ''
+      + ''
+          --add-flags $out/share/pear-desktop/resources/app.asar \
+          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+          --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+          --set-default ELECTRON_IS_DEV 0 \
+          --inherit-argv0
+      ''
+    );
 
   passthru.updateScript = nix-update-script { };
 
