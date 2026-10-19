From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazecor: 1.10.0 -> 1.11.0
Date: Mon, 19 Oct 2026 17:37:48 +0000
Message-ID: <576055.patch.2b1b470867b9@nixpkgs.nixlore.dev>
In-Reply-To: <576055@nixpkgs.nixlore.dev>
References: <576055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576055/commits/2b1b470867b9ada694411d4fd05750df231dd708
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Dygmalab/Bazecor/releases/tag/v1.11.0
---
 pkgs/by-name/ba/bazecor/package.nix | 33 ++++++++++++++---------------
 1 file changed, 16 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ba/bazecor/package.nix b/pkgs/by-name/ba/bazecor/package.nix
index df8110cbfc8e..fddaf0c7ca95 100644
--- a/pkgs/by-name/ba/bazecor/package.nix
+++ b/pkgs/by-name/ba/bazecor/package.nix
@@ -4,28 +4,27 @@
   fetchurl,
   makeWrapper,
 }:
-let
+appimageTools.wrapAppImage (finalAttrs: {
   pname = "bazecor";
-  version = "1.10.0";
-  src = appimageTools.extract {
-    inherit pname version;
-    src = fetchurl {
-      url = "https://github.com/Dygmalab/Bazecor/releases/download/v${version}/Bazecor-${version}-x64.AppImage";
-      hash = "sha256-tdkuZ7YIdHetdLi5EUk9HMvW0mW0Oqsb28xseises2Q=";
-    };
+  version = "1.11.0";
+
+  src = fetchurl {
+    url = "https://github.com/Dygmalab/Bazecor/releases/download/v${finalAttrs.version}/Bazecor-${finalAttrs.version}-x64.AppImage";
+    hash = "sha256-8mTTEiKhBdqyDMKJn25XM6Q0ITEa6/P2fmFvl2L2scM=";
+  };
+
+  contents = appimageTools.extract {
+    inherit (finalAttrs) pname version src;
 
     # Workaround for https://github.com/Dygmalab/Bazecor/issues/370
     postExtract = ''
       substituteInPlace \
         $out/usr/lib/bazecor/resources/app/.webpack/main/index.js \
         --replace-fail \
-          't.checkUdev=()=>{try{if(l.default.existsSync(f))return l.default.readFileSync(f,"utf-8").trim()===h.trim()}catch(e){d.default.error(e)}return!1}' \
-          't.checkUdev=()=>{return 1}'
+          't.checkUdev=()=>{try{for(const e of m){const t=h.default.join(e,p);if(l.default.existsSync(t)&&l.default.readFileSync(t,"utf-8").trim()===f.trim())return!0}}catch(e){d.default.error(e)}return!1}' \
+          't.checkUdev=()=>{return!0}'
     '';
   };
-in
-appimageTools.wrapAppImage {
-  inherit pname version src;
 
   # also make sure to update the udev rules in ./60-dygma.rules; most recently
   # taken from
@@ -43,8 +42,8 @@ appimageTools.wrapAppImage {
     wrapProgram $out/bin/bazecor \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
 
-    install -m 444 -D ${src}/Bazecor.desktop -t $out/share/applications
-    install -m 444 -D ${src}/bazecor.png -t $out/share/icons/hicolor/512x512/apps
+    install -m 444 -D ${finalAttrs.contents}/Bazecor.desktop -t $out/share/applications
+    install -m 444 -D ${finalAttrs.contents}/bazecor.png -t $out/share/icons/hicolor/512x512/apps
 
     mkdir -p $out/lib/udev/rules.d
     install -m 444 -D ${./60-dygma.rules} $out/lib/udev/rules.d/60-dygma.rules
@@ -56,7 +55,7 @@ appimageTools.wrapAppImage {
   meta = {
     description = "Graphical configurator for Dygma Products";
     homepage = "https://github.com/Dygmalab/Bazecor";
-    changelog = "https://github.com/Dygmalab/Bazecor/releases/tag/v${version}";
+    changelog = "https://github.com/Dygmalab/Bazecor/releases/tag/v${finalAttrs.version}";
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
@@ -65,4 +64,4 @@ appimageTools.wrapAppImage {
     platforms = [ "x86_64-linux" ];
     mainProgram = "bazecor";
   };
-}
+})
