From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betaflight-configurator: add x86_64-darwin binary
Date: Sun, 21 Sep 2025 14:23:16 +0000
Message-ID: <444978.patch.41edc8c1da4a@nixpkgs.nixlore.dev>
In-Reply-To: <444978@nixpkgs.nixlore.dev>
References: <444978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444978/commits/41edc8c1da4aae5bedba2712b5120c2ba16d8061
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/betaflight-configurator/package.nix    | 62 ++++++++++++++-----
 1 file changed, 48 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/be/betaflight-configurator/package.nix b/pkgs/by-name/be/betaflight-configurator/package.nix
index 1ef369d7f25f..f6bcbc111f18 100644
--- a/pkgs/by-name/be/betaflight-configurator/package.nix
+++ b/pkgs/by-name/be/betaflight-configurator/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
   stdenv,
+  stdenvNoCC,
   fetchurl,
   unzip,
+  undmg,
   makeDesktopItem,
   nwjs,
   wrapGAppsHook3,
@@ -20,40 +22,72 @@ let
     desktopName = "Betaflight Configurator";
     genericName = "Flight controller configuration tool";
   };
+  platform =
+    if stdenv.hostPlatform.isLinux then
+      {
+        suffix = "linux64-portable.zip";
+        hash = "sha256-UB5Vr5wyCUZbOaQNckJQ1tAXwh8VSLNI1IgTiJzxV08=";
+        installPhase = ''
+          mkdir -p $out/bin \
+                   $out/opt/${pname}
+          cp -r . $out/opt/${pname}/
+          install -m 444 -D icon/bf_icon_128.png $out/share/icons/hicolor/128x128/apps/${pname}.png
+          cp -r ${desktopItem}/share/applications $out/share/
+          makeWrapper ${nwjs}/bin/nw $out/bin/${pname} --add-flags $out/opt/${pname}
+        '';
+      }
+    else if stdenv.hostPlatform.system == "x86_64-darwin" then
+      {
+        suffix = "macOS.dmg";
+        hash = "sha256-qd2t0tmD5ihlyrejg59aZRPjyDmgxMPHm1+pcw7Vo70=";
+        installPhase =
+          let
+            appName = "Betaflight\\ Configurator.app";
+          in
+          ''
+            mkdir -p $out/{Applications/${appName},bin}
+            cp -R . $out/Applications/${appName}
+            cat > $out/bin/${pname} << EOF
+            #!${stdenvNoCC.shell}
+            open -na $out/Applications/${appName} --args "\$@"
+            EOF
+            chmod +x $out/bin/${pname}
+          '';
+      }
+    else
+      throw "Unsupported system: ${stdenv.hostPlatform.system}";
 in
 stdenv.mkDerivation rec {
   inherit pname;
   version = "10.10.0";
   src = fetchurl {
-    url = "https://github.com/betaflight/${pname}/releases/download/${version}/${pname}_${version}_linux64-portable.zip";
-    sha256 = "sha256-UB5Vr5wyCUZbOaQNckJQ1tAXwh8VSLNI1IgTiJzxV08=";
+    url = "https://github.com/betaflight/${pname}/releases/download/${version}/${pname}_${version}_${platform.suffix}";
+    inherit (platform) hash;
   };
 
   # remove large unneeded files
-  postUnpack = ''
+  postUnpack = lib.optionalString stdenv.hostPlatform.isLinux ''
     find -name "lib*.so" -delete
   '';
 
   nativeBuildInputs = [
-    wrapGAppsHook3
     unzip
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.system == "x86_64-darwin") [
+    undmg
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     gsettings-desktop-schemas
     gtk3
   ];
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin \
-             $out/opt/${pname}
-
-    cp -r . $out/opt/${pname}/
-    install -m 444 -D icon/bf_icon_128.png $out/share/icons/hicolor/128x128/apps/${pname}.png
-    cp -r ${desktopItem}/share/applications $out/share/
-
-    makeWrapper ${nwjs}/bin/nw $out/bin/${pname} --add-flags $out/opt/${pname}
+    ${platform.installPhase}
     runHook postInstall
   '';
 
@@ -69,6 +103,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ wucke13 ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ [ "x86_64-darwin" ];
   };
 }
