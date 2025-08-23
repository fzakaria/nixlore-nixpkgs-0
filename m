From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filen-desktop: add darwin support
Date: Sat, 23 Aug 2025 06:11:49 +0000
Message-ID: <436090.patch.d45d7815ea20@nixpkgs.nixlore.dev>
In-Reply-To: <436090@nixpkgs.nixlore.dev>
References: <436090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436090/commits/d45d7815ea20ae107e9bf35b76c3b99e645a444b
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filen-desktop/package.nix | 90 ++++++++++++++++++-----
 1 file changed, 70 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/fi/filen-desktop/package.nix b/pkgs/by-name/fi/filen-desktop/package.nix
index 48f966e3ecab..270678223600 100644
--- a/pkgs/by-name/fi/filen-desktop/package.nix
+++ b/pkgs/by-name/fi/filen-desktop/package.nix
@@ -4,18 +4,14 @@
   fetchurl,
   appimageTools,
   makeDesktopItem,
+  _7zz,
+  makeWrapper,
 }:
+
 let
   pname = "filen-desktop";
   version = "3.0.47";
 
-  arch = builtins.head (builtins.split "-" stdenv.hostPlatform.system);
-
-  src = fetchurl {
-    url = "https://github.com/FilenCloudDienste/filen-desktop/releases/download/v${version}/Filen_linux_${arch}.AppImage";
-    hash = "sha256-keaD5PUjkoFrFTCuap4DvmYq5X3Tjnq+njtiLgAZ9W8=";
-  };
-
   desktopItem = makeDesktopItem {
     name = "filen-desktop";
     desktopName = "Filen Desktop";
@@ -25,17 +21,21 @@ let
     categories = [ "Office" ];
   };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
+  sources = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/FilenCloudDienste/filen-desktop/releases/download/v${version}/Filen_linux_x86_64.AppImage";
+      hash = "sha256-keaD5PUjkoFrFTCuap4DvmYq5X3Tjnq+njtiLgAZ9W8=";
+    };
+    aarch64-darwin = fetchurl {
+      url = "https://github.com/FilenCloudDienste/filen-desktop/releases/download/v${version}/Filen_mac_arm64.dmg";
+      hash = "sha256-BB8ws2H7Wwf5A504DPnz5WsRgEkaHr9xHMXS2B1fdBs=";
+    };
+  };
 
-  extraInstallCommands = ''
-    mkdir -p $out/share
-    cp -rt $out/share ${desktopItem}/share/applications ${appimageContents}/usr/share/icons
-    chmod -R +w $out/share
-    find $out/share/icons -type f -iname "*.png" -execdir mv {} "$pname.png" \;
-  '';
+  appimageContents = appimageTools.extract {
+    inherit pname version;
+    src = sources.x86_64-linux;
+  };
 
   meta = {
     homepage = "https://filen.io/products/desktop";
@@ -46,9 +46,59 @@ appimageTools.wrapType2 {
       Sync your data, mount network drives, collaborate with others and access files natively — powered by robust encryption and seamless integration.
     '';
     mainProgram = "filen-desktop";
-    platforms = [ "x86_64-linux" ];
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ smissingham ];
+    maintainers = with lib.maintainers; [
+      smissingham
+      kashw2
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+
+  linux = appimageTools.wrapType2 {
+    inherit pname version;
+
+    src = sources.x86_64-linux;
+
+    extraInstallCommands = ''
+      mkdir -p $out/share
+      cp -rt $out/share ${desktopItem}/share/applications ${appimageContents}/usr/share/icons
+      chmod -R +w $out/share
+      find $out/share/icons -type f -iname "*.png" -execdir mv {} "$pname.png" \;
+    '';
+
+    meta = meta // {
+      platforms = lib.platforms.linux;
+    };
+
+  };
+
+  darwin = stdenv.mkDerivation (finalAttrs: {
+    inherit pname version;
+
+    src = sources.aarch64-darwin;
+
+    nativeBuildInputs = [
+      _7zz
+      makeWrapper
+    ];
+
+    unpackPhase = ''
+      runHook preUnpack
+      7zz x $src -x!Filen/Applications
+      runHook postUnpack
+    '';
+
+    installPhase = ''
+      runHook preInstallPhase
+      mkdir -p $out/{Applications,bin}
+      mv Filen.app $out/Applications
+      makeWrapper $out/Applications/Filen.app/Contents/MacOS/Filen $out/bin/${pname}
+      runHook postInstallPhase
+    '';
+
+    meta = meta // {
+      platforms = lib.platforms.darwin;
+    };
+  });
+in
+if stdenv.isDarwin then darwin else linux
