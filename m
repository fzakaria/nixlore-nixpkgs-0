From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] sweethome3d-textures-editor: fix arguments passed by the wrapper
Date: Tue, 10 Nov 2026 21:26:57 +0000
Message-ID: <586416.patch.fdcd81ef9a76@nixpkgs.nixlore.dev>
In-Reply-To: <586416@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416/commits/fdcd81ef9a76c6f9435faa71933fb6bc07495d54
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweethome3d-textures-editor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix b/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
index ec53577a8bb2..bfcf05433c76 100644
--- a/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
+++ b/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchzip,
-  makeWrapper,
+  makeBinaryWrapper,
   makeDesktopItem,
   jdk,
   ant,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     ant
     glib
     jdk
-    makeWrapper
+    makeBinaryWrapper
     stripJavaArchivesHook
   ];
   buildInputs = [
@@ -74,8 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp TexturesLibraryEditor-${finalAttrs.version}.jar $out/share/java/.
     cp "${finalAttrs.desktopItem}/share/applications/"* $out/share/applications
     makeWrapper ${jdk}/bin/java $out/bin/${finalAttrs.meta.mainProgram} \
-      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
-      --add-flags "-jar $out/share/java/TexturesLibraryEditor-${finalAttrs.version}.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
+      --prefix XDG_DATA_DIRS : "${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
+      --add-flags "-jar $out/share/java/TexturesLibraryEditor-${finalAttrs.version}.jar"
 
     runHook postInstall
   '';
