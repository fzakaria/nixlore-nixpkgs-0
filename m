From: "Ming-Chuan" <ming@culpring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: split unwrapped package, prepare for qt6 build
Date: Tue, 16 Dec 2025 11:19:32 +0000
Message-ID: <471324.patch.1be52aee9121@nixpkgs.nixlore.dev>
In-Reply-To: <471324@nixpkgs.nixlore.dev>
References: <471324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471324/commits/1be52aee9121355c35d2a832ac287216932e1f8d
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses the complaint about not able to have krita's build
environment when using nix shell, and also refactors for krita's qt6
build.
---
 pkgs/by-name/kr/krita-plugin-gmic/package.nix |   4 +-
 pkgs/by-name/kr/krita-unwrapped/package.nix   | 162 ++++++++++++++++
 pkgs/by-name/kr/krita/default.nix             |   7 -
 pkgs/by-name/kr/krita/generic.nix             | 178 ------------------
 pkgs/by-name/kr/krita/package.nix             |  12 +-
 5 files changed, 170 insertions(+), 193 deletions(-)
 create mode 100644 pkgs/by-name/kr/krita-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/kr/krita/default.nix
 delete mode 100644 pkgs/by-name/kr/krita/generic.nix

diff --git a/pkgs/by-name/kr/krita-plugin-gmic/package.nix b/pkgs/by-name/kr/krita-plugin-gmic/package.nix
index e9ee4c173308..3240f4ce7966 100644
--- a/pkgs/by-name/kr/krita-plugin-gmic/package.nix
+++ b/pkgs/by-name/kr/krita-plugin-gmic/package.nix
@@ -5,7 +5,7 @@
   cmake,
   extra-cmake-modules,
   fftw,
-  krita,
+  krita-unwrapped,
   libsForQt5,
 }:
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     fftw
-    krita.unwrapped
+    krita-unwrapped
     libsForQt5.kcoreaddons
   ];
 
