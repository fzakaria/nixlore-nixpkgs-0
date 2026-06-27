From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio: fix wrapping
Date: Sat, 27 Jun 2026 11:02:58 +0000
Message-ID: <535994.patch.a942c2bc6dbc@nixpkgs.nixlore.dev>
In-Reply-To: <535994@nixpkgs.nixlore.dev>
References: <535994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535994/commits/a942c2bc6dbc2dff1440f8fc7a954d36cad3b3e4
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portfolio/package.nix | 50 ++++++++++++++++-----------
 1 file changed, 29 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/po/portfolio/package.nix b/pkgs/by-name/po/portfolio/package.nix
index b44feb6ac663..a3debaf7c061 100644
--- a/pkgs/by-name/po/portfolio/package.nix
+++ b/pkgs/by-name/po/portfolio/package.nix
@@ -1,5 +1,6 @@
 {
   autoPatchelfHook,
+  copyDesktopItems,
   fetchurl,
   glib,
   glib-networking,
@@ -9,6 +10,7 @@
   lib,
   libsecret,
   makeDesktopItem,
+  makeWrapper,
   stdenvNoCC,
   webkitgtk_4_1,
   wrapGAppsHook3,
@@ -36,17 +38,7 @@ let
     ];
   };
 
-  desktopItem = makeDesktopItem {
-    name = "Portfolio";
-    exec = "portfolio";
-    icon = "portfolio";
-    comment = "Calculate Investment Portfolio Performance";
-    desktopName = "Portfolio Performance";
-    categories = [ "Office" ];
-    startupWMClass = "Portfolio Performance";
-  };
-
-  runtimeLibs = lib.makeLibraryPath [
+  runtimeDeps = [
     glib
     glib-networking
     gtk3
@@ -65,10 +57,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoPatchelfHook
-    wrapGAppsHook3
+    copyDesktopItems
     imagemagick
+    makeWrapper
+    wrapGAppsHook3
   ];
 
+  buildInputs = runtimeDeps;
+
   dontWrapGApps = true;
 
   dontConfigure = true;
@@ -116,21 +112,33 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     rm -f $out/portfolio/plugins/*.source_*.jar
     rm -rf $out/portfolio/configuration/org.eclipse.equinox.source
 
-    makeWrapper $out/portfolio/PortfolioPerformance $out/bin/portfolio \
-      "''${gappsWrapperArgs[@]}" \
-      --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
-      --prefix PATH : ${lib.makeBinPath [ jre ]} \
-      --set JAVA_HOME "${jre}"
-
-    # Create desktop item
-    mkdir -p $out/share/applications
-    cp ${desktopItem}/share/applications/* $out/share/applications
     mkdir -p $out/share/icons/hicolor/256x256/apps
     magick $out/portfolio/icon.xpm $out/share/icons/hicolor/256x256/apps/portfolio.png
 
     runHook postInstall
   '';
 
+  postFixup = ''
+    mkdir -p $out/bin
+    makeWrapper $out/portfolio/PortfolioPerformance $out/bin/portfolio \
+      "''${gappsWrapperArgs[@]}" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}" \
+      --prefix PATH : ${lib.makeBinPath [ jre ]} \
+      --set JAVA_HOME "${jre}"
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Portfolio";
+      exec = "portfolio";
+      icon = "portfolio";
+      comment = "Calculate Investment Portfolio Performance";
+      desktopName = "Portfolio Performance";
+      categories = [ "Office" ];
+      startupWMClass = "Portfolio Performance";
+    })
+  ];
+
   passthru.updateScript = gitUpdater { url = "https://github.com/buchen/portfolio.git"; };
 
   meta = {
