From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: move to by-name
Date: Tue, 22 Jul 2025 16:55:06 +0000
Message-ID: <427508.patch.f92d77b4e71e@nixpkgs.nixlore.dev>
In-Reply-To: <427508@nixpkgs.nixlore.dev>
References: <427508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427508/commits/f92d77b4e71e82122c9bb4f6f55c19ffbaea652e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/krita/default.nix |   7 -
 pkgs/applications/graphics/krita/generic.nix | 179 -------------------
 pkgs/applications/graphics/krita/wrapper.nix |  33 ----
 pkgs/by-name/kr/krita/default.nix            |   7 +
 pkgs/by-name/kr/krita/generic.nix            | 179 +++++++++++++++++++
 pkgs/by-name/kr/krita/package.nix            |  33 ++++
 pkgs/top-level/all-packages.nix              |   2 -
 7 files changed, 219 insertions(+), 221 deletions(-)
 delete mode 100644 pkgs/applications/graphics/krita/default.nix
 delete mode 100644 pkgs/applications/graphics/krita/generic.nix
 delete mode 100644 pkgs/applications/graphics/krita/wrapper.nix
 create mode 100644 pkgs/by-name/kr/krita/default.nix
 create mode 100644 pkgs/by-name/kr/krita/generic.nix
 create mode 100644 pkgs/by-name/kr/krita/package.nix

diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
deleted file mode 100644
index 0e70e0451eac..000000000000
--- a/pkgs/applications/graphics/krita/default.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ callPackage, ... }:
-
-callPackage ./generic.nix {
-  version = "5.2.11";
-  kde-channel = "stable";
-  hash = "sha256-Gawkagbpb3+De1fy5bGr1R3QnwyUjfcHfgizstNgxQ8=";
-}
diff --git a/pkgs/applications/graphics/krita/generic.nix b/pkgs/applications/graphics/krita/generic.nix
deleted file mode 100644
index 9b008cfc5d78..000000000000
--- a/pkgs/applications/graphics/krita/generic.nix
+++ /dev/null
@@ -1,179 +0,0 @@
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
-  libkdcraw,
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
-    libkdcraw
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
-  meta = with lib; {
-    description = "Free and open source painting application";
-    homepage = "https://krita.org/";
-    maintainers = with maintainers; [
-      abbradar
-      sifmelcara
-      nek0
-    ];
-    mainProgram = "krita";
-    platforms = platforms.linux;
-    license = licenses.gpl3Only;
-  };
-}
diff --git a/pkgs/applications/graphics/krita/wrapper.nix b/pkgs/applications/graphics/krita/wrapper.nix
deleted file mode 100644
index 75160d027a83..000000000000
--- a/pkgs/applications/graphics/krita/wrapper.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  libsForQt5,
-  symlinkJoin,
-  unwrapped ? libsForQt5.callPackage ./. { },
-  krita-plugin-gmic,
-  binaryPlugins ? [
-    # Default plugins provided by upstream appimage
-    krita-plugin-gmic
-  ],
-}:
-
-symlinkJoin {
-  name = lib.replaceStrings [ "-unwrapped" ] [ "" ] unwrapped.name;
-  inherit (unwrapped)
-    version
-    buildInputs
-    nativeBuildInputs
-    meta
-    ;
-
-  paths = [ unwrapped ] ++ binaryPlugins;
-
-  postBuild = ''
-    wrapQtApp "$out/bin/krita" \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --set KRITA_PLUGIN_PATH "$out/lib/kritaplugins"
-  '';
-
-  passthru = {
-    inherit unwrapped binaryPlugins;
-  };
-}
diff --git a/pkgs/by-name/kr/krita/default.nix b/pkgs/by-name/kr/krita/default.nix
new file mode 100644
index 000000000000..0e70e0451eac
--- /dev/null
+++ b/pkgs/by-name/kr/krita/default.nix
@@ -0,0 +1,7 @@
+{ callPackage, ... }:
+
+callPackage ./generic.nix {
+  version = "5.2.11";
+  kde-channel = "stable";
+  hash = "sha256-Gawkagbpb3+De1fy5bGr1R3QnwyUjfcHfgizstNgxQ8=";
+}
diff --git a/pkgs/by-name/kr/krita/generic.nix b/pkgs/by-name/kr/krita/generic.nix
new file mode 100644
index 000000000000..0d2ff279db41
--- /dev/null
+++ b/pkgs/by-name/kr/krita/generic.nix
@@ -0,0 +1,179 @@
+{
+  mkDerivation,
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchurl,
+  cmake,
+  extra-cmake-modules,
+  karchive,
+  kconfig,
+  kwidgetsaddons,
+  kcompletion,
+  kcoreaddons,
+  kguiaddons,
+  ki18n,
+  kitemmodels,
+  kitemviews,
+  kwindowsystem,
+  kio,
+  kcrash,
+  breeze-icons,
+  boost,
+  libraw,
+  fftw,
+  eigen,
+  exiv2,
+  fribidi,
+  libaom,
+  libheif,
+  libkdcraw,
+  lcms2,
+  gsl,
+  openexr,
+  giflib,
+  libjxl,
+  mlt,
+  openjpeg,
+  opencolorio,
+  xsimd,
+  poppler,
+  curl,
+  ilmbase,
+  immer,
+  kseexpr,
+  lager,
+  libmypaint,
+  libunibreak,
+  libwebp,
+  qtmultimedia,
+  qtx11extras,
+  quazip,
+  SDL2,
+  zug,
+  pkg-config,
+  python3Packages,
+  version,
+  kde-channel,
+  hash,
+}:
+
+mkDerivation rec {
+  pname = "krita-unwrapped";
+  inherit version;
+
+  src = fetchurl {
+    url = "mirror://kde/${kde-channel}/krita/${version}/krita-${version}.tar.gz";
+    inherit hash;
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
+  ];
+
+  buildInputs = [
+    karchive
+    kconfig
+    kwidgetsaddons
+    kcompletion
+    kcoreaddons
+    kguiaddons
+    ki18n
+    kitemmodels
+    kitemviews
+    kwindowsystem
+    kio
+    kcrash
+    breeze-icons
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
+    libkdcraw
+    giflib
+    libjxl
+    mlt
+    openjpeg
+    opencolorio
+    xsimd
+    poppler
+    curl
+    ilmbase
+    immer
+    kseexpr
+    libmypaint
+    libunibreak
+    libwebp
+    qtmultimedia
+    qtx11extras
+    quazip
+    SDL2
+    zug
+    python3Packages.pyqt5
+  ];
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
+      abbradar
+      sifmelcara
+      nek0
+    ];
+    mainProgram = "krita";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/by-name/kr/krita/package.nix b/pkgs/by-name/kr/krita/package.nix
new file mode 100644
index 000000000000..75160d027a83
--- /dev/null
+++ b/pkgs/by-name/kr/krita/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  libsForQt5,
+  symlinkJoin,
+  unwrapped ? libsForQt5.callPackage ./. { },
+  krita-plugin-gmic,
+  binaryPlugins ? [
+    # Default plugins provided by upstream appimage
+    krita-plugin-gmic
+  ],
+}:
+
+symlinkJoin {
+  name = lib.replaceStrings [ "-unwrapped" ] [ "" ] unwrapped.name;
+  inherit (unwrapped)
+    version
+    buildInputs
+    nativeBuildInputs
+    meta
+    ;
+
+  paths = [ unwrapped ] ++ binaryPlugins;
+
+  postBuild = ''
+    wrapQtApp "$out/bin/krita" \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --set KRITA_PLUGIN_PATH "$out/lib/kritaplugins"
+  '';
+
+  passthru = {
+    inherit unwrapped binaryPlugins;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdbc642c239a..b62d726daaa0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12822,8 +12822,6 @@ with pkgs;
 
   krane = callPackage ../applications/networking/cluster/krane { };
 
-  krita = callPackage ../applications/graphics/krita/wrapper.nix { };
-
   ktimetracker = libsForQt5.callPackage ../applications/office/ktimetracker { };
 
   kubeval = callPackage ../applications/networking/cluster/kubeval { };
