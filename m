From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flightgear: move to by-name and modernize
Date: Fri, 17 Oct 2025 21:51:11 +0000
Message-ID: <453052.patch.e41a5aeeb4fd@nixpkgs.nixlore.dev>
In-Reply-To: <453052@nixpkgs.nixlore.dev>
References: <453052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453052/commits/e41a5aeeb4fdb684406cc2eb9a47c7e565c39f75
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flightgear/openscenegraph-flightgear.nix  |  93 ++++++++++++++
 pkgs/by-name/fl/flightgear/package.nix        | 115 +++++++++++++++++
 pkgs/games/flightgear/default.nix             | 118 ------------------
 .../flightgear/openscenegraph-flightgear.nix  |  93 --------------
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 208 insertions(+), 213 deletions(-)
 create mode 100644 pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
 create mode 100644 pkgs/by-name/fl/flightgear/package.nix
 delete mode 100644 pkgs/games/flightgear/default.nix
 delete mode 100644 pkgs/games/flightgear/openscenegraph-flightgear.nix

diff --git a/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
new file mode 100644
index 000000000000..a78f6b887359
--- /dev/null
+++ b/pkgs/by-name/fl/flightgear/openscenegraph-flightgear.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  cmake,
+  doxygen,
+  fetchpatch,
+  fetchurl,
+  glib,
+  libxml2,
+  pcre,
+  zlib,
+  libjpeg,
+  giflib,
+  libtiff,
+  libpng,
+  curl,
+  freetype,
+  boost,
+  libGLU,
+  libGL,
+  libX11,
+  libXinerama,
+  libXrandr,
+}:
+
+stdenv.mkDerivation {
+  pname = "openscenegraph";
+  version = "2024-build";
+
+  src = fetchFromGitLab {
+    owner = "flightgear";
+    repo = "openscenegraph";
+    # release/2024-build as of 2025-08-08
+    rev = "a4ea8ec535cc969e31e2026b13be147dcb978689";
+    sha256 = "sha256-wnxm4G40j2e6Paqx0vfAR4s4L7esfCHcgxUJWNxk1SM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    doxygen
+  ];
+
+  buildInputs =
+    lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      libX11
+      libXinerama
+      libXrandr
+      libGLU
+      libGL
+    ]
+    ++ [
+      glib
+      libxml2
+      pcre
+      zlib
+      libjpeg
+      giflib
+      libtiff
+      libpng
+      curl
+      freetype
+      boost
+    ];
+
+  patches = [
+    (fetchpatch {
+      name = "opencascade-api-patch";
+      url = "https://github.com/openscenegraph/OpenSceneGraph/commit/bc2daf9b3239c42d7e51ecd7947d31a92a7dc82b.patch";
+      hash = "sha256-VR8YKOV/YihB5eEGZOGaIfJNrig1EPS/PJmpKsK284c=";
+    })
+    # Fix compiling with libtiff when libtiff is compiled using CMake
+    (fetchurl {
+      url = "https://github.com/openscenegraph/OpenSceneGraph/commit/9da8d428f6666427c167b951b03edd21708e1f43.patch";
+      hash = "sha256-YGG/DIHU1f6StbeerZoZrNDm348wYB3ydmVIIGTM7fU=";
+    })
+  ];
+
+  cmakeFlags = [ "-DBUILD_OSG_APPLICATIONS=OFF" ];
+
+  meta = with lib; {
+    description = "3D graphics toolkit";
+    homepage = "http://www.openscenegraph.org/";
+    maintainers = with maintainers; [
+      aanderse
+      raskin
+    ];
+    platforms = with platforms; linux ++ darwin;
+    license = "OpenSceneGraph Public License - free LGPL-based license";
+  };
+}
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
new file mode 100644
index 000000000000..e7dff70ac77d
--- /dev/null
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  callPackage,
+  libglut,
+  freealut,
+  libGLU,
+  libGL,
+  libICE,
+  libjpeg,
+  openal,
+  plib,
+  libSM,
+  libunwind,
+  libX11,
+  xorgproto,
+  libXext,
+  libXi,
+  libXmu,
+  libXt,
+  simgear,
+  zlib,
+  boost,
+  cmake,
+  libpng,
+  udev,
+  fltk13,
+  apr,
+  qt5,
+  glew,
+  curl,
+}:
+
+let
+  version = "2024.1.1";
+  data = stdenv.mkDerivation rec {
+    pname = "flightgear-data";
+    inherit version;
+
+    src = fetchFromGitLab {
+      owner = "flightgear";
+      repo = "fgdata";
+      tag = "v${version}";
+      hash = "sha256-PdqsIZw9mSrvnqqB/fVFjWPW9njhXLWR/2LQCMoBLQI=";
+    };
+
+    dontUnpack = true;
+
+    installPhase = ''
+      mkdir -p "$out/share/FlightGear"
+      cp ${src}/* -a "$out/share/FlightGear/"
+    '';
+  };
+  openscenegraph = callPackage ./openscenegraph-flightgear.nix { };
+in
+stdenv.mkDerivation rec {
+  pname = "flightgear";
+  # inheriting data for `nix-prefetch-url -A pkgs.flightgear.data.src`
+  inherit version data;
+
+  src = fetchFromGitLab {
+    owner = "flightgear";
+    repo = "flightgear";
+    tag = "v${version}";
+    hash = "sha256-h4N18VAbJGQSBKA+eEQxej5e5MEwAcZpvH+dpTypM+k=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libglut
+    freealut
+    libGLU
+    libGL
+    libICE
+    libjpeg
+    openal
+    openscenegraph
+    plib
+    libSM
+    libunwind
+    libX11
+    xorgproto
+    libXext
+    libXi
+    libXmu
+    libXt
+    (simgear.override { openscenegraph = openscenegraph; })
+    zlib
+    boost
+    libpng
+    udev
+    fltk13
+    apr
+    qt5.qtbase
+    qt5.qtquickcontrols2
+    glew
+    qt5.qtdeclarative
+    curl
+  ];
+
+  qtWrapperArgs = [ "--set FG_ROOT ${data}/share/FlightGear" ];
+
+  meta = {
+    description = "Flight simulator";
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+    hydraPlatforms = [ ]; # disabled from hydra because it's so big
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "fgfs";
+  };
+}
diff --git a/pkgs/games/flightgear/default.nix b/pkgs/games/flightgear/default.nix
deleted file mode 100644
index 42c793c335b6..000000000000
--- a/pkgs/games/flightgear/default.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  wrapQtAppsHook,
-  callPackage,
-  libglut,
-  freealut,
-  libGLU,
-  libGL,
-  libICE,
-  libjpeg,
-  openal,
-  plib,
-  libSM,
-  libunwind,
-  libX11,
-  xorgproto,
-  libXext,
-  libXi,
-  libXmu,
-  libXt,
-  simgear,
-  zlib,
-  boost,
-  cmake,
-  libpng,
-  udev,
-  fltk13,
-  apr,
-  qtbase,
-  qtquickcontrols2,
-  qtdeclarative,
-  glew,
-  curl,
-}:
-
-let
-  version = "2024.1.1";
-  data = stdenv.mkDerivation rec {
-    pname = "flightgear-data";
-    inherit version;
-
-    src = fetchFromGitLab {
-      owner = "flightgear";
-      repo = "fgdata";
-      tag = "v${version}";
-      hash = "sha256-PdqsIZw9mSrvnqqB/fVFjWPW9njhXLWR/2LQCMoBLQI=";
-    };
-
-    dontUnpack = true;
-
-    installPhase = ''
-      mkdir -p "$out/share/FlightGear"
-      cp ${src}/* -a "$out/share/FlightGear/"
-    '';
-  };
-  openscenegraph = callPackage ./openscenegraph-flightgear.nix { };
-in
-stdenv.mkDerivation rec {
-  pname = "flightgear";
-  # inheriting data for `nix-prefetch-url -A pkgs.flightgear.data.src`
-  inherit version data;
-
-  src = fetchFromGitLab {
-    owner = "flightgear";
-    repo = "flightgear";
-    tag = "v${version}";
-    hash = "sha256-h4N18VAbJGQSBKA+eEQxej5e5MEwAcZpvH+dpTypM+k=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    libglut
-    freealut
-    libGLU
-    libGL
-    libICE
-    libjpeg
-    openal
-    openscenegraph
-    plib
-    libSM
-    libunwind
-    libX11
-    xorgproto
-    libXext
-    libXi
-    libXmu
-    libXt
-    (simgear.override { openscenegraph = openscenegraph; })
-    zlib
-    boost
-    libpng
-    udev
-    fltk13
-    apr
-    qtbase
-    qtquickcontrols2
-    glew
-    qtdeclarative
-    curl
-  ];
-
-  qtWrapperArgs = [ "--set FG_ROOT ${data}/share/FlightGear" ];
-
-  meta = with lib; {
-    description = "Flight simulator";
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
-    hydraPlatforms = [ ]; # disabled from hydra because it's so big
-    license = licenses.gpl2Plus;
-    mainProgram = "fgfs";
-  };
-}
diff --git a/pkgs/games/flightgear/openscenegraph-flightgear.nix b/pkgs/games/flightgear/openscenegraph-flightgear.nix
deleted file mode 100644
index a78f6b887359..000000000000
--- a/pkgs/games/flightgear/openscenegraph-flightgear.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  pkg-config,
-  cmake,
-  doxygen,
-  fetchpatch,
-  fetchurl,
-  glib,
-  libxml2,
-  pcre,
-  zlib,
-  libjpeg,
-  giflib,
-  libtiff,
-  libpng,
-  curl,
-  freetype,
-  boost,
-  libGLU,
-  libGL,
-  libX11,
-  libXinerama,
-  libXrandr,
-}:
-
-stdenv.mkDerivation {
-  pname = "openscenegraph";
-  version = "2024-build";
-
-  src = fetchFromGitLab {
-    owner = "flightgear";
-    repo = "openscenegraph";
-    # release/2024-build as of 2025-08-08
-    rev = "a4ea8ec535cc969e31e2026b13be147dcb978689";
-    sha256 = "sha256-wnxm4G40j2e6Paqx0vfAR4s4L7esfCHcgxUJWNxk1SM=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    doxygen
-  ];
-
-  buildInputs =
-    lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      libX11
-      libXinerama
-      libXrandr
-      libGLU
-      libGL
-    ]
-    ++ [
-      glib
-      libxml2
-      pcre
-      zlib
-      libjpeg
-      giflib
-      libtiff
-      libpng
-      curl
-      freetype
-      boost
-    ];
-
-  patches = [
-    (fetchpatch {
-      name = "opencascade-api-patch";
-      url = "https://github.com/openscenegraph/OpenSceneGraph/commit/bc2daf9b3239c42d7e51ecd7947d31a92a7dc82b.patch";
-      hash = "sha256-VR8YKOV/YihB5eEGZOGaIfJNrig1EPS/PJmpKsK284c=";
-    })
-    # Fix compiling with libtiff when libtiff is compiled using CMake
-    (fetchurl {
-      url = "https://github.com/openscenegraph/OpenSceneGraph/commit/9da8d428f6666427c167b951b03edd21708e1f43.patch";
-      hash = "sha256-YGG/DIHU1f6StbeerZoZrNDm348wYB3ydmVIIGTM7fU=";
-    })
-  ];
-
-  cmakeFlags = [ "-DBUILD_OSG_APPLICATIONS=OFF" ];
-
-  meta = with lib; {
-    description = "3D graphics toolkit";
-    homepage = "http://www.openscenegraph.org/";
-    maintainers = with maintainers; [
-      aanderse
-      raskin
-    ];
-    platforms = with platforms; linux ++ darwin;
-    license = "OpenSceneGraph Public License - free LGPL-based license";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfb14a45b91d..e27102d88118 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13382,8 +13382,6 @@ with pkgs;
 
   factorio-utils = callPackage ../by-name/fa/factorio/utils.nix { };
 
-  flightgear = libsForQt5.callPackage ../games/flightgear { };
-
   freeciv = callPackage ../by-name/fr/freeciv/package.nix {
     sdl2Client = false;
     gtkClient = true;
