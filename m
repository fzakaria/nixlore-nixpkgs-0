From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] clickup: switch to finalAttrs pattern in appimageTools
Date: Sun, 16 Aug 2026 16:56:08 +0000
Message-ID: <553377.patch.50110e219144@nixpkgs.nixlore.dev>
In-Reply-To: <553377@nixpkgs.nixlore.dev>
References: <553377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553377/commits/50110e21914488e8e734b28435b11032fbebd2a0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickup/package.nix | 40 ++++++++++-------------------
 1 file changed, 13 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index d234cdba8843..17d1bc26316c 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenvNoCC,
   appimageTools,
   fetchurl,
   makeWrapper,
@@ -9,7 +8,8 @@
   common-updater-scripts,
   desktop-file-utils,
 }:
-let
+
+appimageTools.wrapType2 (finalAttrs: {
   pname = "clickup";
   version = "3.5.262";
 
@@ -19,46 +19,32 @@ let
     hash = "sha256-8stmEBpvU75JSMBZCjcObLndq+51bqTYb0PK1Yypudc=";
   };
 
-  appimage = appimageTools.wrapType2 {
-    inherit pname version src;
-    extraPkgs = pkgs: [ pkgs.libxkbfile ];
-  };
-
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-stdenvNoCC.mkDerivation {
-  inherit pname version;
-
-  src = appimage;
+  extraPkgs = pkgs: [
+    pkgs.libxkbfile
+  ];
 
   nativeBuildInputs = [
     makeWrapper
     desktop-file-utils
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/
-    cp -r bin $out/bin
+  extraInstallCommands = ''
+    mkdir -p $out/share/clickup
+    cp -r ${finalAttrs.contents}/locales $out/share/clickup
+    cp -r ${finalAttrs.contents}/resources $out/share/clickup
 
-    mkdir -p $out/share/${pname}
-    cp -r ${appimageContents}/locales $out/share/${pname}
-    cp -r ${appimageContents}/resources $out/share/${pname}
-    cp -r --no-preserve=mode ${appimageContents}/usr/share/icons $out/share/
+    cp -r --no-preserve=mode ${finalAttrs.contents}/usr/share/icons $out/share/
     find $out/share/icons -name desktop.png -execdir mv {} clickup.png \;
 
-    install -m 444 -D ${appimageContents}/desktop.desktop $out/share/applications/clickup.desktop
+    install -m 444 -D ${finalAttrs.contents}/desktop.desktop $out/share/applications/clickup.desktop
 
     desktop-file-edit \
       --set-key=Exec --set-value=clickup \
       --set-key=Icon --set-value=clickup \
       "$out/share/applications/clickup.desktop"
 
-    wrapProgram $out/bin/${pname} \
+    wrapProgram $out/bin/clickup \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer}} --no-update"
-
-    runHook postInstall
   '';
 
   passthru.updateScript = lib.getExe (writeShellApplication {
@@ -100,4 +86,4 @@ stdenvNoCC.mkDerivation {
     maintainers = with lib.maintainers; [ heisfer ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
