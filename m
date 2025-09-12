From: "Quote" <123989069+Silk-OT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] mignon-icon-theme: switched to stdenvNoCC, updated platforms
Date: Fri, 12 Sep 2025 21:48:05 +0000
Message-ID: <442488.patch.42a0099fd402@nixpkgs.nixlore.dev>
In-Reply-To: <442488@nixpkgs.nixlore.dev>
References: <442488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442488/commits/42a0099fd4020237930ed3584767646ba6c952f2
X-GitHub-Login: quotejericho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mignon-icon-theme/package.nix | 61 ++++++++++---------
 1 file changed, 32 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/mi/mignon-icon-theme/package.nix b/pkgs/by-name/mi/mignon-icon-theme/package.nix
index df034d88d841..55ad8be9afee 100644
--- a/pkgs/by-name/mi/mignon-icon-theme/package.nix
+++ b/pkgs/by-name/mi/mignon-icon-theme/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  runCommandNoCC,
+  stdenvNoCC,
   fetchFromGitHub,
   gtk3,
   kdePackages,
@@ -9,7 +9,7 @@
   mint-y-icons,
 }:
 
-runCommandNoCC "mignon-icon-theme-unstable-2025-09-05" {
+stdenvNoCC.mkDerivation (finalAttr: {
   pname = "mignon-icon-theme";
   version = "unstable-2025-09-05";
 
@@ -30,38 +30,41 @@ runCommandNoCC "mignon-icon-theme-unstable-2025-09-05" {
 
   dontBuild = true;
   dontDropIconThemeCache = true;
+  dontWrapQtApps = true;
 
-  meta = with lib; {
-    description = "Flat, Pastel, Cute Icons for Linux";
-    homepage = "https://github.com/IgorFerreiraMoraes/Mignon-icon-theme";
-    license = lib.licenses.gpl3Only;
-    maintainers = with maintainers; [ Silk-OT ];
-    mainProgram = "mignon-icon-theme";
-    platforms = platforms.linux;
-  };
-} ''
-  theme_name="Mignon-pastel"
-  theme_color='#99C0ED'
-  dest="$out/share/icons/$theme_name"
-  mkdir -p "$dest"
+  installPhase = ''
+    runHook preInstall
+    theme_name="Mignon-pastel"
+    theme_color='#99C0ED'
+    dest="$out/share/icons/$theme_name"
+    mkdir -p "$dest"
+
+    sed -i "s/%NAME%/''${theme_name//-/ }/g" "./src/index.theme"
+    cp -r ./src/index.theme "$dest/index.theme"
 
-  cp -r $src/* .
-  chmod u+w -R .
-  sed -i "s/%NAME%/''${theme_name//-/ }/g" "./src/index.theme"
-  cp -r ./src/index.theme "$dest/index.theme"
+    mkdir -p "$dest/scalable"
 
-  mkdir -p "$dest/scalable"
+    sed -i "s/#5294e2/$theme_color/g" "./src/scalable/apps/"*.svg "./src/scalable/places/"default-*.svg
+    sed -i "/\ColorScheme-Highlight/s/currentColor/$theme_color/" "./src/scalable/places/"default-*.svg
+    sed -i "/\ColorScheme-Background/s/currentColor/#ffffff/" "./src/scalable/places/"default-*.svg
 
-  sed -i "s/#5294e2/$theme_color/g" "./src/scalable/apps/"*.svg "./src/scalable/places/"default-*.svg
-  sed -i "/\ColorScheme-Highlight/s/currentColor/$theme_color/" "./src/scalable/places/"default-*.svg
-  sed -i "/\ColorScheme-Background/s/currentColor/#ffffff/" "./src/scalable/places/"default-*.svg
+    cp -r ./src/scalable/{apps,devices,mimetypes} "$dest/scalable"
+    cp -r ./src/scalable/places "$dest/scalable/places"
 
-  cp -r ./src/scalable/{apps,devices,mimetypes} "$dest/scalable"
-  cp -r ./src/scalable/places "$dest/scalable/places"
+    cp -r links/scalable "$dest/"
 
-  cp -r links/scalable "$dest/"
+    find "$dest" -xtype l -exec rm {} +
 
-  find "$dest" -xtype l -exec rm {} +
+    ln -sr "$dest/scalable" "$dest/scalable@2x"
+    runHook postInstall
+  '';
 
-  ln -sr "$dest/scalable" "$dest/scalable@2x"
-''
+  meta = {
+    description = "Flat, Pastel, Cute Icons for Linux";
+    homepage = "https://github.com/IgorFerreiraMoraes/Mignon-icon-theme";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Silk-OT ];
+    mainProgram = "mignon-icon-theme";
+    platforms = lib.platforms.all;
+  };
+}) 
