From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xonotic: refactor packaging and support Darwin
Date: Tue, 19 May 2026 00:36:24 +0000
Message-ID: <521771.patch.301c569e699a@nixpkgs.nixlore.dev>
In-Reply-To: <521771@nixpkgs.nixlore.dev>
References: <521771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521771/commits/301c569e699ae9b39dc7922eb87f1125727bfe7f
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xonotic: refactor packaging and support Darwin

Build Xonotic from the by-name package with its packaged DarkPlaces engine and d0-blind-id dependency. Include the C23 build patch and Darwin support.

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/xo/xonotic/package.nix         | 156 +++++++++++
 pkgs/games/xonotic/default.nix              | 273 --------------------
 pkgs/games/xonotic/fix-build-with-c23.patch |  43 ---
 pkgs/top-level/all-packages.nix             |  27 +-
 4 files changed, 165 insertions(+), 334 deletions(-)
 create mode 100644 pkgs/by-name/xo/xonotic/package.nix
 delete mode 100644 pkgs/games/xonotic/default.nix
 delete mode 100644 pkgs/games/xonotic/fix-build-with-c23.patch

diff --git a/pkgs/by-name/xo/xonotic/package.nix b/pkgs/by-name/xo/xonotic/package.nix
new file mode 100644
index 000000000000..5b8832fa9a5e
--- /dev/null
+++ b/pkgs/by-name/xo/xonotic/package.nix
@@ -0,0 +1,156 @@
+{
+  lib,
+  stdenv,
+  # sources
+  fetchFromGitLab,
+  fetchzip,
+  # packaging
+  copyDesktopItems,
+  makeBinaryWrapper,
+  makeDesktopItem,
+  # engine
+  xonotic-darkplaces,
+
+  withSDL ? true,
+  withGLX ? false,
+  withDedicated ? true,
+}:
+
+assert lib.assertMsg (
+  withSDL || withGLX || withDedicated
+) "xonotic: at least one of withSDL, withGLX or withDedicated needs to be enabled";
+
+let
+  inherit (stdenv.hostPlatform) isLinux isDarwin;
+
+  version = "0.8.6";
+
+  graphical = withSDL || withGLX;
+
+  engines =
+    lib.optional withSDL "sdl" ++ lib.optional withGLX "glx" ++ lib.optional withDedicated "dedicated";
+
+  # The default SDL build keeps the canonical name.
+  variant =
+    let
+      engine = lib.head engines;
+    in
+    if engine == "sdl" then "" else "-${engine}";
+
+  mainSrc = fetchFromGitLab {
+    domain = "gitlab.com";
+    owner = "xonotic";
+    repo = "xonotic";
+    tag = "xonotic-v${version}";
+    hash = "sha256-V4x30GaTRM7GbYtg+oJdPNSrtnxYc3dH/bBcv4ZYkys=";
+  };
+
+  data = fetchzip {
+    name = "xonotic-data-${version}";
+    url = "https://dl.xonotic.org/xonotic-${version}.zip";
+    hash = "sha256-Lhjpyk7idmfQAVn4YUb7diGyyKZQBfwNXxk2zMOqiZQ=";
+    postFetch = ''
+      cd $out
+      shopt -s extglob
+      rm -rf !(data|key_0.d0pk)
+    '';
+    meta = {
+      description = "Game data for Xonotic";
+      license = lib.licenses.gpl2Plus;
+      hydraPlatforms = lib.platforms.none;
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "xonotic${variant}";
+  inherit version;
+
+  src = mainSrc;
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals (isLinux && graphical) [ copyDesktopItems ];
+
+  desktopItems = lib.optionals (isLinux && graphical) [
+    (makeDesktopItem {
+      name = "xonotic";
+      exec = "xonotic";
+      comment = finalAttrs.meta.description;
+      desktopName = "Xonotic";
+      categories = [
+        "Game"
+        "Shooter"
+      ];
+      icon = "xonotic";
+      startupNotify = false;
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 misc/logos/xonotic_icon.svg \
+      $out/share/icons/hicolor/scalable/apps/xonotic.svg
+
+    pushd misc/logos/icons_png
+      for img in *.png; do
+        size=''${img#xonotic_}
+        size=''${size%.png}
+        install -Dm644 "$img" \
+          "$out/share/icons/hicolor/''${size}x''${size}/apps/xonotic.png"
+      done
+    popd
+  ''
+  + lib.concatMapStringsSep "\n" (engine: ''
+    install -Dm755 ${lib.getExe' xonotic-darkplaces "darkplaces-${engine}"} "$out/bin/xonotic-${engine}"
+  '') engines
+  + lib.optionalString graphical ''
+    ln -s xonotic-${if withSDL then "sdl" else "glx"} "$out/bin/xonotic"
+  ''
+  + lib.optionalString (isDarwin && withSDL) ''
+    install -Dm644 misc/buildfiles/osx/Xonotic.app/Contents/Info.plist \
+      "$out/Applications/Xonotic.app/Contents/Info.plist"
+    install -Dm644 misc/buildfiles/osx/Xonotic.app/Contents/Resources/Xonotic.icns \
+      "$out/Applications/Xonotic.app/Contents/Resources/Xonotic.icns"
+    makeBinaryWrapper "$out/bin/xonotic-sdl" \
+      "$out/Applications/Xonotic.app/Contents/MacOS/xonotic-osx-sdl"
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for bin in ${lib.escapeShellArgs (map (engine: "xonotic-${engine}") engines)}; do
+      wrapProgram "$out/bin/$bin" --add-flags "-basedir ${data}"
+    done
+  '';
+
+  passthru = {
+    inherit data;
+  };
+
+  meta = {
+    description = "Free fast-paced first-person shooter";
+    longDescription = ''
+      Xonotic is a free, fast-paced first-person shooter that works on
+      Windows, macOS and Linux. The project is geared towards providing
+      addictive arena shooter gameplay which is all spawned and driven
+      by the community itself. Xonotic is a direct successor of the
+      Nexuiz project with years of development between them, and it
+      aims to become the best possible open-source FPS of its kind.
+    '';
+    homepage = "https://www.xonotic.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      zalakain
+      philocalyst
+    ];
+    platforms = if withGLX then lib.platforms.linux else lib.platforms.linux ++ lib.platforms.darwin;
+    hydraPlatforms = lib.platforms.none;
+    mainProgram = "xonotic${variant}";
+  };
+})
diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
deleted file mode 100644
index 82f8120be1e1..000000000000
--- a/pkgs/games/xonotic/default.nix
+++ /dev/null
@@ -1,273 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchzip,
-  makeWrapper,
-  runCommand,
-  makeDesktopItem,
-  xonotic-data,
-  copyDesktopItems,
-  # required for both
-  unzip,
-  libjpeg,
-  zlib,
-  libvorbis,
-  curl,
-  freetype,
-  libpng,
-  libtheora,
-  libx11,
-  # glx
-  libGLU,
-  libGL,
-  libxpm,
-  libxext,
-  libxxf86vm,
-  alsa-lib,
-  # sdl
-  SDL2,
-  # blind
-  gmp,
-
-  withSDL ? true,
-  withGLX ? false,
-  withDedicated ? true,
-}:
-
-let
-  pname = "xonotic";
-  version = "0.8.6";
-  variant =
-    if withSDL && withGLX then
-      ""
-    else if withSDL then
-      "-sdl"
-    else if withGLX then
-      "-glx"
-    else if withDedicated then
-      "-dedicated"
-    else
-      "-what-even-am-i";
-
-  meta = {
-    description = "Free fast-paced first-person shooter";
-    longDescription = ''
-      Xonotic is a free, fast-paced first-person shooter that works on
-      Windows, macOS and Linux. The project is geared towards providing
-      addictive arena shooter gameplay which is all spawned and driven
-      by the community itself. Xonotic is a direct successor of the
-      Nexuiz project with years of development between them, and it
-      aims to become the best possible open-source FPS of its kind.
-    '';
-    homepage = "https://www.xonotic.org/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      zalakain
-    ];
-    platforms = lib.platforms.linux;
-  };
-
-  desktopItem = makeDesktopItem {
-    name = "xonotic";
-    exec = "xonotic";
-    comment = meta.description;
-    desktopName = "Xonotic";
-    categories = [
-      "Game"
-      "Shooter"
-    ];
-    icon = "xonotic";
-    startupNotify = false;
-  };
-
-  xonotic-unwrapped = stdenv.mkDerivation rec {
-    pname = "xonotic${variant}-unwrapped";
-    inherit version;
-
-    src = fetchurl {
-      url = "https://dl.xonotic.org/xonotic-${version}-source.zip";
-      hash = "sha256-i5KseBz/SuicEhoj6s197AWiqr7azMI6GdGglYtAEqg=";
-    };
-
-    patches = [ ./fix-build-with-c23.patch ];
-
-    nativeBuildInputs = [ unzip ];
-    buildInputs = [
-      libjpeg
-      zlib
-      libvorbis
-      curl
-      gmp
-      libx11
-    ]
-    ++ lib.optionals withGLX [
-      libGLU
-      libGL
-      libxpm
-      libxext
-      libxxf86vm
-      alsa-lib
-    ]
-    ++ lib.optionals withSDL [ SDL2 ];
-
-    sourceRoot = "Xonotic/source/darkplaces";
-
-    # "debug", "release", "profile"
-    target = "release";
-
-    dontStrip = target != "release";
-
-    postConfigure = ''
-      pushd ../d0_blind_id
-      ./configure $configureFlags
-      popd
-    '';
-
-    buildPhase =
-      (
-        lib.optionalString withDedicated ''
-          make -j $NIX_BUILD_CORES sv-${target}
-        ''
-        + lib.optionalString withGLX ''
-          make -j $NIX_BUILD_CORES cl-${target}
-        ''
-        + lib.optionalString withSDL ''
-          make -j $NIX_BUILD_CORES sdl-${target}
-        ''
-      )
-      + ''
-        pushd ../d0_blind_id
-        make -j $NIX_BUILD_CORES
-        popd
-      '';
-
-    enableParallelBuilding = true;
-
-    installPhase =
-      (
-        ''
-          install -Dm644 ../../misc/logos/xonotic_icon.svg \
-            $out/share/icons/hicolor/scalable/apps/xonotic.svg
-          pushd ../../misc/logos/icons_png
-          for img in *.png; do
-            size=''${img#xonotic_}
-            size=''${size%.png}
-            dimensions="''${size}x''${size}"
-            install -Dm644 $img \
-              $out/share/icons/hicolor/$dimensions/apps/xonotic.png
-          done
-          popd
-        ''
-        + lib.optionalString withDedicated ''
-          install -Dm755 darkplaces-dedicated "$out/bin/xonotic-dedicated"
-        ''
-        + lib.optionalString withGLX ''
-          install -Dm755 darkplaces-glx "$out/bin/xonotic-glx"
-        ''
-        + lib.optionalString withSDL ''
-          install -Dm755 darkplaces-sdl "$out/bin/xonotic-sdl"
-        ''
-      )
-      + ''
-        pushd ../d0_blind_id
-        make install
-        popd
-      '';
-
-    # Xonotic needs to find libcurl.so at runtime for map downloads
-    dontPatchELF = true;
-    postFixup =
-      lib.optionalString withDedicated ''
-        patchelf --add-needed ${curl.out}/lib/libcurl.so $out/bin/xonotic-dedicated
-      ''
-      + lib.optionalString withGLX ''
-        patchelf \
-            --add-needed ${curl.out}/lib/libcurl.so \
-            --add-needed ${libvorbis}/lib/libvorbisfile.so \
-            --add-needed ${libvorbis}/lib/libvorbisenc.so \
-            --add-needed ${libvorbis}/lib/libvorbis.so \
-            --add-needed ${libGL.out}/lib/libGL.so \
-            --add-needed ${freetype}/lib/libfreetype.so \
-            --add-needed ${libpng}/lib/libpng.so \
-            --add-needed ${libtheora}/lib/libtheora.so \
-            $out/bin/xonotic-glx
-      ''
-      + lib.optionalString withSDL ''
-        patchelf \
-            --add-needed ${curl.out}/lib/libcurl.so \
-            --add-needed ${libvorbis}/lib/libvorbisfile.so \
-            --add-needed ${libvorbis}/lib/libvorbisenc.so \
-            --add-needed ${libvorbis}/lib/libvorbis.so \
-            --add-needed ${freetype}/lib/libfreetype.so \
-            --add-needed ${libpng}/lib/libpng.so \
-            --add-needed ${libtheora}/lib/libtheora.so \
-            $out/bin/xonotic-sdl
-      '';
-    meta.platforms = lib.platforms.linux;
-    meta.mainProgram = "xonotic-${
-      if withSDL then
-        "sdl"
-      else if withGLX then
-        "glx"
-      else
-        "dedicated"
-    }";
-  };
-
-in
-rec {
-  xonotic-data = fetchzip {
-    name = "xonotic-data";
-    url = "https://dl.xonotic.org/xonotic-${version}.zip";
-    hash = "sha256-Lhjpyk7idmfQAVn4YUb7diGyyKZQBfwNXxk2zMOqiZQ=";
-    postFetch = ''
-      cd $out
-      rm -rf $(ls | grep -v "^data$" | grep -v "^key_0.d0pk$")
-    '';
-    meta.hydraPlatforms = [ ];
-    inherit version pname;
-  };
-
-  xonotic =
-    runCommand "xonotic${variant}-${version}"
-      {
-        inherit xonotic-unwrapped version;
-        pname = "${pname}${variant}";
-        nativeBuildInputs = [
-          makeWrapper
-          copyDesktopItems
-        ];
-        desktopItems = [ desktopItem ];
-        meta = meta // {
-          hydraPlatforms = [ ];
-          mainProgram = if withSDL || withGLX then "xonotic" else "xonotic-dedicated";
-        };
-      }
-      (
-        ''
-          mkdir -p $out/bin
-        ''
-        + lib.optionalString withDedicated ''
-          ln -s ${xonotic-unwrapped}/bin/xonotic-dedicated $out/bin/
-        ''
-        + lib.optionalString withGLX ''
-          ln -s ${xonotic-unwrapped}/bin/xonotic-glx $out/bin/xonotic-glx
-          ln -s $out/bin/xonotic-glx $out/bin/xonotic
-        ''
-        + lib.optionalString withSDL ''
-          ln -s ${xonotic-unwrapped}/bin/xonotic-sdl $out/bin/xonotic-sdl
-          ln -sf $out/bin/xonotic-sdl $out/bin/xonotic
-        ''
-        + lib.optionalString (withSDL || withGLX) ''
-          mkdir -p $out/share
-          ln -s ${xonotic-unwrapped}/share/icons $out/share/icons
-          copyDesktopItems
-        ''
-        + ''
-          for binary in $out/bin/xonotic-*; do
-            wrapProgram $binary --add-flags "-basedir ${xonotic-data}" --prefix LD_LIBRARY_PATH : "${xonotic-unwrapped}/lib"
-          done
-        ''
-      );
-}
diff --git a/pkgs/games/xonotic/fix-build-with-c23.patch b/pkgs/games/xonotic/fix-build-with-c23.patch
deleted file mode 100644
index ce540aa92f5a..000000000000
--- a/pkgs/games/xonotic/fix-build-with-c23.patch
+++ /dev/null
@@ -1,43 +0,0 @@
----
- dpsoftrast.c | 4 ----
- qtypes.h     | 7 +------
- 2 files changed, 1 insertion(+), 10 deletions(-)
-
-diff --git a/dpsoftrast.c b/dpsoftrast.c
-index fff29b8..1eda341 100644
---- a/dpsoftrast.c
-+++ b/dpsoftrast.c
-@@ -10,10 +10,6 @@
- #pragma warning(disable : 4324)
- #endif
-
--#ifndef __cplusplus
--typedef qboolean bool;
--#endif
--
- #define ALIGN_SIZE 16
- #define ATOMIC_SIZE 4
-
-diff --git a/qtypes.h b/qtypes.h
-index 6c09614..e6e277b 100644
---- a/qtypes.h
-+++ b/qtypes.h
-@@ -2,14 +2,9 @@
- #ifndef QTYPES_H
- #define QTYPES_H
-
--#undef true
--#undef false
-+#include <stdbool.h>
-
--#ifndef __cplusplus
--typedef enum qboolean_e {false, true} qboolean;
--#else
- typedef bool qboolean;
--#endif
-
- #ifndef NULL
- #define NULL ((void *)0)
---
-2.50.1
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e17c94ab66c..aa03221ab858 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9796,29 +9796,20 @@ with pkgs;
 
   wesnoth-devel = callPackage ../by-name/we/wesnoth/package.nix { enableDevel = true; };
 
-  inherit (callPackage ../games/xonotic { })
-    xonotic-data
-    xonotic
-    ;
-
   xash-dedicated = callPackage ../by-name/xa/xash3d-fwgs/package.nix { buildServer = true; };
 
-  xonotic-glx =
-    (callPackage ../games/xonotic {
-      withSDL = false;
-      withGLX = true;
-    }).xonotic;
+  xonotic-glx = callPackage ../by-name/xo/xonotic/package.nix {
+    withSDL = false;
+    withGLX = true;
+  };
 
-  xonotic-dedicated =
-    (callPackage ../games/xonotic {
-      withSDL = false;
-      withDedicated = true;
-    }).xonotic;
+  xonotic-dedicated = callPackage ../by-name/xo/xonotic/package.nix {
+    withSDL = false;
+    withDedicated = true;
+  };
 
   xonotic-sdl = xonotic;
-  xonotic-sdl-unwrapped = xonotic-sdl.xonotic-unwrapped;
-  xonotic-glx-unwrapped = xonotic-glx.xonotic-unwrapped;
-  xonotic-dedicated-unwrapped = xonotic-dedicated.xonotic-unwrapped;
+  xonotic-data = xonotic.data;
 
   inherit
     (callPackage ../games/quake2/yquake2 {
