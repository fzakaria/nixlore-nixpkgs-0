From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: add pre/post install hooks
Date: Sat, 18 Apr 2026 12:52:18 +0000
Message-ID: <511149.patch.89fa32a87e6d@nixpkgs.nixlore.dev>
In-Reply-To: <511149@nixpkgs.nixlore.dev>
References: <511149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511149/commits/89fa32a87e6dc29267379fe18fb207ab7930ff53
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/eagle/eagle.nix            |  4 ++++
 pkgs/applications/science/logic/tlaplus/tlaps.nix  |  4 ++++
 pkgs/by-name/al/alephone/package.nix               |  4 ++++
 .../by-name/ap/apache-directory-studio/package.nix |  4 ++++
 pkgs/by-name/av/avocode/package.nix                |  4 ++++
 pkgs/by-name/cy/cyberchef/package.nix              |  4 ++++
 pkgs/by-name/du/duckmarines/package.nix            |  4 ++++
 pkgs/by-name/fa/factorio/package.nix               | 14 ++++++++++++--
 pkgs/by-name/ga/ganttproject-bin/package.nix       |  4 ++++
 pkgs/by-name/ge/geogebra/package.nix               |  4 ++++
 pkgs/by-name/ge/geogebra6/package.nix              |  4 ++++
 pkgs/by-name/gr/groove/package.nix                 |  4 ++++
 .../is/isabelle/components/isabelle-linter.nix     |  8 ++++++++
 pkgs/by-name/is/isabelle/package.nix               |  4 ++++
 pkgs/by-name/jm/jmol/package.nix                   |  4 ++++
 pkgs/by-name/jp/jpexs/package.nix                  |  2 ++
 pkgs/by-name/ly/lyrebird/package.nix               |  4 ++++
 pkgs/by-name/mr/mrrescue/package.nix               |  4 ++++
 pkgs/by-name/op/open-ecard/package.nix             |  4 ++++
 pkgs/by-name/po/popcorntime/package.nix            |  4 ++++
 pkgs/by-name/sa/saleae-logic/package.nix           |  4 ++++
 pkgs/by-name/sa/samplebrain/package.nix            |  4 ++++
 pkgs/by-name/st/styluslabs-write-bin/package.nix   |  4 ++++
 pkgs/by-name/sw/swingsane/package.nix              |  5 +++++
 pkgs/by-name/un/unigine-heaven/package.nix         |  4 ++++
 pkgs/by-name/vi/visualvm/package.nix               |  4 ++++
 pkgs/by-name/wa/wasabiwallet/package.nix           |  4 ++++
 pkgs/by-name/wo/worldofgoo/package.nix             |  4 ++++
 pkgs/by-name/xx/xxe-pe/package.nix                 |  4 ++++
 pkgs/tools/security/ghidra/default.nix             |  4 ++++
 30 files changed, 131 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/eagle/eagle.nix b/pkgs/applications/science/electronics/eagle/eagle.nix
index 2aa515b3324a..ef099a929256 100644
--- a/pkgs/applications/science/electronics/eagle/eagle.nix
+++ b/pkgs/applications/science/electronics/eagle/eagle.nix
@@ -100,6 +100,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     # Extract eagle tarball
     mkdir "$out"
     tar -xzf "$src" -C "$out"