diff --git a/pkgs/by-name/kr/krita-unwrapped/package.nix b/pkgs/by-name/kr/krita-unwrapped/package.nix
new file mode 100644
index 000000000000..5d84ecc43ffb
--- /dev/null
+++ b/pkgs/by-name/kr/krita-unwrapped/package.nix
@@ -0,0 +1,162 @@
+{
+  stdenv,
+  SDL2,
+  boost,
+  cmake,
+  curl,
+  eigen,
+  exiv2,
+  extra-cmake-modules,
+  fetchpatch,
+  fetchurl,
+  fftw,
+  fribidi,
+  giflib,
+  gsl,
+  ilmbase,
+  immer,
+  kseexpr,
+  lager,
+  lcms2,
+  lib,
+  libaom,
+  libheif,
+  libjxl,
+  libmypaint,
+  libraw,
+  libsForQt5,
+  libunibreak,
+  libwebp,
+  opencolorio,
+  openexr,
+  openjpeg,
+  pkg-config,
+  python3Packages,
+  xsimd,
+  zug,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "krita-unwrapped";
+
+  version = "5.2.14";
+  src = fetchurl {
+    url = "mirror://kde/stable/krita/${version}/krita-${version}.tar.gz";
+    hash = "sha256-VWkAcmwv8U5g97rB6OkVAQDyzZJmnKXcdKxYUe+sKIc=";
+  };
+
+  patches = [
+    # Fixes build with SIP 6.8
+    (fetchpatch {
+      name = "bump-SIP-ABI-version-to-12.8.patch";
+      url = "https://invent.kde.org/graphics/krita/-/commit/2d71c47661d43a4e3c1ab0c27803de980bdf2bb2.diff";
+      hash = "sha256-U3E44nj4vra++PJV20h4YHjES78kgrJtr4ktNeQfOdA=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    python3Packages.sip
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost
+    libraw
+    fftw
+    eigen
+    exiv2
+    fribidi
+    lcms2
+    gsl
+    openexr
+    lager
+    libaom
+    libheif
+
+    giflib
+    libjxl
+    openjpeg
+    opencolorio
+    xsimd
+    curl
+    ilmbase
+    immer
+    kseexpr
+    libmypaint
+    libunibreak
+    libwebp
+    SDL2
+    zug
+    python3Packages.pyqt5
+  ]
+  ++ (with libsForQt5; [
+    breeze-icons
+    karchive
+    kcompletion
+    kconfig
+    kcoreaddons
+    kcrash
+    kguiaddons
+    ki18n
+    kio
+    kitemmodels
+    kitemviews
+    kwidgetsaddons
+    kwindowsystem
+    mlt
+    poppler
+    qtmultimedia
+    qtx11extras
+    quazip
+
+    # TODO: reenable libkdcraw when migrating to Qt6, see #430298
+    # libkdcraw
+  ]);
+
+  env.NIX_CFLAGS_COMPILE = toString (lib.optional stdenv.cc.isGNU "-Wno-deprecated-copy");
+
+  # Krita runs custom python scripts in CMake with custom PYTHONPATH which krita determined in their CMake script.
+  # Patch the PYTHONPATH so python scripts can import sip successfully.
+  postPatch =
+    let
+      pythonPath = python3Packages.makePythonPath (
+        with python3Packages;
+        [
+          sip
+          setuptools
+        ]
+      );
+    in
+    ''
+      substituteInPlace cmake/modules/FindSIP.cmake \
+        --replace 'PYTHONPATH=''${_sip_python_path}' 'PYTHONPATH=${pythonPath}'
+      substituteInPlace cmake/modules/SIPMacros.cmake \
+        --replace 'PYTHONPATH=''${_krita_python_path}' 'PYTHONPATH=${pythonPath}'
+
+      substituteInPlace plugins/impex/jp2/jp2_converter.cc \
+        --replace '<openjpeg.h>' '<${openjpeg.incDir}/openjpeg.h>'
+    '';
+
+  cmakeBuildType = "RelWithDebInfo";
+
+  cmakeFlags = [
+    "-DPYQT5_SIP_DIR=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
+    "-DPYQT_SIP_DIR_OVERRIDE=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
+    "-DBUILD_KRITA_QT_DESIGNER_PLUGINS=ON"
+  ];
+
+  meta = {
+    description = "Free and open source painting application";
+    homepage = "https://krita.org/";
+    maintainers = with lib.maintainers; [
+      sifmelcara
+      nek0
+    ];
+    mainProgram = "krita";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/by-name/kr/krita/default.nix b/pkgs/by-name/kr/krita/default.nix
deleted file mode 100644
index c125d04f544f..000000000000
--- a/pkgs/by-name/kr/krita/default.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic.nix {
-  version = "5.2.14";
-  kde-channel = "stable";
-  hash = "sha256-VWkAcmwv8U5g97rB6OkVAQDyzZJmnKXcdKxYUe+sKIc=";
-}
diff --git a/pkgs/by-name/kr/krita/generic.nix b/pkgs/by-name/kr/krita/generic.nix
deleted file mode 100644
index efbe92621424..000000000000
--- a/pkgs/by-name/kr/krita/generic.nix
+++ /dev/null
@@ -1,178 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchurl,
-  cmake,
-  extra-cmake-modules,
-  karchive,
-  kconfig,
-  kwidgetsaddons,
-  kcompletion,
-  kcoreaddons,
-  kguiaddons,
-  ki18n,
-  kitemmodels,
-  kitemviews,
-  kwindowsystem,
-  kio,
-  kcrash,
-  breeze-icons,
-  boost,
-  libraw,
-  fftw,
-  eigen,
-  exiv2,
-  fribidi,
-  libaom,
-  libheif,
-  #libkdcraw,
-  lcms2,
-  gsl,
-  openexr,
-  giflib,
-  libjxl,
-  mlt,
-  openjpeg,
-  opencolorio,
-  xsimd,
-  poppler,
-  curl,
-  ilmbase,
-  immer,
-  kseexpr,
-  lager,
-  libmypaint,
-  libunibreak,
-  libwebp,
-  qtmultimedia,
-  qtx11extras,
-  quazip,
-  SDL2,
-  zug,
-  pkg-config,
-  python3Packages,
-  version,
-  kde-channel,
-  hash,
-}:
-
-mkDerivation rec {
-  pname = "krita-unwrapped";
-  inherit version;
-
-  src = fetchurl {
-    url = "mirror://kde/${kde-channel}/krita/${version}/krita-${version}.tar.gz";
-    inherit hash;
-  };
-
-  patches = [
-    # Fixes build with SIP 6.8
-    (fetchpatch {
-      name = "bump-SIP-ABI-version-to-12.8.patch";
-      url = "https://invent.kde.org/graphics/krita/-/commit/2d71c47661d43a4e3c1ab0c27803de980bdf2bb2.diff";
-      hash = "sha256-U3E44nj4vra++PJV20h4YHjES78kgrJtr4ktNeQfOdA=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    python3Packages.sip
-  ];
-
-  buildInputs = [
-    karchive
-    kconfig
-    kwidgetsaddons
-    kcompletion
-    kcoreaddons
-    kguiaddons
-    ki18n
-    kitemmodels
-    kitemviews
-    kwindowsystem
-    kio
-    kcrash
-    breeze-icons
-    boost
-    libraw
-    fftw
-    eigen
-    exiv2
-    fribidi
-    lcms2
-    gsl
-    openexr
-    lager
-    libaom
-    libheif
-    #libkdcraw
-    giflib
-    libjxl
-    mlt
-    openjpeg
-    opencolorio
-    xsimd
-    poppler
-    curl
-    ilmbase
-    immer
-    kseexpr
-    libmypaint
-    libunibreak
-    libwebp
-    qtmultimedia
-    qtx11extras
-    quazip
-    SDL2
-    zug
-    python3Packages.pyqt5
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString (lib.optional stdenv.cc.isGNU "-Wno-deprecated-copy");
-
-  # Krita runs custom python scripts in CMake with custom PYTHONPATH which krita determined in their CMake script.
-  # Patch the PYTHONPATH so python scripts can import sip successfully.
-  postPatch =
-    let
-      pythonPath = python3Packages.makePythonPath (
-        with python3Packages;
-        [
-          sip
-          setuptools
-        ]
-      );
-    in
-    ''
-      substituteInPlace cmake/modules/FindSIP.cmake \
-        --replace 'PYTHONPATH=''${_sip_python_path}' 'PYTHONPATH=${pythonPath}'
-      substituteInPlace cmake/modules/SIPMacros.cmake \
-        --replace 'PYTHONPATH=''${_krita_python_path}' 'PYTHONPATH=${pythonPath}'
-
-      substituteInPlace plugins/impex/jp2/jp2_converter.cc \
-        --replace '<openjpeg.h>' '<${openjpeg.incDir}/openjpeg.h>'
-    '';
-
-  cmakeBuildType = "RelWithDebInfo";
-
-  cmakeFlags = [
-    "-DPYQT5_SIP_DIR=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
-    "-DPYQT_SIP_DIR_OVERRIDE=${python3Packages.pyqt5}/${python3Packages.python.sitePackages}/PyQt5/bindings"
-    "-DBUILD_KRITA_QT_DESIGNER_PLUGINS=ON"
-  ];
-
-  meta = {
-    description = "Free and open source painting application";
-    homepage = "https://krita.org/";
-    maintainers = with lib.maintainers; [
-      sifmelcara
-      nek0
-    ];
-    mainProgram = "krita";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3Only;
-  };
-}
diff --git a/pkgs/by-name/kr/krita/package.nix b/pkgs/by-name/kr/krita/package.nix
index 75160d027a83..cbffba055acc 100644
--- a/pkgs/by-name/kr/krita/package.nix
+++ b/pkgs/by-name/kr/krita/package.nix
@@ -2,24 +2,23 @@
   lib,
   libsForQt5,
   symlinkJoin,
-  unwrapped ? libsForQt5.callPackage ./. { },
   krita-plugin-gmic,
   binaryPlugins ? [
     # Default plugins provided by upstream appimage
     krita-plugin-gmic
   ],
+  krita-unwrapped,
 }:
-
 symlinkJoin {
-  name = lib.replaceStrings [ "-unwrapped" ] [ "" ] unwrapped.name;
-  inherit (unwrapped)
+  name = lib.replaceStrings [ "-unwrapped" ] [ "" ] krita-unwrapped.name;
+  inherit (krita-unwrapped)
     version
     buildInputs
     nativeBuildInputs
     meta
     ;
 
-  paths = [ unwrapped ] ++ binaryPlugins;
+  paths = [ krita-unwrapped ] ++ binaryPlugins;
 
   postBuild = ''
     wrapQtApp "$out/bin/krita" \
@@ -28,6 +27,7 @@ symlinkJoin {
   '';
 
   passthru = {
-    inherit unwrapped binaryPlugins;
+    inherit binaryPlugins;
+    unwrapped = krita-unwrapped;
   };
 }
