From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] sweethome3d-textures-editor: give the desktop entry an icon
Date: Tue, 10 Nov 2026 21:26:59 +0000
Message-ID: <586416.patch.4fcb247e5087@nixpkgs.nixlore.dev>
In-Reply-To: <586416@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416/commits/4fcb247e5087a2528c0f72ec7678ecb11d5be1d8
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweethome3d-textures-editor/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix b/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
index bfcf05433c76..179a33f4501b 100644
--- a/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
+++ b/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
   desktopItem = makeDesktopItem {
     name = finalAttrs.pname;
     exec = finalAttrs.meta.mainProgram;
+    icon = finalAttrs.meta.mainProgram;
+    startupWMClass = "com-eteks-textureslibraryeditor-TexturesLibraryEditorBootstrap";
     desktopName = "Sweet Home 3D - Textures Library Editor";
     comment = finalAttrs.meta.description;
     genericName = "Computer Aided (Interior) Design";
@@ -73,6 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/{java,applications}
     cp TexturesLibraryEditor-${finalAttrs.version}.jar $out/share/java/.
     cp "${finalAttrs.desktopItem}/share/applications/"* $out/share/applications
+    install -Dm644 src/com/eteks/textureslibraryeditor/resources/frameIcon.png \
+      $out/share/icons/hicolor/16x16/apps/${finalAttrs.meta.mainProgram}.png
+    install -Dm644 src/com/eteks/textureslibraryeditor/resources/frameIcon32x32.png \
+      $out/share/icons/hicolor/32x32/apps/${finalAttrs.meta.mainProgram}.png
     makeWrapper ${jdk}/bin/java $out/bin/${finalAttrs.meta.mainProgram} \
       --prefix XDG_DATA_DIRS : "${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
       --add-flags "-jar $out/share/java/TexturesLibraryEditor-${finalAttrs.version}.jar"
