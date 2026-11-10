From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] sweethome3d-furniture-editor: give the desktop entry an icon
Date: Tue, 10 Nov 2026 21:26:58 +0000
Message-ID: <586416.patch.b4141c0f0599@nixpkgs.nixlore.dev>
In-Reply-To: <586416@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416/commits/b4141c0f05999fdf522b6ff22104dcdbd20ceebe
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix b/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix
index 192a350f4057..f63de63ec302 100644
--- a/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix
+++ b/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
   desktopItem = makeDesktopItem {
     name = finalAttrs.pname;
     exec = finalAttrs.meta.mainProgram;
+    icon = finalAttrs.meta.mainProgram;
+    startupWMClass = "com-eteks-furniturelibraryeditor-FurnitureLibraryEditorBootstrap";
     desktopName = "Sweet Home 3D - Furniture Library Editor";
     comment = finalAttrs.meta.description;
     genericName = "Computer Aided (Interior) Design";
@@ -73,6 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/{java,applications}
     cp FurnitureLibraryEditor-${finalAttrs.version}.jar $out/share/java/.
     cp "${finalAttrs.desktopItem}/share/applications/"* $out/share/applications
+    install -Dm644 src/com/eteks/furniturelibraryeditor/resources/frameIcon.png \
+      $out/share/icons/hicolor/16x16/apps/${finalAttrs.meta.mainProgram}.png
+    install -Dm644 src/com/eteks/furniturelibraryeditor/resources/frameIcon32x32.png \
+      $out/share/icons/hicolor/32x32/apps/${finalAttrs.meta.mainProgram}.png
     makeWrapper ${jdk}/bin/java $out/bin/${finalAttrs.meta.mainProgram} \
       --prefix XDG_DATA_DIRS : "${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
       --add-flags "-jar $out/share/java/FurnitureLibraryEditor-${finalAttrs.version}.jar"
