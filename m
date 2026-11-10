From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] sweethome3d: fix arguments passed by the wrapper
Date: Tue, 10 Nov 2026 21:26:53 +0000
Message-ID: <586416.patch.c3a28d21dca3@nixpkgs.nixlore.dev>
In-Reply-To: <586416@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416/commits/c3a28d21dca3da25b9c66f64baedd92436d09cd5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweethome3d/linux.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sw/sweethome3d/linux.nix b/pkgs/by-name/sw/sweethome3d/linux.nix
index 576f73bd82b1..0a7c787c81b9 100644
--- a/pkgs/by-name/sw/sweethome3d/linux.nix
+++ b/pkgs/by-name/sw/sweethome3d/linux.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  makeWrapper,
+  makeBinaryWrapper,
   makeDesktopItem,
   jdk,
   ant,
@@ -90,7 +90,7 @@ stdenv.mkDerivation {
   '';
 
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
     autoPatchelfHook
     stripJavaArchivesHook
     copyDesktopItems
@@ -110,9 +110,6 @@ stdenv.mkDerivation {
   buildPhase = ''
     runHook preBuild
 
-    ant furniture textures help
-    mkdir -p $out/share/{java,applications}
-    mv "build/"*.jar $out/share/java/.
     ant
 
     runHook postBuild
@@ -121,15 +118,15 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
+    mkdir -p $out/bin $out/share/java
     cp install/SweetHome3D-${version}.jar $out/share/java/.
 
     ${installIcons "sweethome3d" icons}
 
     makeWrapper ${jdk}/bin/java $out/bin/${meta.mainProgram} \
-      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
+      --prefix XDG_DATA_DIRS : "${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
-      --add-flags "${lib.optionalString enableJava2dOpenGL "-Dsun.java2d.opengl=true "}-Dcom.eteks.sweethome3d.j3d.useOffScreen3DView=true -jar $out/share/java/SweetHome3D-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
+      --add-flags "${lib.optionalString enableJava2dOpenGL "-Dsun.java2d.opengl=true "}-Dcom.eteks.sweethome3d.j3d.useOffScreen3DView=true -jar $out/share/java/SweetHome3D-${version}.jar"
 
 
     # remember the store paths found inside the .jar libraries. note that
