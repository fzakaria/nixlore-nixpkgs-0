From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labplot: move to by-name
Date: Wed, 25 Mar 2026 06:30:16 +0000
Message-ID: <503268.patch.f7e77f1f312b@nixpkgs.nixlore.dev>
In-Reply-To: <503268@nixpkgs.nixlore.dev>
References: <503268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503268/commits/f7e77f1f312b27c876bd360dfc4b05d737d4fcf8
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/labplot/default.nix          | 134 ------------------
 pkgs/by-name/la/labplot/package.nix           | 115 +++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 115 insertions(+), 136 deletions(-)
 delete mode 100644 pkgs/applications/science/math/labplot/default.nix
 create mode 100644 pkgs/by-name/la/labplot/package.nix

diff --git a/pkgs/applications/science/math/labplot/default.nix b/pkgs/applications/science/math/labplot/default.nix
deleted file mode 100644
index 30a86b541f61..000000000000
--- a/pkgs/applications/science/math/labplot/default.nix
+++ /dev/null
@@ -1,134 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  extra-cmake-modules,
-  shared-mime-info,
-  bison,
-  flex,
-  wrapQtAppsHook,
-
-  qtbase,
-
-  karchive,
-  kcompletion,
-  kconfig,
-  kcoreaddons,
-  kcrash,
-  kdoctools,
-  ki18n,
-  kiconthemes,
-  kio,
-  knewstuff,
-  kparts,
-  ktextwidgets,
-  kxmlgui,
-  syntax-highlighting,
-
-  gsl,
-
-  poppler,
-  fftw,
-  hdf5,
-  netcdf,
-  cfitsio,
-  libcerf,
-  cantor,
-  zlib,
-  lz4,
-  readstat,
-  matio,
-  qtserialport,
-  discount,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "labplot";
-  version = "2.12.1";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/labplot/labplot-${version}.tar.xz";
-    hash = "sha256-4oFVv930DltvfEeRMTVW0eSBOARPIW8hDVFbn21sEGo=";
-  };
-
-  patches = [
-    # backport build fix
-    # FIXME: remove in next update
-    (fetchpatch {
-      url = "https://invent.kde.org/education/labplot/-/commit/c2db2ec28aa8958f7041ae5cd03ddae9f44e5aa3.diff";
-      hash = "sha256-0biKZXWMs5y1U9phAivEAbd2N4C/CiOKvk/QRAaPimo=";
-    })
-  ];
-
-  cmakeFlags = [
-    "-DQT_FIND_PRIVATE_MODULES=ON"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    extra-cmake-modules
-    shared-mime-info
-    bison
-    flex
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-
-    karchive
-    kcompletion
-    kconfig
-    kcoreaddons
-    kcrash
-    kdoctools
-    ki18n
-    kiconthemes
-    kio
-    knewstuff
-    kparts
-    ktextwidgets
-    kxmlgui
-
-    syntax-highlighting
-    gsl
-
-    poppler
-    fftw
-    hdf5
-    netcdf
-    cfitsio
-    libcerf
-    cantor
-    zlib
-    lz4
-    readstat
-    matio
-    qtserialport
-    discount
-  ];
-
-  meta = {
-    description = "Free, open source and cross-platform data visualization and analysis software accessible to everyone";
-    homepage = "https://labplot.kde.org";
-    license = with lib.licenses; [
-      asl20
-      bsd3
-      cc-by-30
-      cc0
-      gpl2Only
-      gpl2Plus
-      gpl3Only
-      gpl3Plus
-      lgpl3Plus
-      mit
-    ];
-    maintainers = [ ];
-    mainProgram = "labplot2";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/la/labplot/package.nix b/pkgs/by-name/la/labplot/package.nix
new file mode 100644
index 000000000000..83fb62803d2c
--- /dev/null
+++ b/pkgs/by-name/la/labplot/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  kdePackages,
+  qt6,
+  shared-mime-info,
+  bison,
+  flex,
+
+  gsl,
+
+  poppler,
+  fftw,
+  hdf5,
+  netcdf,
+  cfitsio,
+  libcerf,
+  zlib,
+  lz4,
+  readstat,
+  matio,
+  discount,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "labplot";
+  version = "2.12.1";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/labplot/labplot-${finalAttrs.version}.tar.xz";
+    hash = "sha256-4oFVv930DltvfEeRMTVW0eSBOARPIW8hDVFbn21sEGo=";
+  };
+
+  patches = [
+    # backport build fix
+    # FIXME: remove in next update
+    (fetchpatch {
+      url = "https://invent.kde.org/education/labplot/-/commit/c2db2ec28aa8958f7041ae5cd03ddae9f44e5aa3.diff";
+      hash = "sha256-0biKZXWMs5y1U9phAivEAbd2N4C/CiOKvk/QRAaPimo=";
+    })
+  ];
+
+  cmakeFlags = [
+    "-DQT_FIND_PRIVATE_MODULES=ON"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    kdePackages.extra-cmake-modules
+    shared-mime-info
+    bison
+    flex
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+
+    kdePackages.karchive
+    kdePackages.kcompletion
+    kdePackages.kconfig
+    kdePackages.kcoreaddons
+    kdePackages.kcrash
+    kdePackages.kdoctools
+    kdePackages.ki18n
+    kdePackages.kiconthemes
+    kdePackages.kio
+    kdePackages.knewstuff
+    kdePackages.kparts
+    kdePackages.ktextwidgets
+    kdePackages.kxmlgui
+
+    kdePackages.syntax-highlighting
+    gsl
+
+    kdePackages.poppler
+    fftw
+    hdf5
+    netcdf
+    cfitsio
+    libcerf
+    kdePackages.cantor
+    zlib
+    lz4
+    readstat
+    matio
+    qt6.qtserialport
+    discount
+  ];
+
+  meta = {
+    description = "Free, open source and cross-platform data visualization and analysis software accessible to everyone";
+    homepage = "https://labplot.kde.org";
+    license = with lib.licenses; [
+      asl20
+      bsd3
+      cc-by-30
+      cc0
+      gpl2Only
+      gpl2Plus
+      gpl3Only
+      gpl3Plus
+      lgpl3Plus
+      mit
+    ];
+    maintainers = [ ];
+    mainProgram = "labplot2";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d0e11e21108..8acde5818395 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10949,8 +10949,6 @@ with pkgs;
 
   blas-ilp64 = blas.override { isILP64 = true; };
 
-  labplot = kdePackages.callPackage ../applications/science/math/labplot { };
-
   lapack-ilp64 = lapack.override { isILP64 = true; };
 
   liblapack = lapack-reference;
