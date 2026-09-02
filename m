From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] labplot: improve packaging
Date: Wed, 02 Sep 2026 21:46:46 +0000
Message-ID: <559296.patch.03491850fa7c@nixpkgs.nixlore.dev>
In-Reply-To: <559296@nixpkgs.nixlore.dev>
References: <559296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559296/commits/03491850fa7cfdfaf84d81b0cec00b371af5a006
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add teams.ngi as maintainers
- Add missing optional libraries for extra features
- Expose with* options for optional features (default = true)
- Enable tests
---
 pkgs/by-name/la/labplot/package.nix | 194 +++++++++++++++++++++-------
 1 file changed, 150 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/la/labplot/package.nix b/pkgs/by-name/la/labplot/package.nix
index 83fb62803d2c..f5dd53a16e6b 100644
--- a/pkgs/by-name/la/labplot/package.nix
+++ b/pkgs/by-name/la/labplot/package.nix
@@ -5,27 +5,68 @@
   fetchpatch,
   cmake,
   pkg-config,
+  ninja,
   kdePackages,
-  qt6,
   shared-mime-info,
   bison,
   flex,
-
   gsl,
+  zlib,
+  glibcLocales,
+  writableTmpDirAsHomeHook,
+
+  withLiborigin ? true,
+  liborigin,
+
+  withCantor ? true,
+  withFftw ? true,
+  fftw ? null,
 
-  poppler,
-  fftw,
+  withHdf5 ? true,
   hdf5,
+
+  withNetcdf ? true,
   netcdf,
+
+  withMqtt ? true,
+  withQtSerialPort ? true,
+  withQtSvg ? true,
+
+  withFits ? true,
   cfitsio,
+
+  withLibcerf ? true,
   libcerf,
-  zlib,
+
+  withMcap ? true,
+  zstd,
+
+  withRoot ? true, # zip support via zlib+lz4
   lz4,
+
+  withReadstat ? !stdenv.hostPlatform.isFreeBSD,
   readstat,
+
+  withXlsx ? true,
+
+  withMatio ? true,
   matio,
+
+  withDiscount ? true,
   discount,
-}:
 
+  withOrcus ? true,
+  liborcus,
+  libixion,
+  boost,
+
+  withEigen ? true,
+  eigen,
+
+  withVectorBlf ? true,
+  vector-blf,
+  dbc-parser-cpp,
+}:
 stdenv.mkDerivation (finalAttrs: {
   pname = "labplot";
   version = "2.12.1";
@@ -42,10 +83,13 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://invent.kde.org/education/labplot/-/commit/c2db2ec28aa8958f7041ae5cd03ddae9f44e5aa3.diff";
       hash = "sha256-0biKZXWMs5y1U9phAivEAbd2N4C/CiOKvk/QRAaPimo=";
     })
-  ];
 
