From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pear-desktop: configured FONTCONF_FILE to add cjk font
Date: Tue, 28 Apr 2026 16:15:47 +0000
Message-ID: <514459.patch.43dd0b82fbb3@nixpkgs.nixlore.dev>
In-Reply-To: <514459@nixpkgs.nixlore.dev>
References: <514459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514459/commits/43dd0b82fbb385daffe684f3cf6ef1e3dfefb651
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pear-desktop/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
index 6be7ed05d005..e0409c5a5e75 100644
--- a/pkgs/by-name/pe/pear-desktop/package.nix
+++ b/pkgs/by-name/pe/pear-desktop/package.nix
@@ -12,7 +12,20 @@
   pnpmConfigHook,
   makeDesktopItem,
   nix-update-script,
+  noto-fonts-cjk-sans, 
+  writeText,
 }:
+
+let
+  pearFontsConf = writeText "pear-desktop-fonts.conf" ''
+    <?xml version="1.0"?>
+    <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
+    <fontconfig>
+      <include ignore_missing="yes">/etc/fonts/fonts.conf</include>
+      <dir>${noto-fonts-cjk-sans}/share/fonts</dir>
+    </fontconfig>
+  '';
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pear-desktop";
   version = "3.11.0";
@@ -99,6 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper ${electron}/bin/electron $out/bin/pear-desktop \
       --add-flags $out/share/pear-desktop/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true --wayland-text-input-version=3}}" \
+      --set-default FONTCONFIG_FILE ${pearFontsConf} \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
       --set-default ELECTRON_IS_DEV 0 \
       --inherit-argv0
