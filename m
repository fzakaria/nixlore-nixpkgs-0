From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] euro-office-desktopeditors: 9.3.1-dev.1 -> 9.3.5-2
Date: Tue, 13 Oct 2026 06:26:22 +0000
Message-ID: <573504.patch.02120f34df1d@nixpkgs.nixlore.dev>
In-Reply-To: <573504@nixpkgs.nixlore.dev>
References: <573504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573504/commits/02120f34df1d48d46d79ab790e600959a2bd610f
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../eu/euro-office-desktopeditors/package.nix | 32 ++++++++-----------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
index fd259e2dbc6a..5ea0c3e559dc 100644
--- a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
+++ b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchurl,
   buildFHSEnv,
-  unzip,
   patchelfUnstable,
   # Alphabetic ordering below
   alsa-lib,
@@ -84,21 +83,16 @@ let
 
   derivation = stdenv.mkDerivation (finalAttrs: {
     pname = "euro-office-desktopeditors";
-    # No release yet, pinning to latest version where Linux artifacts
-    # where provided.
-    version = "9.3.1-dev.1";
-    # Manual uploaded Github CI artifact (actions run 28295624289,
-    # artifact 7926798036) of linux-packages-amd64 tarball.
+    version = "9.3.5-2";
     src = fetchurl {
-      url = "https://archive.org/download/euro-office-desktopeditors-9.3.1-dev.1-linux-amd64/linux-packages-amd64.zip";
-      hash = "sha256-OV3abn9nYq/FeBkpft+27iGt34Rqi2VkJkAZwBHu1lM=";
+      url = "https://github.com/Euro-Office/DesktopEditors/releases/download/v${finalAttrs.version}/euro-office-euro-office_${finalAttrs.version}_amd64.deb";
+      hash = "sha256-0ekoe/uSePacpynl3z0d0mD1iiZy9Qai76ZKS7Al5aQ=";
     };
 
     unpackPhase = ''
       mkdir -p source
       cd source
-      unzip $src
-      dpkg-deb -x euro-office-desktopeditors_*.deb .
+      dpkg-deb -x ${finalAttrs.src} .
     '';
 
     nativeBuildInputs = [
@@ -106,7 +100,6 @@ let
       dpkg
       makeWrapper
       patchelfUnstable
-      unzip
       wrapGAppsHook3
     ];
 
@@ -174,12 +167,13 @@ let
 
       mv usr/bin/* $out/bin
       mv usr/share/* $out/share/
-      mv opt/euro-office/desktopeditors $out/share
+      mv opt/euro-office/* $out/share/euro-office/
 
-      substituteInPlace $out/bin/euro-office-desktopeditors \
+      substituteInPlace $out/bin/euro-office-euro-office \
         --replace-fail "/opt/euro-office/" "$out/share/"
 
-      ln -s $out/share/desktopeditors/DesktopEditors $out/bin/DesktopEditors
+      ln -s $out/share/euro-office/DesktopEditors $out/bin/DesktopEditors
+      ln -s $out/bin/euro-office-euro-office $out/bin/euro-office-desktopeditors
 
       runHook postInstall
     '';
@@ -200,7 +194,7 @@ in
 # In order to download plugins, Euro-Office uses /usr/bin/curl so we have to wrap it.
 # Curl still needs to be in runtimeLibs because the library is used directly in other parts of the code.
 # Fonts are also discovered by looking in /usr/share/fonts, so adding fonts to targetPkgs will include them
-buildFHSEnv {
+buildFHSEnv (finalAttrs: {
   inherit (derivation) pname version;
 
   targetPkgs = pkgs': [
@@ -216,19 +210,19 @@ buildFHSEnv {
     mkdir -p $out/share
     ln -s ${derivation}/share/icons $out/share
     cp -r ${derivation}/share/applications $out/share
-    substituteInPlace $out/share/applications/euro-office-desktopeditors.desktop \
-        --replace-fail "/usr/bin/euro-office-desktopeditors" "$out/bin/euro-office-desktopeditors"
+    substituteInPlace $out/share/applications/euro-office-euro-office.desktop \
+        --replace-fail "/usr/bin/euro-office-euro-office" "$out/bin/euro-office-desktopeditors"
   '';
 
   meta = {
     description = "Office suite that combines text, spreadsheet and presentation editors allowing to create, view and edit local documents";
     homepage = "https://github.com/Euro-Office/DesktopEditors";
     downloadPage = "https://github.com/Euro-Office/DesktopEditors/releases";
-    changelog = "https://github.com/Euro-Office/DesktopEditors/blob/v9.3.1/CHANGELOG.md";
+    changelog = "https://github.com/Euro-Office/DesktopEditors/blob/v${finalAttrs.version}/CHANGELOG.md";
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     license = lib.licenses.agpl3Plus;
     maintainers = [ lib.maintainers.onny ];
     mainProgram = "euro-office-desktopeditors";
   };
-}
+})