@@ -128,6 +130,8 @@ stdenv.mkDerivation rec {
 
     mkdir -p "$out"/share/pixmaps
     ln -s "$out/eagle-${version}/bin/eagle-logo.png" "$out"/share/pixmaps/eagle.png
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/applications/science/logic/tlaplus/tlaps.nix b/pkgs/applications/science/logic/tlaplus/tlaps.nix
index acf4903a4787..ea1a6645ca05 100644
--- a/pkgs/applications/science/logic/tlaplus/tlaps.nix
+++ b/pkgs/applications/science/logic/tlaplus/tlaps.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -pv "$out"
     export HOME="$TMPDIR"
     export PATH=$out/bin:$PATH
@@ -53,6 +55,8 @@ stdenv.mkDerivation rec {
     ./configure --prefix $out
     make all
     make install
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
index db372d5c24aa..3bcf67ffa0bb 100644
--- a/pkgs/by-name/al/alephone/package.nix
+++ b/pkgs/by-name/al/alephone/package.nix
@@ -141,10 +141,14 @@ stdenv.mkDerivation (finalAttrs: {
         dontBuild = true;
 
         installPhase = ''
+          runHook preInstall
+
           mkdir -p $out/bin $out/data/alephone $out/share/applications
           cp -a * $out/data/alephone
           makeWrapper ${finalAttrs.finalPackage}/bin/alephone $out/bin/alephone \
             --add-flags $out/data/alephone
+
+          runHook postInstall
         '';
       }
       // extraArgs
diff --git a/pkgs/by-name/ap/apache-directory-studio/package.nix b/pkgs/by-name/ap/apache-directory-studio/package.nix
index 8a51913a8ab8..5c41e6a584f1 100644
--- a/pkgs/by-name/ap/apache-directory-studio/package.nix
+++ b/pkgs/by-name/ap/apache-directory-studio/package.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     dest="$out/libexec/ApacheDirectoryStudio"
     mkdir -p "$dest"
     cp -r . "$dest"
@@ -78,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
         --run "mkdir -p /tmp/SWT-GDBusServer"
     mkdir -p $out/share/icons/hicolor/48x48/apps
     magick icon.xpm $out/share/icons/hicolor/48x48/apps/apache-directory-studio.png
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index 15f394062227..cc1bfd9ce612 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -108,6 +108,8 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     substituteInPlace avocode.desktop.in \
       --replace /path/to/avocode-dir/Avocode $out/bin/avocode \
       --replace /path/to/avocode-dir/avocode.png avocode
@@ -122,6 +124,8 @@ stdenv.mkDerivation rec {
     mkdir $out/bin
     ln -s $out/avocode $out/bin/avocode
     ln -s ${mozjpeg}/bin/cjpeg $out/resources/cjpeg
+
+    runHook postInstall
   '';
 
   postFixup = ''
diff --git a/pkgs/by-name/cy/cyberchef/package.nix b/pkgs/by-name/cy/cyberchef/package.nix
index dc35fe2b7ba9..9de3e0e07878 100644
--- a/pkgs/by-name/cy/cyberchef/package.nix
+++ b/pkgs/by-name/cy/cyberchef/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "$out/share/cyberchef"
     mkdir -p "$out/bin"
 
@@ -45,6 +47,8 @@ stdenv.mkDerivation {
     install -m 444 -D ${icon} $out/share/icons/hicolor/512x512/apps/cyberchef.png
 
     mkdir -p $out/share/applications/
+
+    runHook postInstall
   '';
 
   desktopItems = [
diff --git a/pkgs/by-name/du/duckmarines/package.nix b/pkgs/by-name/du/duckmarines/package.nix
index 758d0b404273..c9937922bb67 100644
--- a/pkgs/by-name/du/duckmarines/package.nix
+++ b/pkgs/by-name/du/duckmarines/package.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     mkdir -p $out/share/games/lovegames
 
@@ -72,6 +74,8 @@ stdenv.mkDerivation rec {
     makeWrapper ${lib.getExe love} $out/bin/duckmarines --add-flags $out/share/games/lovegames/duckmarines.love
 
     chmod +x $out/bin/duckmarines
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index dfb579d57b35..661a78e155ad 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -39,6 +39,8 @@ let
 
   inherit (lib) importJSON;
 
+  removePostInstallHook = builtins.replaceStrings [ "runHook postInstall" ] [ "" ];
+
   mods = args.mods or [ ];
 
   helpMsg =
@@ -187,12 +189,16 @@ let
     dontBuild = true;
 
     installPhase = ''
+      runHook preInstall
+
       mkdir -p $out/{bin,share/factorio}
       cp -a data $out/share/factorio
       cp -a bin/${tarDirectory}/factorio $out/bin/factorio
       patchelf \
         --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
         $out/bin/factorio
+
+      runHook postInstall
     '';
 
     passthru.updateScript = ./update.py;
@@ -261,7 +267,7 @@ let
         })
       ];
 
-      installPhase = base.installPhase + ''
+      installPhase = (removePostInstallHook base.installPhase) + ''
         wrapProgram $out/bin/factorio                                \
           --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib:$libPath \
           --run "$out/share/factorio/update-config.sh"               \
@@ -298,12 +304,16 @@ let
         mkdir -p $out/share/icons/hicolor/{64x64,128x128}/apps
         cp -a data/core/graphics/factorio-icon.png $out/share/icons/hicolor/64x64/apps/factorio.png
         cp -a data/core/graphics/factorio-icon@2x.png $out/share/icons/hicolor/128x128/apps/factorio.png
+
+        runHook postInstall
       '';
     };
     alpha = demo // {
 
-      installPhase = demo.installPhase + ''
+      installPhase = (removePostInstallHook demo.installPhase) + ''
         cp -a doc-html $out/share/factorio
+
+        runHook postInstall
       '';
     };
     expansion = alpha;
diff --git a/pkgs/by-name/ga/ganttproject-bin/package.nix b/pkgs/by-name/ga/ganttproject-bin/package.nix
index b97e8cadfdb9..404ca70c844d 100644
--- a/pkgs/by-name/ga/ganttproject-bin/package.nix
+++ b/pkgs/by-name/ga/ganttproject-bin/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     in
     # bash
     ''
+      runHook preInstall
+
       mkdir -pv "$out/share/ganttproject"
       cp -rv *  "$out/share/ganttproject"
 
@@ -57,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
         --prefix _JAVA_OPTIONS " " "${toString javaOptions}"
 
       mv -v "$out/share/ganttproject/ganttproject" "$out/bin"
+
+      runHook postInstall
     '';
 
   meta = {
diff --git a/pkgs/by-name/ge/geogebra/package.nix b/pkgs/by-name/ge/geogebra/package.nix
index 67e6fda68698..9f0a50fe0c63 100644
--- a/pkgs/by-name/ge/geogebra/package.nix
+++ b/pkgs/by-name/ge/geogebra/package.nix
@@ -89,6 +89,8 @@ let
     ];
 
     installPhase = ''
+      runHook preInstall
+
       install -D geogebra/* -t "$out/libexec/geogebra/"
 
       # The bundled jogl (required for 3D graphics) links to libxxf86vm, and loads libGL at runtime
@@ -107,6 +109,8 @@ let
 
       install -Dm644 "${srcIcon}" \
         "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
+
+      runHook postInstall
     '';
   };
 
diff --git a/pkgs/by-name/ge/geogebra6/package.nix b/pkgs/by-name/ge/geogebra6/package.nix
index 1b8fe4afc8b9..88136633dd0a 100644
--- a/pkgs/by-name/ge/geogebra6/package.nix
+++ b/pkgs/by-name/ge/geogebra6/package.nix
@@ -61,6 +61,8 @@ let
     '';
 
     installPhase = ''
+      runHook preInstall
+
       mkdir -p $out/libexec/geogebra/ $out/bin
       cp -r GeoGebra-linux-x64/{resources,locales} "$out/"
       makeWrapper ${lib.getBin electron}/bin/electron $out/bin/geogebra \
@@ -69,6 +71,8 @@ let
 
       install -Dm644 "${srcIcon}" \
         "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
+
+      runHook postInstall
     '';
   };
 
diff --git a/pkgs/by-name/gr/groove/package.nix b/pkgs/by-name/gr/groove/package.nix
index c118a6431479..b9ad1793c0cd 100644
--- a/pkgs/by-name/gr/groove/package.nix
+++ b/pkgs/by-name/gr/groove/package.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/groove
     cp -r bin lib $out/share/groove/
 
@@ -59,6 +61,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/icons/hicolor/{16x16,32x32}/apps
     icotool -x -i 1 -o $out/share/icons/hicolor/32x32/apps/groove.png groove-green-g.ico
     icotool -x -i 2 -o $out/share/icons/hicolor/16x16/apps/groove.png groove-green-g.ico
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
index f87f2603f36a..434d4359b971 100644
--- a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
+++ b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
@@ -19,15 +19,23 @@ stdenvNoCC.mkDerivation rec {
   nativeBuildInputs = [ isabelle ];
 
   buildPhase = ''
+    runHook preBuild
+
     export HOME=$TMP
     isabelle components -u $(pwd)
     isabelle scala_build
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     dir=$out/Isabelle${isabelle.version}/contrib/${pname}-${version}
     mkdir -p $dir
     cp -r * $dir/
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 0f43c9d58ce0..2082321100bc 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -305,6 +305,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     mv $TMP/$dirname $out
     cd $out/$dirname
@@ -313,6 +315,8 @@ stdenv.mkDerivation (finalAttrs: {
     # icon
     mkdir -p "$out/share/icons/hicolor/isabelle/apps"
     cp "$out/Isabelle${finalAttrs.version}/lib/icons/isabelle.xpm" "$out/share/icons/hicolor/isabelle/apps/"
+
+    runHook postInstall
   '';
 
   desktopItems = [
diff --git a/pkgs/by-name/jm/jmol/package.nix b/pkgs/by-name/jm/jmol/package.nix
index d3c0827d8fdb..56622767863d 100644
--- a/pkgs/by-name/jm/jmol/package.nix
+++ b/pkgs/by-name/jm/jmol/package.nix
@@ -30,12 +30,16 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "$out/share/jmol" "$out/bin"
 
     ${unzip}/bin/unzip jsmol.zip -d "$out/share/"
 
     cp *.jar jmol.sh "$out/share/jmol"
     cp jmol $out/bin
+
+    runHook postInstall
   '';
 
   desktopItems = [
diff --git a/pkgs/by-name/jp/jpexs/package.nix b/pkgs/by-name/jp/jpexs/package.nix
index fef157765c32..69f885abd704 100644
--- a/pkgs/by-name/jp/jpexs/package.nix
+++ b/pkgs/by-name/jp/jpexs/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper ${jdk8}/bin/java $out/bin/ffdec \
       --add-flags "-jar $out/share/ffdec/ffdec.jar"
+
+    runHook postInstall
   '';
 
   desktopItems = [
diff --git a/pkgs/by-name/ly/lyrebird/package.nix b/pkgs/by-name/ly/lyrebird/package.nix
index f02a3856be62..9a134b5b070e 100644
--- a/pkgs/by-name/ly/lyrebird/package.nix
+++ b/pkgs/by-name/ly/lyrebird/package.nix
@@ -68,9 +68,13 @@ python3Packages.buildPythonApplication rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/{bin,share/{applications,lyrebird}}
     cp -at $out/share/lyrebird/ app icon.png
     install -Dm755 app.py $out/bin/lyrebird
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/by-name/mr/mrrescue/package.nix b/pkgs/by-name/mr/mrrescue/package.nix
index 450534c011b3..a6bdebe541c5 100644
--- a/pkgs/by-name/mr/mrrescue/package.nix
+++ b/pkgs/by-name/mr/mrrescue/package.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     mkdir -p $out/share/games/lovegames
 
@@ -47,6 +49,8 @@ stdenv.mkDerivation {
     makeWrapper ${lib.getExe love} $out/bin/mrrescue --add-flags $out/share/games/lovegames/mrrescue.love
 
     chmod +x $out/bin/mrrescue
+
+    runHook postInstall
   '';
 
   desktopItems =
diff --git a/pkgs/by-name/op/open-ecard/package.nix b/pkgs/by-name/op/open-ecard/package.nix
index 6a5090b1f72c..a51cb187b31b 100644
--- a/pkgs/by-name/op/open-ecard/package.nix
+++ b/pkgs/by-name/op/open-ecard/package.nix
@@ -55,6 +55,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/java
     cp ${srcs.richclient} $out/share/java/richclient-${version}.jar
     cp ${srcs.cifs} $out/share/java/cifs-${version}.jar
@@ -67,6 +69,8 @@ stdenv.mkDerivation rec {
       --add-flags "-cp $out/share/java/cifs-${version}.jar" \
       --add-flags "-jar $out/share/java/richclient-${version}.jar" \
       --suffix LD_LIBRARY_PATH ':' ${lib.getLib pcsclite}/lib
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/by-name/po/popcorntime/package.nix b/pkgs/by-name/po/popcorntime/package.nix
index 838fb4775adb..9b672a570bcb 100644
--- a/pkgs/by-name/po/popcorntime/package.nix
+++ b/pkgs/by-name/po/popcorntime/package.nix
@@ -76,6 +76,8 @@ stdenv.mkDerivation rec {
 
   # Extract and copy executable in $out/bin
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/applications $out/bin $out/opt/bin $out/share/icons/hicolor/scalable/apps/
     # we can't unzip it in $out/lib, because nw.js will start with
     # an empty screen. Therefore it will be unzipped in a non-typical
@@ -85,6 +87,8 @@ stdenv.mkDerivation rec {
     ln -s $out/opt/popcorntime/Popcorn-Time $out/bin/popcorntime
 
     ln -s $out/opt/popcorntime/src/app/images/icon.png $out/share/icons/hicolor/scalable/apps/popcorntime.png
+
+    runHook postInstall
   '';
 
   # GSETTINGS_SCHEMAS_PATH is not set in installPhase
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index 2c684c12a1d9..4982720b6d41 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -92,6 +92,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     # Copy prebuilt app to $out
     mkdir "$out"
     cp -r * "$out"
@@ -126,6 +128,8 @@ stdenv.mkDerivation rec {
     # Install provided udev rules
     mkdir -p "$out/etc/udev/rules.d"
     cp Drivers/99-SaleaeLogic.rules "$out/etc/udev/rules.d/"
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/by-name/sa/samplebrain/package.nix b/pkgs/by-name/sa/samplebrain/package.nix
index 8dce97e1ac11..75648769798b 100644
--- a/pkgs/by-name/sa/samplebrain/package.nix
+++ b/pkgs/by-name/sa/samplebrain/package.nix
@@ -58,9 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp samplebrain $out/bin
     install -m 444 -D desktop/samplebrain.svg $out/share/icons/hicolor/scalable/apps/samplebrain.svg
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/by-name/st/styluslabs-write-bin/package.nix b/pkgs/by-name/st/styluslabs-write-bin/package.nix
index 312891aeb9d5..957729f83048 100644
--- a/pkgs/by-name/st/styluslabs-write-bin/package.nix
+++ b/pkgs/by-name/st/styluslabs-write-bin/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ copyDesktopItems ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp -R Write $out/
     # symlink the binary to bin/
@@ -32,6 +34,8 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/share/icons
     ln -s $out/Write/Write144x144.png $out/share/icons/write_stylus.png
+
+    runHook postInstall
   '';
 
   desktopItems = [
diff --git a/pkgs/by-name/sw/swingsane/package.nix b/pkgs/by-name/sw/swingsane/package.nix
index aaa03a25561b..ab7f1ac77763 100644
--- a/pkgs/by-name/sw/swingsane/package.nix
+++ b/pkgs/by-name/sw/swingsane/package.nix
@@ -34,7 +34,10 @@ stdenv.mkDerivation (finalAttrs: {
       '';
 
     in
+    # bash
     ''
+      runHook preInstall
+
       install -v -m 755    -d $out/share/java/swingsane/
       install -v -m 644 *.jar $out/share/java/swingsane/
 
@@ -43,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
 
       unzip -j swingsane-${finalAttrs.version}.jar "com/swingsane/images/*.png"
       install -v -D -m 644 swingsane_512x512.png $out/share/icons/hicolor/512x512/apps/swingsane.png
+
+      runHook postInstall
     '';
 
   desktopItems = [
diff --git a/pkgs/by-name/un/unigine-heaven/package.nix b/pkgs/by-name/un/unigine-heaven/package.nix
index 30e3f7248ccb..b41e9ede3338 100644
--- a/pkgs/by-name/un/unigine-heaven/package.nix
+++ b/pkgs/by-name/un/unigine-heaven/package.nix
@@ -38,6 +38,8 @@ stdenv.mkDerivation {
   };
 
   installPhase = ''
+    runHook preInstall
+
     sh $src --target $name
 
     mkdir -p $out/lib/unigine/heaven/bin
@@ -63,6 +65,8 @@ stdenv.mkDerivation {
         mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
         convert $out/lib/unigine/heaven/data/launcher/icon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/Heaven.png
     done
+
+    runHook postInstall
   '';
 
   desktopItems = [
diff --git a/pkgs/by-name/vi/visualvm/package.nix b/pkgs/by-name/vi/visualvm/package.nix
index 8e310917b1b3..eec9895f0a6f 100644
--- a/pkgs/by-name/vi/visualvm/package.nix
+++ b/pkgs/by-name/vi/visualvm/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     find . -type f -name "*.dll" -o -name "*.exe"  -delete;
 
     substituteInPlace etc/visualvm.conf \
@@ -43,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "/path/to/jdk" "${jdk.home}" \
 
     cp -r . $out
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/by-name/wa/wasabiwallet/package.nix b/pkgs/by-name/wa/wasabiwallet/package.nix
index e28a5241ae33..ebe5b0b948a1 100644
--- a/pkgs/by-name/wa/wasabiwallet/package.nix
+++ b/pkgs/by-name/wa/wasabiwallet/package.nix
@@ -63,6 +63,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/opt/${pname} $out/bin $out/share/applications
 
     # The weird path is an upstream packaging error and could be fixed in the upcoming release
@@ -73,6 +75,8 @@ stdenv.mkDerivation rec {
       makeWrapper "$out/opt/${pname}/$filename" "$out/bin/${pname}-$wrappedname" \
         --suffix "LD_LIBRARY_PATH" : "${lib.makeLibraryPath runtimeLibs}"
     done
+
+    runHook postInstall
   '';
 
   meta = {
diff --git a/pkgs/by-name/wo/worldofgoo/package.nix b/pkgs/by-name/wo/worldofgoo/package.nix
index f6e72e80382a..69ff1e5e2b9e 100644
--- a/pkgs/by-name/wo/worldofgoo/package.nix
+++ b/pkgs/by-name/wo/worldofgoo/package.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share/applications $out/share/icons/hicolor/256x256/apps
 
     install -t $out/bin -m755 data/${arch}/WorldOfGoo.bin.${arch}
@@ -74,6 +76,8 @@ stdenv.mkDerivation rec {
     cp data/noarch/game/gooicon.png $out/share/icons/hicolor/256x256/apps/2dboy-worldofgoo.png
 
     patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath $libPath $out/bin/WorldOfGoo.bin.${arch}
+
+    runHook postInstall
   '';
 
   dontStrip = true;
diff --git a/pkgs/by-name/xx/xxe-pe/package.nix b/pkgs/by-name/xx/xxe-pe/package.nix
index 0b61ee347805..3e149dbecea2 100644
--- a/pkgs/by-name/xx/xxe-pe/package.nix
+++ b/pkgs/by-name/xx/xxe-pe/package.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "${pkg_path}"
     mkdir -p "${pkg_path}" "$out/share/applications"
     cp -a * "${pkg_path}"
@@ -72,6 +74,8 @@ stdenv.mkDerivation rec {
       mkdir -pv "$out/share/icons/hicolor/$res/apps"
       mv "$f" "$out/share/icons/hicolor/$res/apps/xxe.png"
     done;
+
+    runHook postInstall
   '';
 
   postFixup = ''
diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index a5f362f17a6f..91283003f45f 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "${pkg_path}"
     mkdir -p "${pkg_path}" "$out/share/applications"
     cp -a * "${pkg_path}"
@@ -62,6 +64,8 @@ stdenv.mkDerivation rec {
       mkdir -pv "$out/share/icons/hicolor/$res/apps"
       mv "$f" "$out/share/icons/hicolor/$res/apps/ghidra.png"
     done;
+
+    runHook postInstall
   '';
 
   postFixup = ''
