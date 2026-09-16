From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netlogo: 6.4.0 -> 7.0.4
Date: Wed, 16 Sep 2026 13:10:02 +0000
Message-ID: <563888.patch.9ff2e855b95c@nixpkgs.nixlore.dev>
In-Reply-To: <563888@nixpkgs.nixlore.dev>
References: <563888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563888/commits/9ff2e855b95c3f8fec07596dd1e44dbfe99dfe65
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

assisted-by: opencode Big Pickle
---
 pkgs/by-name/ne/netlogo/package.nix | 106 +++++++++++++++++++++++-----
 1 file changed, 90 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ne/netlogo/package.nix b/pkgs/by-name/ne/netlogo/package.nix
index 1aae1f9b8288..7195a2e28769 100644
--- a/pkgs/by-name/ne/netlogo/package.nix
+++ b/pkgs/by-name/ne/netlogo/package.nix
@@ -1,34 +1,65 @@
 {
-  lib,
-  stdenv,
+  alsa-lib,
+  atk,
+  cairo,
+  ffmpeg,
   fetchurl,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  glib-networking,
+  gsettings-desktop-schemas,
+  gtk3,
+  harfbuzz,
   jre,
+  lib,
+  libGL,
+  libglvnd,
+  libx11,
+  libxext,
+  libxinerama,
+  libxrandr,
+  libxrender,
+  libxxf86vm,
+  libxcursor,
+  libxi,
+  libxtst,
   makeBinaryWrapper,
   copyDesktopItems,
   makeDesktopItem,
+  pango,
+  stdenv,
+  wrapGAppsHook3,
 }:
 
-let
-  desktopicon = fetchurl {
-    name = "netlogo.png";
-    url = "https://netlogoweb.org/assets/images/desktopicon.png";
-    hash = "sha256-KCsXt1dnBNUEBKvusp5JpKOSH7u9gSwaUvvTMDKkg8Q=";
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "netlogo";
-  version = "6.4.0";
+  version = "7.0.4";
 
   src = fetchurl {
-    url = "https://ccl.northwestern.edu/netlogo/${finalAttrs.version}/NetLogo-${finalAttrs.version}-64.tgz";
-    hash = "sha256-hkciO0KC4L4+YtycRSB/gkELpj3SiSsIrylAy6pq0d4=";
+    url = "https://downloads.netlogo.org/${finalAttrs.version}/NetLogo-${finalAttrs.version}-64.tgz";
+    hash = "sha256-dWNrhGnqSZXsBRz7yR5SXxcb6EuPlZuGvAgPv/cC37w=";
   };
 
+  sourceRoot = "NetLogo ${finalAttrs.version}";
+
   nativeBuildInputs = [
     makeBinaryWrapper
     copyDesktopItems
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    gsettings-desktop-schemas
   ];
 
+  dontBuild = true;
+  dontConfigure = true;
+  dontWrapGApps = true;
+
   desktopItems = [
     (makeDesktopItem {
       name = "netlogo";
@@ -43,13 +74,56 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/opt
-    cp -r lib/app $out/opt/netlogo
+    mkdir -p $out/opt/netlogo
+    cp -r . $out/opt/netlogo
+    # the bundled JRE is not used: the package runs on the nixpkgs `jre`
+    rm -rf $out/opt/netlogo/lib/runtime
+
     # launcher with `cd` is required b/c otherwise the model library isn't usable
     makeWrapper ${jre}/bin/java $out/bin/netlogo \
+      "''${gappsWrapperArgs[@]}" \
       --chdir $out/opt/netlogo \
-      --add-flags "-jar netlogo-${finalAttrs.version}.jar"
-    install -Dm644 ${desktopicon} $out/share/icons/hicolor/256x256/apps/netlogo.png
+      --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name} \
+      --prefix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name} \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          gtk3
+          glib
+          gdk-pixbuf
+          cairo
+          pango
+          atk
+          harfbuzz
+          fontconfig
+          freetype
+          libGL
+          libglvnd
+          libx11
+          libxext
+          libxrender
+          libxtst
+          libxinerama
+          libxcursor
+          libxi
+          libxrandr
+          libxxf86vm
+          alsa-lib
+          ffmpeg
+          stdenv.cc.cc
+        ]
+      } \
+      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules" \
+      --add-flags "-XX:MaxRAMPercentage=50" \
+      --add-flags "-Dfile.encoding=UTF-8" \
+      --add-flags "-Dnetlogo.docs.dir=$out/opt/netlogo" \
+      --add-flags "-Dnetlogo.extensions.dir=$out/opt/netlogo/extensions" \
+      --add-flags "-Dnetlogo.models.dir=$out/opt/netlogo/models" \
+      --add-flags "-Djava.library.path=$out/opt/netlogo/natives/linux-amd64" \
+      --add-flags "--add-exports=java.base/java.lang=ALL-UNNAMED" \
+      --add-flags "--add-exports=java.desktop/sun.awt=ALL-UNNAMED" \
+      --add-flags "--add-exports=java.desktop/sun.java2d=ALL-UNNAMED" \
+      --add-flags "-classpath lib/app/netlogo-${finalAttrs.version}.jar org.nlogo.app.App"
+    install -Dm644 icons/NetLogo.png $out/share/icons/hicolor/1024x1024/apps/netlogo.png
 
     runHook postInstall
   '';