-  cmakeFlags = [
-    "-DQT_FIND_PRIVATE_MODULES=ON"
+    # support liborcus-0.21
+    # FIXME: remove in next update
+    (fetchpatch {
+      url = "https://invent.kde.org/education/labplot/-/commit/ee17e7659a97b36b58cab28b2b56cede7cd153c6.patch";
+      sha256 = "sha256-NC5CjO4X27NGlt17CwcPNsLx4ClbpE1zacH/XGaWwTs=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -55,44 +99,105 @@ stdenv.mkDerivation (finalAttrs: {
     shared-mime-info
     bison
     flex
-    qt6.wrapQtAppsHook
+    kdePackages.wrapQtAppsHook
+    ninja
   ];
 
-  buildInputs = [
-    qt6.qtbase
-
-    kdePackages.karchive
-    kdePackages.kcompletion
-    kdePackages.kconfig
-    kdePackages.kcoreaddons
-    kdePackages.kcrash
-    kdePackages.kdoctools
-    kdePackages.ki18n
-    kdePackages.kiconthemes
-    kdePackages.kio
-    kdePackages.knewstuff
-    kdePackages.kparts
-    kdePackages.ktextwidgets
-    kdePackages.kxmlgui
-
-    kdePackages.syntax-highlighting
-    gsl
-
-    kdePackages.poppler
-    fftw
-    hdf5
-    netcdf
-    cfitsio
-    libcerf
-    kdePackages.cantor
-    zlib
-    lz4
-    readstat
-    matio
-    qt6.qtserialport
-    discount
+  buildInputs =
+    with kdePackages;
+    [
+      qtbase
+      karchive
+      kcompletion
+      kconfig
+      kcoreaddons
+      kcrash
+      ki18n
+      kiconthemes
+      kio
+      ktextwidgets
+      kxmlgui
+      knewstuff
+      kdoctools
+      kparts
+      kuserfeedback
+      purpose
+      syntax-highlighting
+      poppler
+    ]
+    ++ [
+      gsl
+      zlib
+    ]
+    ++ lib.optionals withLiborigin [ liborigin ]
+    ++ lib.optionals withCantor [ kdePackages.cantor ]
+    ++ lib.optionals withFftw [ fftw ]
+    ++ lib.optionals withHdf5 [ hdf5 ]
+    ++ lib.optionals withNetcdf [ netcdf ]
+    ++ lib.optionals withMqtt [ kdePackages.qtmqtt ]
+    ++ lib.optionals withQtSerialPort [ kdePackages.qtserialport ]
+    ++ lib.optionals withQtSvg [ kdePackages.qtsvg ]
+    ++ lib.optionals withFits [ cfitsio ]
+    ++ lib.optionals withLibcerf [ libcerf ]
+    ++ lib.optionals withMcap [
+      zstd
+      lz4
+    ]
+    ++ lib.optionals withRoot [ lz4 ]
+    ++ lib.optionals withReadstat [ readstat ]
+    ++ lib.optionals withXlsx [ kdePackages.qxlsx ]
+    ++ lib.optionals withMatio [ matio ]
+    ++ lib.optionals withDiscount [ discount ]
+    ++ lib.optionals withOrcus [
+      liborcus
+      libixion
+      boost # needed for libixion headers
+    ]
+    ++ lib.optionals withEigen [ eigen ]
+    ++ lib.optionals withVectorBlf [
+      dbc-parser-cpp
+      vector-blf
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "QT_FIND_PRIVATE_MODULES" true)
+    (lib.cmakeBool "ENABLE_REPRODUCIBLE" true)
+    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "ENABLE_LIBORIGIN" withLiborigin)
+    (lib.cmakeBool "ENABLE_CANTOR" withCantor)
+    (lib.cmakeBool "ENABLE_FFTW" withFftw)
+    (lib.cmakeBool "ENABLE_HDF5" withHdf5)
+    (lib.cmakeBool "ENABLE_NETCDF" withNetcdf)
+    (lib.cmakeBool "ENABLE_MQTT" withMqtt)
+    (lib.cmakeBool "ENABLE_QTSERIALPORT" withQtSerialPort)
+    (lib.cmakeBool "ENABLE_QTSVG" withQtSvg)
+    (lib.cmakeBool "ENABLE_FITS" withFits)
+    (lib.cmakeBool "ENABLE_LIBCERF" withLibcerf)
+    (lib.cmakeBool "ENABLE_MCAP" withMcap)
+    (lib.cmakeBool "ENABLE_ROOT" withRoot)
+    (lib.cmakeBool "ENABLE_READSTAT" withReadstat)
+    (lib.cmakeBool "ENABLE_XLSX" withXlsx)
+    (lib.cmakeBool "ENABLE_MATIO" withMatio)
+    (lib.cmakeBool "ENABLE_DISCOUNT" withDiscount)
+    (lib.cmakeBool "ENABLE_ORCUS" withOrcus)
+    (lib.cmakeBool "ENABLE_EIGEN3" withEigen)
+    (lib.cmakeBool "ENABLE_VECTOR_BLF" withVectorBlf)
+  ];
+
+  nativeCheckInputs = [
+    glibcLocales
+    writableTmpDirAsHomeHook
   ];
 
+  preCheck = ''
+    export QT_QPA_PLATFORM=offscreen
+    export TZ=UTC
+  '';
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
   meta = {
     description = "Free, open source and cross-platform data visualization and analysis software accessible to everyone";
     homepage = "https://labplot.kde.org";
@@ -109,7 +214,8 @@ stdenv.mkDerivation (finalAttrs: {
       mit
     ];
     maintainers = [ ];
-    mainProgram = "labplot2";
+    teams = with lib.teams; [ ngi ];
     platforms = lib.platforms.unix;
+    mainProgram = "labplot";
   };
 })
