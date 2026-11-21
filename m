From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastmail-desktop: switch to appimageTools.wrapType2
Date: Sat, 21 Nov 2026 15:07:43 +0000
Message-ID: <591353.patch.f109960427fa@nixpkgs.nixlore.dev>
In-Reply-To: <591353@nixpkgs.nixlore.dev>
References: <591353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591353/commits/f109960427fac9b97fa3e2e2f05f3399d47c6723
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4
---
 pkgs/by-name/fa/fastmail-desktop/linux.nix | 29 +++++++++-------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix
index be76d141a3df..8608e5601006 100644
--- a/pkgs/by-name/fa/fastmail-desktop/linux.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/linux.nix
@@ -11,14 +11,14 @@
   makeWrapper,
   electron,
 }:
-let
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version passthru;
 
-  dontUnpack = true;
-  dontBuild = true;
+appimageTools.wrapType2 (finalAttrs: {
+  inherit
+    pname
+    version
+    src
+    passthru
+    ;
 
   strictDeps = true;
 
@@ -27,24 +27,21 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  installPhase = ''
-    runHook preInstall
-
+  extraInstallCommands = ''
     mkdir -p "$out/opt"
-    cp -r --no-preserve=mode "${appimageContents}/resources" "$out/opt/fastmail"
+    cp -r --no-preserve=mode "${finalAttrs.contents}/resources" "$out/opt/fastmail"
     asar extract "$out/opt/fastmail/app.asar" "$out/opt/fastmail/app.asar.unpacked"
     rm "$out/opt/fastmail/app.asar"
 
-    install -Dt "$out/share/applications" "${appimageContents}/fastmail.desktop"
+    install -Dt "$out/share/applications" "${finalAttrs.contents}/fastmail.desktop"
     substituteInPlace "$out/share/applications/fastmail.desktop" \
       --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=fastmail %U" \
       --replace-fail "Name=com.fastmail.Fastmail" "Name=Fastmail"
 
     for res in 16 24 32 48 64 128 256 512 1024; do
       resdir="''${res}x''${res}"
-      mkdir -p "$out/share/icons/hicolor/$resdir/apps"
-      cp -r --no-preserve=mode \
-        "${appimageContents}/usr/share/icons/hicolor/$resdir/apps/fastmail.png" \
+      install -Dm444 \
+        "${finalAttrs.contents}/usr/share/icons/hicolor/$resdir/apps/fastmail.png" \
         "$out/share/icons/hicolor/$resdir/apps/fastmail.png"
     done
 
@@ -54,8 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ (lib.getLib stdenv.cc.cc) ]}" \
       --set-default ELECTRON_IS_DEV 0 \
       --inherit-argv0
-
-    runHook postInstall
   '';
 
   meta = meta // {
