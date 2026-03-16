From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] unigine-sanctuary: migrate to by-name, use multilib
Date: Mon, 16 Mar 2026 16:09:12 +0000
Message-ID: <500442.patch.22b4cf6ee598@nixpkgs.nixlore.dev>
In-Reply-To: <500442@nixpkgs.nixlore.dev>
References: <500442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500442/commits/22b4cf6ee598b3d44374b2d812d37eee5ab3220c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/unigine-sanctuary/default.nix    | 103 ------------------
 pkgs/by-name/un/unigine-sanctuary/package.nix |  91 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 91 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/applications/graphics/unigine-sanctuary/default.nix
 create mode 100644 pkgs/by-name/un/unigine-sanctuary/package.nix

diff --git a/pkgs/applications/graphics/unigine-sanctuary/default.nix b/pkgs/applications/graphics/unigine-sanctuary/default.nix
deleted file mode 100644
index 503cbdd28cfa..000000000000
--- a/pkgs/applications/graphics/unigine-sanctuary/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  autoPatchelfHook,
-  libx11,
-  libxext,
-  libxrandr,
-  libxinerama,
-  libglvnd,
-  openal,
-  glibc,
-  makeDesktopItem,
-  copyDesktopItems,
-  imagemagick,
-  liberation_ttf,
-}:
-stdenv.mkDerivation rec {
-  pname = "unigine-sanctuary";
-  version = "2.3";
-
-  src = fetchurl {
-    url = "https://assets.unigine.com/d/Unigine_Sanctuary-${version}.run";
-    sha256 = "sha256-KKi70ctkEm+tx0kjBMWVKMLDrJ1TsPH+CKLDMXA6OdU=";
-  };
-
-  libPath = lib.makeLibraryPath [
-    libglvnd
-    openal
-    glibc
-  ];
-
-  installPhase = ''
-    bash $src --target ${pname}-${version}
-
-    install -D -m 0755 ${pname}-${version}/bin/libUnigine_x86.so $out/lib/unigine/sanctuary/bin/libUnigine_x86.so
-    install -D -m 0755 ${pname}-${version}/bin/Sanctuary $out/lib/unigine/sanctuary/bin/Sanctuary
-    install -D -m 0755 ${pname}-${version}/1024x768_windowed.sh $out/bin/Sanctuary
-
-    cp -R ${pname}-${version}/data $out/lib/unigine/sanctuary
-
-    wrapProgram $out/bin/Sanctuary \
-      --prefix LD_LIBRARY_PATH : ${libPath}:$out/lib/unigine/sanctuary/bin \
-      --run "cd $out/lib/unigine/sanctuary"
-
-    convert -size 256x256 xc:Transparent -define gradient:center="128,128" -define gradient:vector="128,128 128,128" \
-      -define gradient:radii="128,128" -fill radial-gradient:'rgb(164,0,0)-rgb(67,1,3)' \
-      -draw "roundRectangle 0,0 256,256 50,50" ${pname}-${version}/icon.png
-    convert ${pname}-${version}/icon.png -size 181.991x181.991 -font ${liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf \
-      -pointsize 181.991 -define gradient:center="128,128" -define gradient:vector="128,128 128,128" \
-      -define gradient:radii="46.6974,46.6974" -fill radial-gradient:'rgb(249,197,46)-rgb(218,144,31)' \
-      -stroke none -strokewidth 4.54977 -draw 'text 69.3061,194.247 "S"' ${pname}-${version}/icon.png
-
-    for RES in 16 24 32 48 64 128 256; do
-      mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
-      convert ${pname}-${version}/icon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/Sanctuary.png
-    done
-    convert ${pname}-${version}/icon.png -resize 128x128 $out/share/icons/Sanctuary.png
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "Sanctuary";
-      exec = "Sanctuary";
-      genericName = "A GPU Stress test tool from the UNIGINE";
-      icon = "Sanctuary";
-      desktopName = "Sanctuary Benchmark";
-    })
-  ];
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-    imagemagick
-    copyDesktopItems
-  ];
-
-  buildInputs = [
-    stdenv.cc.cc
-    libx11
-    libxext
-    libxrandr
-    libxinerama
-  ];
-
-  dontUnpack = true;
-
-  meta = {
-    description = "Unigine Heaven GPU benchmarking tool";
-    homepage = "https://benchmark.unigine.com/sanctuary";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = [ ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    mainProgram = "Sanctuary";
-  };
-}
diff --git a/pkgs/by-name/un/unigine-sanctuary/package.nix b/pkgs/by-name/un/unigine-sanctuary/package.nix
new file mode 100644
index 000000000000..ce3eaecef54a
--- /dev/null
+++ b/pkgs/by-name/un/unigine-sanctuary/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  fetchurl,
+  pkgsi686Linux,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation rec {
+  pname = "unigine-sanctuary";
+  version = "2.3";
+
+  src = fetchurl {
+    url = "https://assets.unigine.com/d/Unigine_Sanctuary-${version}.run";
+    sha256 = "sha256-KKi70ctkEm+tx0kjBMWVKMLDrJ1TsPH+CKLDMXA6OdU=";
+  };
+
+  libPath = lib.makeLibraryPath [
+    pkgsi686Linux.libglvnd
+    pkgsi686Linux.openal
+    pkgsi686Linux.glibc
+  ];
+
+  installPhase = ''
+    bash $src --target ${pname}-${version}
+
+    install -D -m 0755 ${pname}-${version}/bin/libUnigine_x86.so $out/lib/unigine/sanctuary/bin/libUnigine_x86.so
+    install -D -m 0755 ${pname}-${version}/bin/Sanctuary $out/lib/unigine/sanctuary/bin/Sanctuary
+    install -D -m 0755 ${pname}-${version}/1024x768_windowed.sh $out/bin/Sanctuary
+
+    cp -R ${pname}-${version}/data $out/lib/unigine/sanctuary
+
+    wrapProgram $out/bin/Sanctuary \
+      --prefix LD_LIBRARY_PATH : ${libPath}:$out/lib/unigine/sanctuary/bin \
+      --run "cd $out/lib/unigine/sanctuary"
+
+    convert -size 256x256 xc:Transparent -define gradient:center="128,128" -define gradient:vector="128,128 128,128" \
+      -define gradient:radii="128,128" -fill radial-gradient:'rgb(164,0,0)-rgb(67,1,3)' \
+      -draw "roundRectangle 0,0 256,256 50,50" ${pname}-${version}/icon.png
+    convert ${pname}-${version}/icon.png -size 181.991x181.991 -font ${pkgsi686Linux.liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf \
+      -pointsize 181.991 -define gradient:center="128,128" -define gradient:vector="128,128 128,128" \
+      -define gradient:radii="46.6974,46.6974" -fill radial-gradient:'rgb(249,197,46)-rgb(218,144,31)' \
+      -stroke none -strokewidth 4.54977 -draw 'text 69.3061,194.247 "S"' ${pname}-${version}/icon.png
+
+    for RES in 16 24 32 48 64 128 256; do
+      mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
+      convert ${pname}-${version}/icon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/Sanctuary.png
+    done
+    convert ${pname}-${version}/icon.png -resize 128x128 $out/share/icons/Sanctuary.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (pkgsi686Linux.makeDesktopItem {
+      name = "Sanctuary";
+      exec = "Sanctuary";
+      genericName = "A GPU Stress test tool from the UNIGINE";
+      icon = "Sanctuary";
+      desktopName = "Sanctuary Benchmark";
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkgsi686Linux.autoPatchelfHook
+    pkgsi686Linux.makeWrapper
+    pkgsi686Linux.imagemagick
+    pkgsi686Linux.copyDesktopItems
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.stdenv.cc.cc
+    pkgsi686Linux.libx11
+    pkgsi686Linux.libxext
+    pkgsi686Linux.libxrandr
+    pkgsi686Linux.libxinerama
+  ];
+
+  dontUnpack = true;
+
+  meta = {
+    description = "Unigine Heaven GPU benchmarking tool";
+    homepage = "https://benchmark.unigine.com/sanctuary";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = [ ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    mainProgram = "Sanctuary";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df64e11b009c..8a52884dc26c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9427,8 +9427,6 @@ with pkgs;
     }
   );
 
-  unigine-sanctuary = pkgsi686Linux.callPackage ../applications/graphics/unigine-sanctuary { };
-
   uuagc = haskell.lib.compose.justStaticExecutables haskellPackages.uuagc;
 
   vim = vimUtils.makeCustomizable (
