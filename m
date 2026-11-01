From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonotic, xonotic-data: move to by-name
Date: Sun, 01 Nov 2026 10:12:35 +0000
Message-ID: <581698.patch.acd6e3f0068e@nixpkgs.nixlore.dev>
In-Reply-To: <581698@nixpkgs.nixlore.dev>
References: <581698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581698/commits/acd6e3f0068e84b8b7232bc1272fb3b00ca666e0
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move pkgs/games/xonotic to pkgs/by-name/xo/xonotic. The set in
default.nix is split up: xonotic becomes package.nix, and xonotic-data
gets its own package.nix, taking its version from xonotic.
xonotic-glx and xonotic-dedicated now call xonotic's package.nix
directly with their flags.

No rebuilds: all xonotic derivations, including the -unwrapped ones,
are unchanged.

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../xo/xonotic/fix-build-with-c23.patch       |  43 +++
 pkgs/by-name/xo/xonotic/package.nix           | 267 +++++++++++++++++
 pkgs/games/xonotic/default.nix                | 273 ------------------
 pkgs/games/xonotic/fix-build-with-c23.patch   |  43 ---
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |  25 +-
 6 files changed, 320 insertions(+), 332 deletions(-)
 create mode 100644 pkgs/by-name/xo/xonotic/fix-build-with-c23.patch
 create mode 100644 pkgs/by-name/xo/xonotic/package.nix
 delete mode 100644 pkgs/games/xonotic/default.nix
 delete mode 100644 pkgs/games/xonotic/fix-build-with-c23.patch

