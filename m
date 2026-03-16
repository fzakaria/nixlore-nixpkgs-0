From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] unigine-tropics: migrate to by-name, switch to multilib
Date: Mon, 16 Mar 2026 16:09:10 +0000
Message-ID: <500442.patch.357e0a3b7085@nixpkgs.nixlore.dev>
In-Reply-To: <500442@nixpkgs.nixlore.dev>
References: <500442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500442/commits/357e0a3b70853ce85fa8ee9ecb617ad07b5217b7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/unigine-tropics/default.nix      | 101 ------------------
 pkgs/by-name/un/unigine-tropics/package.nix   |  89 +++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 89 insertions(+), 103 deletions(-)
 delete mode 100644 pkgs/applications/graphics/unigine-tropics/default.nix
 create mode 100644 pkgs/by-name/un/unigine-tropics/package.nix

diff --git a/pkgs/applications/graphics/unigine-tropics/default.nix b/pkgs/applications/graphics/unigine-tropics/default.nix
deleted file mode 100644
index 67cea522ae00..000000000000
--- a/pkgs/applications/graphics/unigine-tropics/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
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
-}:
-let
-  version = "1.3";
-in
-stdenv.mkDerivation {
-  pname = "unigine-tropics";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://assets.unigine.com/d/Unigine_Tropics-${version}.run";
-    sha256 = "sha256-/eA1i42/PMcoBbUJIGS66j7QpZ13oPkOi1Y6Q27TikU=";
-  };
-
-  libPath = lib.makeLibraryPath [
-    libglvnd
-    openal
-    glibc
-  ];
-
-  installPhase = ''
-    bash $src --target $name
-
-    install -D -m 0755 $name/bin/libUnigine_x86.so $out/lib/unigine/tropics/bin/libUnigine_x86.so
-    install -D -m 0755 $name/bin/Tropics $out/lib/unigine/tropics/bin/Tropics
-    install -D -m 0755 $name/1024x768_windowed.sh $out/bin/Tropics
-
-    cp -R $name/data $out/lib/unigine/tropics
-
-    wrapProgram $out/bin/Tropics \
-      --prefix LD_LIBRARY_PATH : $libPath:$out/lib/unigine/tropics/bin \
-      --run "cd $out/lib/unigine/tropics"
-
-    convert -size 256x256 xc:Transparent -fill gradient:'dodgerblue-white' -stroke Transparent -draw "roundrectangle 0,0 256,256 50,50"  $name/icon.png
-    convert $name/icon.png -fill white -stroke white -draw "polygon  69.2564,84.1261 117.9,84.1261 117.9,206.56 138.1,206.56 138.1,84.1261 186.744,84.1261 186.744,65.9877 69.2564,65.9877 69.2564,84.1261" $name/icon.png
-
-    for RES in 16 24 32 48 64 128 256
-    do
-        mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
-        convert $name/icon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/Tropics.png
-    done
-    convert $name/icon.png -resize 128x128 $out/share/icons/Tropics.png
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "Tropics";
-      exec = "Tropics";
-      genericName = "A GPU Stress test tool from the UNIGINE";
-      icon = "Tropics";
-      desktopName = "Tropics Benchmark";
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
-    homepage = "https://benchmark.unigine.com/tropics";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = [ ];
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    mainProgram = "Tropics";
-  };
-}
diff --git a/pkgs/by-name/un/unigine-tropics/package.nix b/pkgs/by-name/un/unigine-tropics/package.nix
new file mode 100644
index 000000000000..589d8b0e989c
--- /dev/null
+++ b/pkgs/by-name/un/unigine-tropics/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  fetchurl,
+  pkgsi686Linux,
+}:
+let
+  version = "1.3";
+in
+pkgsi686Linux.stdenv.mkDerivation {
+  pname = "unigine-tropics";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://assets.unigine.com/d/Unigine_Tropics-${version}.run";
+    sha256 = "sha256-/eA1i42/PMcoBbUJIGS66j7QpZ13oPkOi1Y6Q27TikU=";
+  };
+
+  libPath = lib.makeLibraryPath [
+    pkgsi686Linux.libglvnd
+    pkgsi686Linux.openal
+    pkgsi686Linux.glibc
+  ];
+
+  installPhase = ''
+    bash $src --target $name
+
+    install -D -m 0755 $name/bin/libUnigine_x86.so $out/lib/unigine/tropics/bin/libUnigine_x86.so
+    install -D -m 0755 $name/bin/Tropics $out/lib/unigine/tropics/bin/Tropics
+    install -D -m 0755 $name/1024x768_windowed.sh $out/bin/Tropics
+
+    cp -R $name/data $out/lib/unigine/tropics
+
+    wrapProgram $out/bin/Tropics \
+      --prefix LD_LIBRARY_PATH : $libPath:$out/lib/unigine/tropics/bin \
+      --run "cd $out/lib/unigine/tropics"
+
+    convert -size 256x256 xc:Transparent -fill gradient:'dodgerblue-white' -stroke Transparent -draw "roundrectangle 0,0 256,256 50,50"  $name/icon.png
+    convert $name/icon.png -fill white -stroke white -draw "polygon  69.2564,84.1261 117.9,84.1261 117.9,206.56 138.1,206.56 138.1,84.1261 186.744,84.1261 186.744,65.9877 69.2564,65.9877 69.2564,84.1261" $name/icon.png
+
+    for RES in 16 24 32 48 64 128 256
+    do
+        mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
+        convert $name/icon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/Tropics.png
+    done
+    convert $name/icon.png -resize 128x128 $out/share/icons/Tropics.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (pkgsi686Linux.makeDesktopItem {
+      name = "Tropics";
+      exec = "Tropics";
+      genericName = "A GPU Stress test tool from the UNIGINE";
+      icon = "Tropics";
+      desktopName = "Tropics Benchmark";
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
+    homepage = "https://benchmark.unigine.com/tropics";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = [ ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    mainProgram = "Tropics";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97c27a7fd487..df64e11b009c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9427,8 +9427,6 @@ with pkgs;
     }
   );
 
-  unigine-tropics = pkgsi686Linux.callPackage ../applications/graphics/unigine-tropics { };
-
   unigine-sanctuary = pkgsi686Linux.callPackage ../applications/graphics/unigine-sanctuary { };
 
   uuagc = haskell.lib.compose.justStaticExecutables haskellPackages.uuagc;
