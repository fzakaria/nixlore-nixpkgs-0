From: "Silk" <quotestrife@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Added mignon pastel icon theme
Date: Fri, 12 Sep 2025 21:48:08 +0000
Message-ID: <442488.patch.f3b17af3ecf9@nixpkgs.nixlore.dev>
In-Reply-To: <442488@nixpkgs.nixlore.dev>
References: <442488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442488/commits/f3b17af3ecf91c5d8ed09b6ed696dbf704de5c78
X-GitHub-Login: quotejericho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mignon-icon-theme/package.nix | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/pkgs/by-name/mi/mignon-icon-theme/package.nix b/pkgs/by-name/mi/mignon-icon-theme/package.nix
index 1132cb87ac85..f8779648e78d 100644
--- a/pkgs/by-name/mi/mignon-icon-theme/package.nix
+++ b/pkgs/by-name/mi/mignon-icon-theme/package.nix
@@ -1,6 +1,10 @@
 {
   lib,
+<<<<<<< HEAD
   stdenvNoCC,
+=======
+  runCommandNoCC,
+>>>>>>> db85e59bd094 (Added mignon pastel icon theme)
   fetchFromGitHub,
   gtk3,
   kdePackages,
@@ -9,7 +13,11 @@
   mint-y-icons,
 }:
 
+<<<<<<< HEAD
 stdenvNoCC.mkDerivation (finalAttr: {
+=======
+runCommandNoCC "mignon-icon-theme-unstable-2025-09-05" {
+>>>>>>> db85e59bd094 (Added mignon pastel icon theme)
   pname = "mignon-icon-theme";
   version = "unstable-2025-09-05";
 
@@ -30,6 +38,7 @@ stdenvNoCC.mkDerivation (finalAttr: {
 
   dontBuild = true;
   dontDropIconThemeCache = true;
+<<<<<<< HEAD
   dontWrapQtApps = true;
 
   installPhase = ''
@@ -68,3 +77,40 @@ stdenvNoCC.mkDerivation (finalAttr: {
     platforms = lib.platforms.all;
   };
 })
+=======
+
+  meta = with lib; {
+    description = "Flat, Pastel, Cute Icons for Linux";
+    homepage = "https://github.com/IgorFerreiraMoraes/Mignon-icon-theme";
+    license = lib.licenses.gpl3Only;
+    maintainers = with maintainers; [ Silk-OT ];
+    mainProgram = "mignon-icon-theme";
+    platforms = platforms.linux;
+  };
+} ''
+  theme_name="Mignon-pastel"
+  theme_color='#99C0ED'
+  dest="$out/share/icons/$theme_name"
+  mkdir -p "$dest"
+
+  cp -r $src/* .
+  chmod u+w -R .
+  sed -i "s/%NAME%/''${theme_name//-/ }/g" "./src/index.theme"
+  cp -r ./src/index.theme "$dest/index.theme"
+
+  mkdir -p "$dest/scalable"
+
+  sed -i "s/#5294e2/$theme_color/g" "./src/scalable/apps/"*.svg "./src/scalable/places/"default-*.svg
+  sed -i "/\ColorScheme-Highlight/s/currentColor/$theme_color/" "./src/scalable/places/"default-*.svg
+  sed -i "/\ColorScheme-Background/s/currentColor/#ffffff/" "./src/scalable/places/"default-*.svg
+
+  cp -r ./src/scalable/{apps,devices,mimetypes} "$dest/scalable"
+  cp -r ./src/scalable/places "$dest/scalable/places"
+
+  cp -r links/scalable "$dest/"
+
+  find "$dest" -xtype l -exec rm {} +
+
+  ln -sr "$dest/scalable" "$dest/scalable@2x"
+''
+>>>>>>> db85e59bd094 (Added mignon pastel icon theme)
