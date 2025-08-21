From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/40] geogebra6: move to by-name
Date: Thu, 21 Aug 2025 16:51:32 +0000
Message-ID: <435614.patch.826df19a28ca@nixpkgs.nixlore.dev>
In-Reply-To: <435614@nixpkgs.nixlore.dev>
References: <435614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435614/commits/826df19a28ca8a46416ebbfeafbe74748aec14e9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/geogebra/geogebra6.nix       | 100 ------------------
 pkgs/by-name/ge/geogebra6/package.nix         | 100 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   1 -
 3 files changed, 100 insertions(+), 101 deletions(-)
 delete mode 100644 pkgs/applications/science/math/geogebra/geogebra6.nix
 create mode 100644 pkgs/by-name/ge/geogebra6/package.nix

diff --git a/pkgs/applications/science/math/geogebra/geogebra6.nix b/pkgs/applications/science/math/geogebra/geogebra6.nix
deleted file mode 100644
index 3f9b349401b1..000000000000
--- a/pkgs/applications/science/math/geogebra/geogebra6.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  stdenv,
-  unzip,
-  fetchurl,
-  electron,
-  makeWrapper,
-  geogebra,
-}:
-let
-  pname = "geogebra";
-  version = "6-0-794-0";
-
-  srcIcon = geogebra.srcIcon;
-  desktopItem = geogebra.desktopItem;
-
-  meta = with lib; {
-    description = "Dynamic mathematics software with graphics, algebra and spreadsheets";
-    longDescription = ''
-      Dynamic mathematics software for all levels of education that brings
-      together geometry, algebra, spreadsheets, graphing, statistics and
-      calculus in one easy-to-use package.
-    '';
-    homepage = "https://www.geogebra.org/";
-    maintainers = with maintainers; [
-      voidless
-      sikmir
-    ];
-    license = licenses.geogebra;
-    sourceProvenance = with sourceTypes; [
-      binaryBytecode
-      binaryNativeCode # some jars include native binaries
-    ];
-    platforms = with platforms; linux ++ darwin;
-    hydraPlatforms = [ ];
-  };
-
-  linuxPkg = stdenv.mkDerivation {
-    inherit pname version meta;
-
-    src = fetchurl {
-      urls = [
-        "https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
-        "https://web.archive.org/web/20230824011801/https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
-      ];
-      hash = "sha256-sNCq1Xcx/Y5r+SIRiqQYcG9dVsfIC2Ef5KJf+tgfxC8=";
-    };
-
-    dontConfigure = true;
-    dontBuild = true;
-
-    nativeBuildInputs = [
-      unzip
-      makeWrapper
-    ];
-
-    unpackPhase = ''
-      unzip $src
-    '';
-
-    installPhase = ''
-      mkdir -p $out/libexec/geogebra/ $out/bin
-      cp -r GeoGebra-linux-x64/{resources,locales} "$out/"
-      makeWrapper ${lib.getBin electron}/bin/electron $out/bin/geogebra \
-        --add-flags "$out/resources/app" \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-      install -Dm644 "${desktopItem}/share/applications/"* \
-        -t $out/share/applications/
-
-      install -Dm644 "${srcIcon}" \
-        "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
-    '';
-  };
-
-  darwinPkg = stdenv.mkDerivation {
-    inherit pname version;
-
-    src = fetchurl {
-      urls = [
-        "https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
-        "https://web.archive.org/web/20230824012900/https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
-      ];
-      hash = "sha256-CrSoKAjXiejfJHyv8wIpcRr2d8u/50HnatiDm1CdnGQ=";
-    };
-
-    dontUnpack = true;
-
-    nativeBuildInputs = [ unzip ];
-
-    installPhase = ''
-      install -dm755 $out/Applications
-      unzip $src -d $out/Applications
-    '';
-
-    meta = meta // {
-      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    };
-  };
-in
-if stdenv.hostPlatform.isDarwin then darwinPkg else linuxPkg
diff --git a/pkgs/by-name/ge/geogebra6/package.nix b/pkgs/by-name/ge/geogebra6/package.nix
new file mode 100644
index 000000000000..3f9b349401b1
--- /dev/null
+++ b/pkgs/by-name/ge/geogebra6/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  unzip,
+  fetchurl,
+  electron,
+  makeWrapper,
+  geogebra,
+}:
+let
+  pname = "geogebra";
+  version = "6-0-794-0";
+
+  srcIcon = geogebra.srcIcon;
+  desktopItem = geogebra.desktopItem;
+
+  meta = with lib; {
+    description = "Dynamic mathematics software with graphics, algebra and spreadsheets";
+    longDescription = ''
+      Dynamic mathematics software for all levels of education that brings
+      together geometry, algebra, spreadsheets, graphing, statistics and
+      calculus in one easy-to-use package.
+    '';
+    homepage = "https://www.geogebra.org/";
+    maintainers = with maintainers; [
+      voidless
+      sikmir
+    ];
+    license = licenses.geogebra;
+    sourceProvenance = with sourceTypes; [
+      binaryBytecode
+      binaryNativeCode # some jars include native binaries
+    ];
+    platforms = with platforms; linux ++ darwin;
+    hydraPlatforms = [ ];
+  };
+
+  linuxPkg = stdenv.mkDerivation {
+    inherit pname version meta;
+
+    src = fetchurl {
+      urls = [
+        "https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
+        "https://web.archive.org/web/20230824011801/https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
+      ];
+      hash = "sha256-sNCq1Xcx/Y5r+SIRiqQYcG9dVsfIC2Ef5KJf+tgfxC8=";
+    };
+
+    dontConfigure = true;
+    dontBuild = true;
+
+    nativeBuildInputs = [
+      unzip
+      makeWrapper
+    ];
+
+    unpackPhase = ''
+      unzip $src
+    '';
+
+    installPhase = ''
+      mkdir -p $out/libexec/geogebra/ $out/bin
+      cp -r GeoGebra-linux-x64/{resources,locales} "$out/"
+      makeWrapper ${lib.getBin electron}/bin/electron $out/bin/geogebra \
+        --add-flags "$out/resources/app" \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+      install -Dm644 "${desktopItem}/share/applications/"* \
+        -t $out/share/applications/
+
+      install -Dm644 "${srcIcon}" \
+        "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
+    '';
+  };
+
+  darwinPkg = stdenv.mkDerivation {
+    inherit pname version;
+
+    src = fetchurl {
+      urls = [
+        "https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
+        "https://web.archive.org/web/20230824012900/https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
+      ];
+      hash = "sha256-CrSoKAjXiejfJHyv8wIpcRr2d8u/50HnatiDm1CdnGQ=";
+    };
+
+    dontUnpack = true;
+
+    nativeBuildInputs = [ unzip ];
+
+    installPhase = ''
+      install -dm755 $out/Applications
+      unzip $src -d $out/Applications
+    '';
+
+    meta = meta // {
+      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    };
+  };
+in
+if stdenv.hostPlatform.isDarwin then darwinPkg else linuxPkg
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8fc02fac437..657de53fc7fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15207,7 +15207,6 @@ with pkgs;
   gap-full = lowPrio (gap.override { packageSet = "full"; });
 
   geogebra = callPackage ../applications/science/math/geogebra { };
-  geogebra6 = callPackage ../applications/science/math/geogebra/geogebra6.nix { };
 
   maxima = callPackage ../applications/science/math/maxima {
     lisp-compiler = sbcl;