diff --git a/pkgs/by-name/xo/xonotic/fix-build-with-c23.patch b/pkgs/by-name/xo/xonotic/fix-build-with-c23.patch
new file mode 100644
index 000000000000..ce540aa92f5a
--- /dev/null
+++ b/pkgs/by-name/xo/xonotic/fix-build-with-c23.patch
@@ -0,0 +1,43 @@
+---
+ dpsoftrast.c | 4 ----
+ qtypes.h     | 7 +------
+ 2 files changed, 1 insertion(+), 10 deletions(-)
+
+diff --git a/dpsoftrast.c b/dpsoftrast.c
+index fff29b8..1eda341 100644
+--- a/dpsoftrast.c
++++ b/dpsoftrast.c
+@@ -10,10 +10,6 @@
+ #pragma warning(disable : 4324)
+ #endif
+
+-#ifndef __cplusplus
+-typedef qboolean bool;
+-#endif
+-
+ #define ALIGN_SIZE 16
+ #define ATOMIC_SIZE 4
+
+diff --git a/qtypes.h b/qtypes.h
+index 6c09614..e6e277b 100644
+--- a/qtypes.h
++++ b/qtypes.h
+@@ -2,14 +2,9 @@
+ #ifndef QTYPES_H
+ #define QTYPES_H
+
+-#undef true
+-#undef false
++#include <stdbool.h>
+
+-#ifndef __cplusplus
+-typedef enum qboolean_e {false, true} qboolean;
+-#else
+ typedef bool qboolean;
+-#endif
+
+ #ifndef NULL
+ #define NULL ((void *)0)
+--
+2.50.1
+
diff --git a/pkgs/by-name/xo/xonotic/package.nix b/pkgs/by-name/xo/xonotic/package.nix
new file mode 100644
index 000000000000..07329261ebb8
--- /dev/null
+++ b/pkgs/by-name/xo/xonotic/package.nix
@@ -0,0 +1,267 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchzip,
+  makeWrapper,
+  runCommand,
+  makeDesktopItem,
+  copyDesktopItems,
+  # required for both
+  unzip,
+  libjpeg,
+  zlib,
+  libvorbis,
+  curl,
+  freetype,
+  libpng,
+  libtheora,
+  libx11,
+  # glx
+  libGLU,
+  libGL,
+  libxpm,
+  libxext,
+  libxxf86vm,
+  alsa-lib,
+  # sdl
+  SDL2,
+  # blind
+  gmp,
+
+  withSDL ? true,
+  withGLX ? false,
+  withDedicated ? true,
+}:
+
+let
+  pname = "xonotic";
+  version = "0.8.6";
+  variant =
+    if withSDL && withGLX then
+      ""
+    else if withSDL then
+      "-sdl"
+    else if withGLX then
+      "-glx"
+    else if withDedicated then
+      "-dedicated"
+    else
+      "-what-even-am-i";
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
+    ];
+    platforms = lib.platforms.linux;
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "xonotic";
+    exec = "xonotic";
+    comment = meta.description;
+    desktopName = "Xonotic";
+    categories = [
+      "Game"
+      "Shooter"
+    ];
+    icon = "xonotic";
+    startupNotify = false;
+  };
+
+  xonotic-unwrapped = stdenv.mkDerivation rec {
+    pname = "xonotic${variant}-unwrapped";
+    inherit version;
+
+    src = fetchurl {
+      url = "https://dl.xonotic.org/xonotic-${version}-source.zip";
+      hash = "sha256-i5KseBz/SuicEhoj6s197AWiqr7azMI6GdGglYtAEqg=";
+    };
+
+    patches = [ ./fix-build-with-c23.patch ];
+
+    nativeBuildInputs = [ unzip ];
+    buildInputs = [
+      libjpeg
+      zlib
+      libvorbis
+      curl
+      gmp
+      libx11
+    ]
+    ++ lib.optionals withGLX [
+      libGLU
+      libGL
+      libxpm
+      libxext
+      libxxf86vm
+      alsa-lib
+    ]
+    ++ lib.optionals withSDL [ SDL2 ];
+
+    sourceRoot = "Xonotic/source/darkplaces";
+
+    # "debug", "release", "profile"
+    target = "release";
+
+    dontStrip = target != "release";
+
+    postConfigure = ''
+      pushd ../d0_blind_id
+      ./configure $configureFlags
+      popd
+    '';
+
+    buildPhase =
+      (
+        lib.optionalString withDedicated ''
+          make -j $NIX_BUILD_CORES sv-${target}
+        ''
+        + lib.optionalString withGLX ''
+          make -j $NIX_BUILD_CORES cl-${target}
+        ''
+        + lib.optionalString withSDL ''
+          make -j $NIX_BUILD_CORES sdl-${target}
+        ''
+      )
+      + ''
+        pushd ../d0_blind_id
+        make -j $NIX_BUILD_CORES
+        popd
+      '';
+
+    enableParallelBuilding = true;
+
+    installPhase =
+      (
+        ''
+          install -Dm644 ../../misc/logos/xonotic_icon.svg \
+            $out/share/icons/hicolor/scalable/apps/xonotic.svg
+          pushd ../../misc/logos/icons_png
+          for img in *.png; do
+            size=''${img#xonotic_}
+            size=''${size%.png}
+            dimensions="''${size}x''${size}"
+            install -Dm644 $img \
+              $out/share/icons/hicolor/$dimensions/apps/xonotic.png
+          done
+          popd
+        ''
+        + lib.optionalString withDedicated ''
+          install -Dm755 darkplaces-dedicated "$out/bin/xonotic-dedicated"
+        ''
+        + lib.optionalString withGLX ''
+          install -Dm755 darkplaces-glx "$out/bin/xonotic-glx"
+        ''
+        + lib.optionalString withSDL ''
+          install -Dm755 darkplaces-sdl "$out/bin/xonotic-sdl"
+        ''
+      )
+      + ''
+        pushd ../d0_blind_id
+        make install
+        popd
+      '';
+
+    # Xonotic needs to find libcurl.so at runtime for map downloads
+    dontPatchELF = true;
+    postFixup =
+      lib.optionalString withDedicated ''
+        patchelf --add-needed ${curl.out}/lib/libcurl.so $out/bin/xonotic-dedicated
+      ''
+      + lib.optionalString withGLX ''
+        patchelf \
+            --add-needed ${curl.out}/lib/libcurl.so \
+            --add-needed ${libvorbis}/lib/libvorbisfile.so \
+            --add-needed ${libvorbis}/lib/libvorbisenc.so \
+            --add-needed ${libvorbis}/lib/libvorbis.so \
+            --add-needed ${libGL.out}/lib/libGL.so \
+            --add-needed ${freetype}/lib/libfreetype.so \
+            --add-needed ${libpng}/lib/libpng.so \
+            --add-needed ${libtheora}/lib/libtheora.so \
+            $out/bin/xonotic-glx
+      ''
+      + lib.optionalString withSDL ''
+        patchelf \
+            --add-needed ${curl.out}/lib/libcurl.so \
+            --add-needed ${libvorbis}/lib/libvorbisfile.so \
+            --add-needed ${libvorbis}/lib/libvorbisenc.so \
+            --add-needed ${libvorbis}/lib/libvorbis.so \
+            --add-needed ${freetype}/lib/libfreetype.so \
+            --add-needed ${libpng}/lib/libpng.so \
+            --add-needed ${libtheora}/lib/libtheora.so \
+            $out/bin/xonotic-sdl
+      '';
+    meta.platforms = lib.platforms.linux;
+    meta.mainProgram = "xonotic-${
+      if withSDL then
+        "sdl"
+      else if withGLX then
+        "glx"
+      else
+        "dedicated"
+    }";
+  };
+
+in
+runCommand "xonotic${variant}-${version}"
+  {
+    inherit xonotic-unwrapped version;
+    pname = "${pname}${variant}";
+
+    data = fetchzip {
+      name = "xonotic-${version}-data";
+      url = "https://dl.xonotic.org/xonotic-${version}.zip";
+      hash = "sha256-Lhjpyk7idmfQAVn4YUb7diGyyKZQBfwNXxk2zMOqiZQ=";
+      postFetch = ''
+        cd $out
+        rm -rf $(ls | grep -v "^data$" | grep -v "^key_0.d0pk$")
+      '';
+    };
+    nativeBuildInputs = [
+      makeWrapper
+      copyDesktopItems
+    ];
+    desktopItems = [ desktopItem ];
+    meta = meta // {
+      hydraPlatforms = [ ];
+      mainProgram = if withSDL || withGLX then "xonotic" else "xonotic-dedicated";
+    };
+  }
+  (
+    ''
+      mkdir -p $out/bin
+    ''
+    + lib.optionalString withDedicated ''
+      ln -s ${xonotic-unwrapped}/bin/xonotic-dedicated $out/bin/
+    ''
+    + lib.optionalString withGLX ''
+      ln -s ${xonotic-unwrapped}/bin/xonotic-glx $out/bin/xonotic-glx
+      ln -s $out/bin/xonotic-glx $out/bin/xonotic
+    ''
+    + lib.optionalString withSDL ''
+      ln -s ${xonotic-unwrapped}/bin/xonotic-sdl $out/bin/xonotic-sdl
+      ln -sf $out/bin/xonotic-sdl $out/bin/xonotic
+    ''
+    + lib.optionalString (withSDL || withGLX) ''
+      mkdir -p $out/share
+      ln -s ${xonotic-unwrapped}/share/icons $out/share/icons
+      copyDesktopItems
+    ''
+    + ''
+      for binary in $out/bin/xonotic-*; do
+        wrapProgram $binary --add-flags "-basedir $data" --prefix LD_LIBRARY_PATH : "${xonotic-unwrapped}/lib"
+      done
+    ''
+  )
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
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e0e9acfa280a..6a88e1f5adbc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2993,6 +2993,7 @@ mapAliases {
   xmpp-bridge = throw "'xmpp-bridge' has been removed as it is unmaintained upstream."; # Added 2026-09-04
   xneur = throw "'xneur' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-06
   xo = throw "Use 'dbtpl' instead of 'xo'"; # Added 2025-09-28
+  xonotic-data = xonotic.data; # Added 2026-11-12
   xonsh-unwrapped = throw "'xonsh-unwrapped' has been renamed to/replaced by 'python3Packages.xonsh'"; # Converted to throw 2025-10-27
   xorg = # Added 2026-01-29
     lib.mapAttrs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a01f39b8827..19eb8743e031 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9492,24 +9492,17 @@ with pkgs;
 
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
-
-  xonotic-dedicated =
-    (callPackage ../games/xonotic {
-      withSDL = false;
-      withDedicated = true;
-    }).xonotic;
+  xonotic-glx = callPackage ../by-name/xo/xonotic/package.nix {
+    withSDL = false;
+    withGLX = true;
+  };
+
+  xonotic-dedicated = callPackage ../by-name/xo/xonotic/package.nix {
+    withSDL = false;
+    withDedicated = true;
+  };
 
   xonotic-sdl = xonotic;
   xonotic-sdl-unwrapped = xonotic-sdl.xonotic-unwrapped;
