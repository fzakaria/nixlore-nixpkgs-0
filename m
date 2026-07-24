From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tutanota-desktop: add darwin support
Date: Fri, 24 Jul 2026 19:58:02 +0000
Message-ID: <545357.patch.72b22f4cef60@nixpkgs.nixlore.dev>
In-Reply-To: <545357@nixpkgs.nixlore.dev>
References: <545357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545357/commits/72b22f4cef60d251a22001b712d9122de46935c2
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the upstream macOS .dmg (a universal x86_64 + arm64 build) alongside
the existing Linux AppImage by splitting into a per-platform derivation. The
bundle is copied verbatim to keep its Developer ID signature intact.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 92 +++++++++++++++-----
 1 file changed, 70 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index e3266e3d1778..9f35047ad53c 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -1,38 +1,26 @@
 {
   lib,
+  stdenvNoCC,
   appimageTools,
   fetchurl,
   makeWrapper,
+  undmg,
   gitUpdater,
 }:
 
-appimageTools.wrapType2 rec {
+let
   pname = "tutanota-desktop";
   version = "355.260720.0";
 
-  src = fetchurl {
+  linuxSrc = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-linux.AppImage";
     hash = "sha256-sdKth9sy5yQ9cs4xQg4/zsgdvitxByKl8NCJgo3lL4o=";
   };
 
-  extraPkgs = pkgs: [ pkgs.libsecret ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  extraInstallCommands =
-    let
-      appimageContents = appimageTools.extract { inherit pname version src; };
-    in
-    ''
-      install -Dm 444 ${appimageContents}/tutanota-desktop.desktop -t $out/share/applications
-      cp -r ${appimageContents}/usr/share/icons/. $out/share/icons
-
-      substituteInPlace $out/share/applications/tutanota-desktop.desktop \
-        --replace 'Exec=AppRun' 'Exec=${pname}'
-
-      wrapProgram $out/bin/tutanota-desktop \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-    '';
+  darwinSrc = fetchurl {
+    url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-mac.dmg";
+    hash = "sha256-oVipeWX6kuy0JqlB92hjcVl3Szwve7Lz5gd/mC7ieVg=";
+  };
 
   passthru.updateScript = gitUpdater {
     url = "https://github.com/tutao/tutanota";
@@ -48,6 +36,66 @@ appimageTools.wrapType2 rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ s0ssh ];
     mainProgram = "tutanota-desktop";
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.darwin ++ [ "x86_64-linux" ];
+  };
+
+  linux = appimageTools.wrapType2 {
+    inherit
+      pname
+      version
+      passthru
+      meta
+      ;
+    src = linuxSrc;
+
+    extraPkgs = pkgs: [ pkgs.libsecret ];
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    extraInstallCommands =
+      let
+        appimageContents = appimageTools.extract {
+          inherit pname version;
+          src = linuxSrc;
+        };
+      in
+      ''
+        install -Dm 444 ${appimageContents}/tutanota-desktop.desktop -t $out/share/applications
+        cp -r ${appimageContents}/usr/share/icons/. $out/share/icons
+
+        substituteInPlace $out/share/applications/tutanota-desktop.desktop \
+          --replace 'Exec=AppRun' 'Exec=${pname}'
+
+        wrapProgram $out/bin/tutanota-desktop \
+          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+      '';
+  };
+
+  darwin = stdenvNoCC.mkDerivation {
+    inherit
+      pname
+      version
+      passthru
+      meta
+      ;
+    src = darwinSrc;
+
+    sourceRoot = ".";
+
+    nativeBuildInputs = [
+      undmg
+      makeWrapper
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/Applications"
+      cp -R "Tuta Mail.app" "$out/Applications/"
+      makeWrapper "$out/Applications/Tuta Mail.app/Contents/MacOS/Tuta Mail" "$out/bin/tutanota-desktop"
+
+      runHook postInstall
+    '';
   };
-}
+in
+if stdenvNoCC.hostPlatform.isDarwin then darwin else linux
