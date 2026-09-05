From: "Tau" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eaglemode: try to improve platform support
Date: Sat, 05 Sep 2026 00:45:46 +0000
Message-ID: <560065.patch.ab590df40b10@nixpkgs.nixlore.dev>
In-Reply-To: <560065@nixpkgs.nixlore.dev>
References: <560065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560065/commits/ab590df40b10d945ed611299862e2e44259ac657
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eaglemode/package.nix | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
index 312ac01b2eb9..46261886b841 100644
--- a/pkgs/by-name/ea/eaglemode/package.nix
+++ b/pkgs/by-name/ea/eaglemode/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  gccStdenv,
   fetchurl,
   perl,
   libx11,
@@ -17,6 +17,7 @@
   libxxf86vm,
   poppler,
   vlc,
+  vlc-bin,
   ghostscript,
   makeWrapper,
   tzdata,
@@ -30,9 +31,10 @@
   xz,
   zip,
   extraRuntimeDeps ? [ ],
+  # vlc currently doesn't build on darwin
+  useVlc ? if gccStdenv.hostPlatform.isDarwin then vlc-bin else vlc,
 }:
-
-stdenv.mkDerivation (finalAttrs: {
+gccStdenv.mkDerivation (finalAttrs: {
   pname = "eaglemode";
   version = "0.96.3";
 
@@ -48,6 +50,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace makers/emPdf.maker.pm \
       --replace-fail gtk+-2.0 gtk+-3.0
+
+    substituteInPlace src/emX11/emX11ExtDynamic.cpp \
+      --replace-fail /usr/X11/lib/libXext.6.dylib ${libxext}/lib/libXext.dylib \
+      --replace-fail /usr/X11/lib/libXxf86vm.1.dylib ${libxxf86vm}/lib/libXxf86vm.dylib \
+      --replace-fail /usr/X11/lib/libXinerama.1.dylib ${libxinerama}/lib/libXinerama.dylib
   '';
 
   nativeBuildInputs = [
@@ -69,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxxf86vm
     libxext
     poppler
-    vlc
+    useVlc
     ghostscript
   ];
 
@@ -78,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
     export NIX_LDFLAGS="$NIX_LDFLAGS -lXxf86vm -lXext -lXinerama"
-    perl make.pl build
+    perl make.pl build continue=no
     runHook postBuild
   '';
 
@@ -106,11 +113,15 @@ stdenv.mkDerivation (finalAttrs: {
         ]
         ++ extraRuntimeDeps
       );
+      ldenv = if gccStdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
     in
     ''
       runHook preInstall
       perl make.pl install dir=$out
-      wrapProgram $out/bin/eaglemode --set EM_DIR "$out" --prefix LD_LIBRARY_PATH : "$out/lib" --prefix PATH : "${runtimeDeps}"
+      wrapProgram $out/bin/eaglemode \
+        --set EM_DIR "$out" \
+        --prefix ${ldenv} : "$out/lib" \
+        --prefix PATH : "${runtimeDeps}"
       for i in 32 48 96; do
         mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps
         ln -s $out/res/icons/eaglemode$i.png $out/share/icons/hicolor/''${i}x''${i}/apps/eaglemode.png
@@ -147,6 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       chuangzhu
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
+    broken = gccStdenv.hostPlatform.isDarwin;
   };
 })
