From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trezor-suite: use finalAttrs
Date: Fri, 20 Nov 2026 21:09:24 +0000
Message-ID: <590997.patch.5b1dffaebbac@nixpkgs.nixlore.dev>
In-Reply-To: <590997@nixpkgs.nixlore.dev>
References: <590997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590997/commits/5b1dffaebbac603c7633c2b3ee9bba84d73b2b69
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trezor-suite/package.nix | 51 ++++++++++--------------
 1 file changed, 21 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/tr/trezor-suite/package.nix b/pkgs/by-name/tr/trezor-suite/package.nix
index 1e7c2fde3dbe..0355307cf182 100644
--- a/pkgs/by-name/tr/trezor-suite/package.nix
+++ b/pkgs/by-name/tr/trezor-suite/package.nix
@@ -8,19 +8,12 @@
   trezord,
 }:
 
-let
+appimageTools.wrapType2 (finalAttrs: {
   pname = "trezor-suite";
   version = "26.10.3";
 
-  suffix =
-    {
-      aarch64-linux = "linux-arm64";
-      x86_64-linux = "linux-x86_64";
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
   src = fetchurl {
-    url = "https://github.com/trezor/trezor-suite/releases/download/v${version}/Trezor-Suite-${version}-${suffix}.AppImage";
+    url = "https://github.com/trezor/trezor-suite/releases/download/v${finalAttrs.version}/Trezor-Suite-${finalAttrs.version}-${finalAttrs.suffix}.AppImage";
     hash =
       {
         # curl -Lfs https://github.com/trezor/trezor-suite/releases/download/v${version}/latest-linux{-arm64,}.yml | grep ^sha512 | sed 's/: /-/'
@@ -30,36 +23,34 @@ let
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
 
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-
-in
-
-appimageTools.wrapType2 rec {
-  inherit pname version src;
+  suffix =
+    {
+      aarch64-linux = "linux-arm64";
+      x86_64-linux = "linux-x86_64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    mkdir -p $out/bin $out/share/${pname} $out/share/${pname}/resources
+    mkdir -p $out/bin $out/share/trezor-suite $out/share/trezor-suite/resources
 
-    cp -a ${appimageContents}/locales/ $out/share/${pname}
-    cp -a ${appimageContents}/resources/app*.* $out/share/${pname}/resources
-    cp -a ${appimageContents}/resources/images/ $out/share/${pname}/resources
+    cp -a ${finalAttrs.contents}/locales/ $out/share/trezor-suite
+    cp -a ${finalAttrs.contents}/resources/app*.* $out/share/trezor-suite/resources
+    cp -a ${finalAttrs.contents}/resources/images/ $out/share/trezor-suite/resources
 
     wrapProgram $out/bin/trezor-suite \
         --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
-    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
-    install -m 444 -D ${appimageContents}/resources/images/desktop/512x512.png $out/share/icons/hicolor/512x512/apps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
+    install -m 444 -D ${finalAttrs.contents}/trezor-suite.desktop $out/share/applications/trezor-suite.desktop
+    install -m 444 -D ${finalAttrs.contents}/resources/images/desktop/512x512.png $out/share/icons/hicolor/512x512/apps/trezor-suite.png
+    substituteInPlace $out/share/applications/trezor-suite.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=trezor-suite'
 
     # symlink system binaries instead bundled ones
-    mkdir -p $out/share/${pname}/resources/bin/{bridge,tor}
-    ln -sf ${trezord}/bin/trezord-go $out/share/${pname}/resources/bin/bridge/trezord
-    ln -sf ${tor}/bin/tor $out/share/${pname}/resources/bin/tor/tor
+    mkdir -p $out/share/trezor-suite/resources/bin/{bridge,tor}
+    ln -sf ${trezord}/bin/trezord-go $out/share/trezor-suite/resources/bin/bridge/trezord
+    ln -sf ${tor}/bin/tor $out/share/trezor-suite/resources/bin/tor/tor
   '';
 
   passthru.updateScript = ./update.sh;
@@ -67,7 +58,7 @@ appimageTools.wrapType2 rec {
   meta = {
     description = "Trezor Suite - Desktop App for managing crypto";
     homepage = "https://suite.trezor.io";
-    changelog = "https://github.com/trezor/trezor-suite/releases/tag/v${version}";
+    changelog = "https://github.com/trezor/trezor-suite/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [ prusnak ];
     platforms = [
@@ -76,4 +67,4 @@ appimageTools.wrapType2 rec {
     ];
     mainProgram = "trezor-suite";
   };
-}
+})
