From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] betaflight-configurator: refactor
Date: Sat, 07 Mar 2026 09:43:13 +0000
Message-ID: <497504.patch.61fbf6cb127f@nixpkgs.nixlore.dev>
In-Reply-To: <497504@nixpkgs.nixlore.dev>
References: <497504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497504/commits/61fbf6cb127f9f7916ea0b48ecd0306db67738a1
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/betaflight-configurator/package.nix    | 65 ++++++++++---------
 1 file changed, 35 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/be/betaflight-configurator/package.nix b/pkgs/by-name/be/betaflight-configurator/package.nix
index 1ef369d7f25f..1371f2cdd6f9 100644
--- a/pkgs/by-name/be/betaflight-configurator/package.nix
+++ b/pkgs/by-name/be/betaflight-configurator/package.nix
@@ -1,59 +1,64 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  unzip,
+  fetchzip,
   makeDesktopItem,
-  nwjs,
   wrapGAppsHook3,
+  copyDesktopItems,
+  nwjs,
   gsettings-desktop-schemas,
   gtk3,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "betaflight-configurator";
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = pname;
-    icon = pname;
-    comment = "Betaflight configuration tool";
-    desktopName = "Betaflight Configurator";
-    genericName = "Flight controller configuration tool";
-  };
-in
-stdenv.mkDerivation rec {
-  inherit pname;
   version = "10.10.0";
-  src = fetchurl {
-    url = "https://github.com/betaflight/${pname}/releases/download/${version}/${pname}_${version}_linux64-portable.zip";
-    sha256 = "sha256-UB5Vr5wyCUZbOaQNckJQ1tAXwh8VSLNI1IgTiJzxV08=";
+  src = fetchzip {
+    url = "https://github.com/betaflight/betaflight-configurator/releases/download/${finalAttrs.version}/betaflight-configurator_${finalAttrs.version}_linux64-portable.zip";
+    hash = "sha256-UB5Vr5wyCUZbOaQNckJQ1tAXwh8VSLNI1IgTiJzxV08=";
+
+    # remove large unneeded files
+    postUnpack = ''
+      find -name "lib*.so" -delete
+    '';
   };
 
-  # remove large unneeded files
-  postUnpack = ''
-    find -name "lib*.so" -delete
-  '';
+  desktopItems = [
+    (makeDesktopItem {
+      name = finalAttrs.pname;
+      exec = finalAttrs.meta.mainProgram;
+      icon = finalAttrs.pname;
+      comment = "Betaflight configuration tool";
+      desktopName = "Betaflight Configurator";
+      genericName = "Flight controller configuration tool";
+    })
+  ];
 
   nativeBuildInputs = [
     wrapGAppsHook3
-    unzip
+    copyDesktopItems
   ];
 
   buildInputs = [
     gsettings-desktop-schemas
     gtk3
+    nwjs
   ];
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin \
-             $out/opt/${pname}
 
-    cp -r . $out/opt/${pname}/
-    install -m 444 -D icon/bf_icon_128.png $out/share/icons/hicolor/128x128/apps/${pname}.png
-    cp -r ${desktopItem}/share/applications $out/share/
+    # install files
+    mkdir -p $out/opt/${finalAttrs.pname}
+    cp -r . $out/opt/${finalAttrs.pname}
+
+    # install icon
+    install -m 444 -D icon/bf_icon_128.png $out/share/icons/hicolor/128x128/apps/${finalAttrs.pname}.png
+
+    # create binary
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe' nwjs "nw"} $out/bin/${finalAttrs.meta.mainProgram} --add-flags $out/opt/${finalAttrs.pname}
 
-    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} --add-flags $out/opt/${pname}
     runHook postInstall
   '';
 
@@ -71,4 +76,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ wucke13 ];
     platforms = lib.platforms.linux;
   };
-}
+})
