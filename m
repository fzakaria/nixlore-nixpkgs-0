From: =?utf-8?q?H=C4=93sperus?= <hesprs@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsidian: use the bundled Electron in Obsidian binary instead of from nixpkgs
Date: Tue, 12 May 2026 15:47:54 +0000
Message-ID: <519466.patch.f6a378a44df2@nixpkgs.nixlore.dev>
In-Reply-To: <519466@nixpkgs.nixlore.dev>
References: <519466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519466/commits/f6a378a44df2a67c000b5c36821c68cfb71de1a3
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obsidian's Nix derivation fetches the compiled Obsidian tarball from Obsidian GitHub release. The fetched tarball already has Electron bundled.

Original derivation enforces Obsidian to use electron_39 from Nixpkgs instead of the one comes with it. Obsidian team seems to have patched Electron itself in the updates between v1.11.4 and v1.12.7. Using electron_39 in Nixpkgs invalidates the patch and causes certain bugs. A known one is https://forum.obsidian.md/t/keyboard-triggered-context-menu-does-not-show-spell-suggestions/114141

This commit removes electron_39 and _7zz dependency, making Obsidian depend on the Electron that is complied with it.

This commit also attempts to improve Electron's secret store auto-detection. The original detection fails on non-KDE or non-Gnome environments. A wrapper script is added to detect the currently running secret service and set the secret store backend flag instead of relying on matching user's desktop environment. This issue has already been improved in Electron 42: electron/electron#49054. But since Obsidian uses Obsidian 39, this patch is still needed.
---
 pkgs/by-name/ob/obsidian/package.nix | 71 ++++++++++++++++++++++------
 1 file changed, 57 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index 5cc67d1997b6..c62fd2dc5cef 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -1,14 +1,13 @@
 {
   stdenv,
-  fetchurl,
   lib,
+  fetchurl,
   makeWrapper,
-  electron_39, # as in upstream bundle, see https://github.com/NixOS/nixpkgs/pull/510075
+  autoPatchelfHook,
   makeDesktopItem,
   imagemagick,
-  autoPatchelfHook,
   writeScript,
-  _7zz,
+  pkgs,
   commandLineArgs ? "",
 }:
 let
@@ -77,22 +76,67 @@ let
       makeWrapper
       imagemagick
     ];
+
+    buildInputs = with pkgs; [
+      stdenv.cc.cc.lib
+      alsa-lib
+      atk
+      at-spi2-atk
+      at-spi2-core
+      cups
+      dbus
+      gtk3
+      gsettings-desktop-schemas
+      libdrm
+      libglvnd
+      libsecret
+      libxkbcommon
+      mesa
+      nspr
+      nss
+      systemd
+      vulkan-loader
+      libx11
+      libxcomposite
+      libxdamage
+      libxfixes
+      libxrandr
+      libxcb
+    ];
+
     installPhase = ''
       runHook preInstall
-      mkdir -p $out/bin
-      makeWrapper ${electron_39}/bin/electron $out/bin/obsidian \
-        --add-flags $out/share/obsidian/app.asar \
+
+      mkdir -p $out/bin $out/share/obsidian
+      cp -a ./* $out/share/obsidian/
+
+      OBSIDIAN_BIN="$out/share/obsidian/obsidian"
+      chmod +x "$OBSIDIAN_BIN"
+
+      makeWrapper "$OBSIDIAN_BIN" $out/bin/obsidian \
+        --run 'if ${pkgs.procps}/bin/pgrep -f "gnome-keyring" >/dev/null 2>&1; then export _OBS_PASS="--password-store=gnome-libsecret"; elif ${pkgs.procps}/bin/pgrep -f "kwallet" >/dev/null 2>&1; then export _OBS_PASS="--password-store=kwallet6"; else export _OBS_PASS=""; fi' \
+        --add-flags "\$_OBS_PASS" \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-wayland-ime=true --wayland-text-input-version=3}}" \
-        --add-flags ${lib.escapeShellArg commandLineArgs}
-      install -m 755 -D obsidian-cli $out/bin/obsidian-cli
-      install -m 444 -D resources/app.asar $out/share/obsidian/app.asar
-      install -m 444 -D resources/obsidian.asar $out/share/obsidian/obsidian.asar
-      install -m 444 -D "${desktopItem}/share/applications/"* \
-        -t $out/share/applications/
+        --add-flags ${lib.escapeShellArg commandLineArgs} \
+        --set LD_LIBRARY_PATH "${
+          lib.makeLibraryPath [
+            pkgs.libglvnd
+            pkgs.mesa
+            pkgs.vulkan-loader
+            pkgs.libsecret
+          ]
+        }" \
+        --set GSETTINGS_SCHEMA_DIR "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}:${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}" \
+        --prefix XDG_DATA_DIRS : "${pkgs.gtk3}/share:${pkgs.gsettings-desktop-schemas}/share"
+
+      install -m 755 -D "$out/share/obsidian/obsidian-cli" $out/bin/obsidian-cli
+      install -m 444 -D "${desktopItem}/share/applications/"* -t $out/share/applications/
+
       for size in 16 24 32 48 64 128 256 512; do
         mkdir -p $out/share/icons/hicolor/"$size"x"$size"/apps
         magick -background none ${icon} -resize "$size"x"$size" $out/share/icons/hicolor/"$size"x"$size"/apps/obsidian.png
       done
+
       runHook postInstall
     '';
 
@@ -116,7 +160,6 @@ let
     sourceRoot = "${appname}.app";
     nativeBuildInputs = [
       makeWrapper
-      _7zz
     ];
     installPhase = ''
       runHook preInstall
