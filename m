From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] sweethome3d: install icons from the source at every size
Date: Tue, 10 Nov 2026 21:26:55 +0000
Message-ID: <586416.patch.33794b7d7d95@nixpkgs.nixlore.dev>
In-Reply-To: <586416@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416/commits/33794b7d7d9577879631563defd5979e56f46a96
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweethome3d/linux.nix | 38 +++++++--------------------
 1 file changed, 9 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/sw/sweethome3d/linux.nix b/pkgs/by-name/sw/sweethome3d/linux.nix
index 6822fa40a20e..19420f3362f0 100644
--- a/pkgs/by-name/sw/sweethome3d/linux.nix
+++ b/pkgs/by-name/sw/sweethome3d/linux.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchurl,
   makeBinaryWrapper,
   makeDesktopItem,
   jdk,
@@ -14,6 +13,7 @@
   libxxf86vm,
   libGL,
   copyDesktopItems,
+  libicns,
 
   pname,
   version,
@@ -24,33 +24,6 @@
   enableJava2dOpenGL,
 }:
 
-let
-
-  # TODO: Should we move this to `lib`? Seems like its would be useful in many cases.
-  extensionOf =
-    filePath: lib.concatStringsSep "." (lib.tail (lib.splitString "." (baseNameOf filePath)));
-
-  installIcons =
-    iconName: icons:
-    lib.concatStringsSep "\n" (
-      lib.mapAttrsToList (size: iconFile: ''
-        mkdir -p "$out/share/icons/hicolor/${size}/apps"
-        ln -s -T "${iconFile}" "$out/share/icons/hicolor/${size}/apps/${iconName}.${extensionOf iconFile}"
-      '') icons
-    );
-
-  icons = {
-    "32x32" = fetchurl {
-      url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon32x32.png";
-      sha256 = "1r2fhfg27mx00nfv0qj66rhf719s2g1vhdis7bdc9mqk9x0mb0ir";
-    };
-    "48x48" = fetchurl {
-      url = "http://sweethome3d.cvs.sourceforge.net/viewvc/sweethome3d/SweetHome3D/deploy/SweetHome3DIcon48x48.png";
-      sha256 = "1ap6d75dyqqvx21wddvn8vw2apq3v803vmbxdriwd0dw9rq3zn4g";
-    };
-  };
-
-in
 stdenv.mkDerivation {
   inherit
     pname
@@ -96,6 +69,7 @@ stdenv.mkDerivation {
     autoPatchelfHook
     stripJavaArchivesHook
     copyDesktopItems
+    libicns
   ];
   buildInputs = [
     ant
@@ -124,7 +98,13 @@ stdenv.mkDerivation {
     cp install/SweetHome3D-${version}.jar $out/share/java/.
     install -Dm644 ${./sweethome3d-mime.xml} $out/share/mime/packages/sweethome3d.xml
 
-    ${installIcons "sweethome3d" icons}
+    mkdir icons
+    icns2png -x -o icons "install/macosx/Sweet Home 3D/Contents/Resources/SweetHome3D.icns"
+    for size in 32 64 128 256 512; do
+      install -Dm644 icons/SweetHome3D_''${size}x''${size}x32.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/sweethome3d.png
+    done
+    install -Dm644 deploy/SweetHome3DIcon48x48.png $out/share/icons/hicolor/48x48/apps/sweethome3d.png
 
     makeWrapper ${jdk}/bin/java $out/bin/${meta.mainProgram} \
       --prefix XDG_DATA_DIRS : "${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
