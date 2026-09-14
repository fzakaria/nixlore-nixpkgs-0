From: "rokokol" <git@rokokol.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bambu-studio, orca-slicer: move withNvidiaGLWorkaround into symlinkJoin
Date: Mon, 14 Sep 2026 22:40:06 +0000
Message-ID: <563362.patch.a4931fc8551a@nixpkgs.nixlore.dev>
In-Reply-To: <563362@nixpkgs.nixlore.dev>
References: <563362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563362/commits/a4931fc8551a65f99c065265091ccb353b1355e2
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flag injected the GL vendor env vars in preFixup, which rehashed
the whole derivation.  Flipping it then rebuilt the package from
source even when the binary cache served the stock build (both are
huge C++ codebases; a parallel rebuild OOMs machines without swap).

Move the flag to a symlinkJoin wrapper instead: enabling it now
builds only a small wrapper, sharing the unchanged package.  The
package derivation itself only loses a whitespace-only line from the
preFixup script, which the flag no longer gates, so the wrapper's
env matches the previous workaround exactly.

Assisted-by: OpenCode:gpt-5.6-sol (mostly)
---
 pkgs/by-name/ba/bambu-studio/package.nix | 348 +++++++++++----------
 pkgs/by-name/or/orca-slicer/package.nix  | 377 ++++++++++++-----------
 2 files changed, 374 insertions(+), 351 deletions(-)

diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index a1ecd28f0552..a2be299c3931 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -28,6 +28,7 @@
   libpng,
   libsecret,
   makeFontsConf,
+  makeWrapper,
   libnoise,
   mpfr,
   nanum,
@@ -36,6 +37,7 @@
   openvdb,
   openexr,
   opencv,
+  symlinkJoin,
   systemd,
   onetbb,
   webkitgtk_4_1,
@@ -66,193 +68,203 @@ let
   fontsConf = makeFontsConf { fontDirectories = [ nanum ]; };
 
   caBundle = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bambu-studio";
-  version = "02.08.00.50";
 
-  src = fetchFromGitHub {
-    owner = "bambulab";
-    repo = "BambuStudio";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-zIizozfZkaXo5wymuBFBCUu/lu+FyYTpa4+3SoC2x7k=";
-  };
+  package = stdenv.mkDerivation (finalAttrs: {
+    pname = "bambu-studio";
+    version = "02.08.00.50";
 
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
+    src = fetchFromGitHub {
+      owner = "bambulab";
+      repo = "BambuStudio";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-zIizozfZkaXo5wymuBFBCUu/lu+FyYTpa4+3SoC2x7k=";
+    };
 
-  buildInputs = [
-    assimp
-    boost183
-    cereal
-    cgal_5
-    curl
-    dbus
-    eigen
-    expat
-    ffmpeg
-    glew
-    glfw
-    glib
-    glib-networking
-    gmp
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-good
-    gtk3
-    hicolor-icon-theme
-    libpng
-    libsecret
-    libnoise
-    mpfr
-    nlopt
-    opencascade-occt_7_6
-    openexr
-    openvdb
-    onetbb
-    webkitgtk_4_1
-    wxGTK'
-    libx11
-    libharu
-    opencv
-  ]
-  ++ lib.optionals withSystemd [ systemd ]
-  ++ finalAttrs.checkInputs;
+    nativeBuildInputs = [
+      cmake
+      ninja
+      pkg-config
+      wrapGAppsHook3
+    ];
 
-  patches = [
-    # Fix for webkitgtk linking
-    ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
-    # Fix an issue with
-    ./patches/dont-link-opencv-world-bambu.patch
-    # Don't link osmesa
-    ./patches/no-osmesa.patch
-    # Don't link cereal
-    ./patches/no-cereal.patch
-    # Cmake 4 support
-    ./patches/cmake.patch
-    # Disable nodejs
-    ./patches/no-device-web-node-download.patch
-  ];
+    buildInputs = [
+      assimp
+      boost183
+      cereal
+      cgal_5
+      curl
+      dbus
+      eigen
+      expat
+      ffmpeg
+      glew
+      glfw
+      glib
+      glib-networking
+      gmp
+      gst_all_1.gstreamer
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-bad
+      gst_all_1.gst-plugins-good
+      gtk3
+      hicolor-icon-theme
+      libpng
+      libsecret
+      libnoise
+      mpfr
+      nlopt
+      opencascade-occt_7_6
+      openexr
+      openvdb
+      onetbb
+      webkitgtk_4_1
+      wxGTK'
+      libx11
+      libharu
+      opencv
+    ]
+    ++ lib.optionals withSystemd [ systemd ]
+    ++ finalAttrs.checkInputs;
 
-  postPatch =
-    # Since version 2.5.0 of nlopt we need to link to libnlopt, as libnlopt_cxx
-    # now seems to be integrated into the main lib.
-    ''
-      substituteInPlace cmake/modules/FindNLopt.cmake \
-        --replace-fail "nlopt_cxx" "nlopt"
-    ''
-    # Fix libharu include
-    + ''
-      substituteInPlace src/slic3r/GUI/Overview/AssemblyStepsUtils.cpp \
-        --replace-fail \
-          "#include <hpdf/hpdf.h>" \
-          "#include <hpdf.h>"
-    '';
+    patches = [
+      # Fix for webkitgtk linking
+      ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
+      # Fix an issue with
+      ./patches/dont-link-opencv-world-bambu.patch
+      # Don't link osmesa
+      ./patches/no-osmesa.patch
+      # Don't link cereal
+      ./patches/no-cereal.patch
+      # Cmake 4 support
+      ./patches/cmake.patch
+      # Disable nodejs
+      ./patches/no-device-web-node-download.patch
+    ];
 
-  doCheck = true;
-  checkInputs = [ gtest ];
+    postPatch =
+      # Since version 2.5.0 of nlopt we need to link to libnlopt, as libnlopt_cxx
+      # now seems to be integrated into the main lib.
+      ''
+        substituteInPlace cmake/modules/FindNLopt.cmake \
+          --replace-fail "nlopt_cxx" "nlopt"
+      ''
+      # Fix libharu include
+      + ''
+        substituteInPlace src/slic3r/GUI/Overview/AssemblyStepsUtils.cpp \
+          --replace-fail \
+            "#include <hpdf/hpdf.h>" \
+            "#include <hpdf.h>"
+      '';
 
-  separateDebugInfo = true;
+    doCheck = true;
+    checkInputs = [ gtest ];
 
-  env = {
-    # The build system uses custom logic - defined in
-    # cmake/modules/FindNLopt.cmake in the package source - for finding the nlopt
-    # library, which doesn't pick up the package in the nix store.  We
-    # additionally need to set the path via the NLOPT environment variable.
-    NLOPT = nlopt;
+    separateDebugInfo = true;
 
-    NIX_CFLAGS_COMPILE = toString [
-      "-DBOOST_TIMER_ENABLE_DEPRECATED"
-      # Disable compiler warnings that clutter the build log.
-      # It seems to be a known issue for Eigen:
-      # http://eigen.tuxfamily.org/bz/show_bug.cgi?id=1221
-      "-Wno-ignored-attributes"
-      "-I${opencv}/include/opencv4"
-    ];
+    env = {
+      # The build system uses custom logic - defined in
+      # cmake/modules/FindNLopt.cmake in the package source - for finding the nlopt
+      # library, which doesn't pick up the package in the nix store.  We
+      # additionally need to set the path via the NLOPT environment variable.
+      NLOPT = nlopt;
 
-    # prusa-slicer uses dlopen on `libudev.so` at runtime
-    NIX_LDFLAGS = lib.optionalString withSystemd "-ludev" + " -L${opencv}/lib -lopencv_imgcodecs";
-  };
+      NIX_CFLAGS_COMPILE = toString [
+        "-DBOOST_TIMER_ENABLE_DEPRECATED"
+        # Disable compiler warnings that clutter the build log.
+        # It seems to be a known issue for Eigen:
+        # http://eigen.tuxfamily.org/bz/show_bug.cgi?id=1221
+        "-Wno-ignored-attributes"
+        "-I${opencv}/include/opencv4"
+      ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "SLIC3R_STATIC" false)
-    (lib.cmakeBool "SLIC3R_FHS" true)
-    (lib.cmakeFeature "SLIC3R_GTK" "3")
+      # prusa-slicer uses dlopen on `libudev.so` at runtime
+      NIX_LDFLAGS = lib.optionalString withSystemd "-ludev" + " -L${opencv}/lib -lopencv_imgcodecs";
+    };
 
-    # Skips installing ffmpeg, since we BYO.
-    (lib.cmakeBool "FLATPAK" true)
+    cmakeFlags = [
+      (lib.cmakeBool "SLIC3R_STATIC" false)
+      (lib.cmakeBool "SLIC3R_FHS" true)
+      (lib.cmakeFeature "SLIC3R_GTK" "3")
 
-    # Substituted into `#define BBL_x @value@`; must be integer literals.
-    (lib.cmakeFeature "BBL_RELEASE_TO_PUBLIC" "1")
-    (lib.cmakeFeature "BBL_INTERNAL_TESTING" "0")
-    (lib.cmakeBool "DEP_WX_GTK3" true)
-    (lib.cmakeBool "SLIC3R_BUILD_TESTS" false)
-    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DBOOST_LOG_DYN_LINK")
+      # Skips installing ffmpeg, since we BYO.
+      (lib.cmakeBool "FLATPAK" true)
 
-    (lib.cmakeFeature "LIBNOISE_INCLUDE_DIR" "${lib.getInclude libnoise}/include/noise")
-    (lib.cmakeFeature "LIBNOISE_LIBRARY" "${lib.getLib libnoise}/lib/libnoise-static.a")
-  ];
+      # Substituted into `#define BBL_x @value@`; must be integer literals.
+      (lib.cmakeFeature "BBL_RELEASE_TO_PUBLIC" "1")
+      (lib.cmakeFeature "BBL_INTERNAL_TESTING" "0")
+      (lib.cmakeBool "DEP_WX_GTK3" true)
+      (lib.cmakeBool "SLIC3R_BUILD_TESTS" false)
+      (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DBOOST_LOG_DYN_LINK")
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "$out/lib"
+      (lib.cmakeFeature "LIBNOISE_INCLUDE_DIR" "${lib.getInclude libnoise}/include/noise")
+      (lib.cmakeFeature "LIBNOISE_LIBRARY" "${lib.getLib libnoise}/lib/libnoise-static.a")
+    ];
 
-      # Fixes intermittent crash
-      # The upstream setup links in glew statically
-      --prefix LD_PRELOAD : "${glew.out}/lib/libGLEW.so"
+    preFixup = ''
+      gappsWrapperArgs+=(
+        --prefix LD_LIBRARY_PATH : "$out/lib"
 
-      # plugin libcurl + main HTTPS need explicit CA bundle.
-      # https://github.com/NixOS/nixpkgs/issues/498307
-      --set-default SSL_CERT_FILE ${caBundle}
-      --set-default CURL_CA_BUNDLE ${caBundle}
+        # Fixes intermittent crash
+        # The upstream setup links in glew statically
+        --prefix LD_PRELOAD : "${glew.out}/lib/libGLEW.so"
 
-      # WebKit OAuth callback fails with DMA-BUF compositing.
-      # https://github.com/NixOS/nixpkgs/issues/498307
-      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
-      --set WEBKIT_DISABLE_DMABUF_RENDERER 1
+        # plugin libcurl + main HTTPS need explicit CA bundle.
+        # https://github.com/NixOS/nixpkgs/issues/498307
+        --set-default SSL_CERT_FILE ${caBundle}
+        --set-default CURL_CA_BUNDLE ${caBundle}
 
-      --set FONTCONFIG_FILE "${fontsConf}"
+        # WebKit OAuth callback fails with DMA-BUF compositing.
+        # https://github.com/NixOS/nixpkgs/issues/498307
+        --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+        --set WEBKIT_DISABLE_DMABUF_RENDERER 1
 
-      ${lib.optionalString withNvidiaGLWorkaround ''
-        --set __GLX_VENDOR_LIBRARY_NAME mesa
-        --set __EGL_VENDOR_LIBRARY_FILENAMES /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json
-        --set MESA_LOADER_DRIVER_OVERRIDE zink
-        --set GALLIUM_DRIVER zink
-      ''}
-    )
-  '';
+        --set FONTCONFIG_FILE "${fontsConf}"
 
-  # needed to prevent collisions between the LICENSE.txt files of
-  # bambu-studio and orca-slicer.
-  postInstall = ''
-    mv $out/LICENSE.txt $out/share/BambuStudio/LICENSE.txt
-    mv $out/README.md $out/share/BambuStudio/README.md
-  '';
+      )
+    '';
 
-  meta = {
-    description = "PC Software for BambuLab's 3D printers";
-    homepage = "https://github.com/bambulab/BambuStudio";
-    changelog = "https://github.com/bambulab/BambuStudio/releases/tag/v${finalAttrs.version}";
-    license = with lib.licenses; [
-      agpl3Plus
-      # Bambu Studio downloads and dlopens a proprietary networking library
-      # at first launch whose corresponding source is not provided. SFC ruled
-      # this an ongoing AGPLv3 violation; see:
-      # https://github.com/NixOS/nixpkgs/issues/415821
-      # https://sfconservancy.org/news/2026/may/18/bambu-studio-3d-printer-agpl-violation-response/
-      unfree
-    ];
-    maintainers = with lib.maintainers; [
-      zhaofengli
-      dsluijk
-      miniharinn
-    ];
-    mainProgram = "bambu-studio";
-    platforms = lib.platforms.linux;
-  };
-})
+    # needed to prevent collisions between the LICENSE.txt files of
+    # bambu-studio and orca-slicer.
+    postInstall = ''
+      mv $out/LICENSE.txt $out/share/BambuStudio/LICENSE.txt
+      mv $out/README.md $out/share/BambuStudio/README.md
+    '';
+
+    meta = {
+      description = "PC Software for BambuLab's 3D printers";
+      homepage = "https://github.com/bambulab/BambuStudio";
+      changelog = "https://github.com/bambulab/BambuStudio/releases/tag/v${finalAttrs.version}";
+      license = with lib.licenses; [
+        agpl3Plus
+        # Bambu Studio downloads and dlopens a proprietary networking library
+        # at first launch whose corresponding source is not provided. SFC ruled
+        # this an ongoing AGPLv3 violation; see:
+        # https://github.com/NixOS/nixpkgs/issues/415821
+        # https://sfconservancy.org/news/2026/may/18/bambu-studio-3d-printer-agpl-violation-response/
+        unfree
+      ];
+      maintainers = with lib.maintainers; [
+        zhaofengli
+        dsluijk
+        miniharinn
+      ];
+      mainProgram = "bambu-studio";
+      platforms = lib.platforms.linux;
+    };
+  });
+in
+if withNvidiaGLWorkaround then
+  symlinkJoin {
+    inherit (package) meta name;
+    paths = [ package ];
+    nativeBuildInputs = [ makeWrapper ];
+    postBuild = ''
+      wrapProgram $out/bin/bambu-studio \
+        --set __GLX_VENDOR_LIBRARY_NAME mesa \
+        --set __EGL_VENDOR_LIBRARY_FILENAMES /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json \
+        --set MESA_LOADER_DRIVER_OVERRIDE zink \
+        --set GALLIUM_DRIVER zink
+    '';
+  }
+else
+  package
diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 50cbdeffc260..ea3cbd778d25 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -39,6 +39,8 @@
   wxwidgets_3_3,
   libx11,
   libnoise,
+  makeWrapper,
+  symlinkJoin,
   withSystemd ? clangStdenv.hostPlatform.isLinux,
   withNvidiaGLWorkaround ? false,
 }:
@@ -57,190 +59,199 @@ let
           "--enable-secretstore"
         ];
       });
-in
-# Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
-# on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
-# with --cores 32 on clang).
-clangStdenv.mkDerivation (finalAttrs: {
-  pname = "orca-slicer";
-  version = "2.4.2";
-
-  src = fetchFromGitHub {
-    owner = "OrcaSlicer";
-    repo = "OrcaSlicer";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-gUwLC0XkeohEdL0EScdOrA8MWXGuR8kUfezoQsk9i/A=";
-  };
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapGAppsHook3
-    wxGTK'
-  ];
-
-  buildInputs = [
-    binutils
-    (boost186.override {
-      enableShared = true;
-      enableStatic = false;
-      extraFeatures = [
-        "log"
-        "thread"
-        "filesystem"
-      ];
-    })
-    boost186.dev
-    cereal
-    cgal_5
-    curl
-    dbus
-    draco
-    eigen_5
-    expat
-    ffmpeg
-    gcc-unwrapped
-    glew
-    glfw
-    glib
-    glib-networking
-    gmp
-    gst_all_1.gstreamer
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
-    gtk3
-    hicolor-icon-theme
-    libsecret
-    libpng
-    mpfr
-    nlopt
-    opencascade-occt_7_6
-    openvdb
-    onetbb
-    webkitgtk_4_1
-    wxGTK'
-    libx11
-    opencv.cxxdev
-    libnoise
-  ]
-  ++ lib.optionals withSystemd [ systemd ]
-  ++ finalAttrs.checkInputs;
-
-  patches = [
-    # Fix for webkitgtk linking
-    ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
-    # Link opencv_core and opencv_imgproc instead of opencv_world
-    ./patches/dont-link-opencv-world-orca.patch
-    # The changeset from https://github.com/OrcaSlicer/OrcaSlicer/pull/7650, can be removed when that PR gets merged
-    # Allows disabling the update nag screen
-    (fetchpatch {
-      name = "pr-7650-configurable-update-check.patch";
-      url = "https://github.com/OrcaSlicer/OrcaSlicer/commit/300df7c99b0a2173f645c8bf40e8758eb5f2c486.patch";
-      hash = "sha256-hgQeagPhS3aNQoFSq0S+Ch60ygm81uHMIvGopw/AZT8=";
-    })
-
-    # Pick https://github.com/prusa3d/PrusaSlicer/pull/14207 to remove unused and insecure ilmbase dependency
-    ./patches/no-ilmbase.patch
-  ];
-
-  doCheck = true;
-  checkInputs = [ gtest ];
-
-  separateDebugInfo = true;
-
-  env = {
-    NLOPT = nlopt;
-
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-ignored-attributes"
-      "-I${opencv.out}/include/opencv4"
-      "-Wno-error=incompatible-pointer-types"
-      "-Wno-error=format-security"
-      "-Wno-uninitialized"
-      "-Wno-unused-result"
-      "-Wno-deprecated-declarations"
-      "-Wno-format-overflow"
-      "-DBOOST_ALLOW_DEPRECATED_HEADERS"
-      "-DBOOST_MATH_DISABLE_STD_FPCLASSIFY"
-      "-DBOOST_MATH_NO_LONG_DOUBLE_MATH_FUNCTIONS"
-      "-DBOOST_MATH_DISABLE_FLOAT128"
-      "-DBOOST_MATH_NO_QUAD_SUPPORT"
-      "-DBOOST_MATH_MAX_FLOAT128_DIGITS=0"
-      "-DBOOST_CSTDFLOAT_NO_LIBQUADMATH_SUPPORT"
-      "-DBOOST_MATH_DISABLE_FLOAT128_BUILTIN_FPCLASSIFY"
+  # Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
+  # on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
+  # with --cores 32 on clang).
+  package = clangStdenv.mkDerivation (finalAttrs: {
+    pname = "orca-slicer";
+    version = "2.4.2";
+
+    src = fetchFromGitHub {
+      owner = "OrcaSlicer";
+      repo = "OrcaSlicer";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-gUwLC0XkeohEdL0EScdOrA8MWXGuR8kUfezoQsk9i/A=";
+    };
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+      wrapGAppsHook3
+      wxGTK'
     ];
 
-    NIX_LDFLAGS = toString [
-      (lib.optionalString withSystemd "-ludev")
-      "-L${boost186}/lib"
-      "-lboost_log"
-      "-lboost_log_setup"
+    buildInputs = [
+      binutils
+      (boost186.override {
+        enableShared = true;
+        enableStatic = false;
+        extraFeatures = [
+          "log"
+          "thread"
+          "filesystem"
+        ];
+      })
+      boost186.dev
+      cereal
+      cgal_5
+      curl
+      dbus
+      draco
+      eigen_5
+      expat
+      ffmpeg
+      gcc-unwrapped
+      glew
+      glfw
+      glib
+      glib-networking
+      gmp
+      gst_all_1.gstreamer
+      gst_all_1.gst-plugins-base
+      gst_all_1.gst-plugins-bad
+      (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
+      gtk3
+      hicolor-icon-theme
+      libsecret
+      libpng
+      mpfr
+      nlopt
+      opencascade-occt_7_6
+      openvdb
+      onetbb
+      webkitgtk_4_1
+      wxGTK'
+      libx11
+      opencv.cxxdev
+      libnoise
+    ]
+    ++ lib.optionals withSystemd [ systemd ]
+    ++ finalAttrs.checkInputs;
+
+    patches = [
+      # Fix for webkitgtk linking
+      ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
+      # Link opencv_core and opencv_imgproc instead of opencv_world
+      ./patches/dont-link-opencv-world-orca.patch
+      # The changeset from https://github.com/OrcaSlicer/OrcaSlicer/pull/7650, can be removed when that PR gets merged
+      # Allows disabling the update nag screen
+      (fetchpatch {
+        name = "pr-7650-configurable-update-check.patch";
+        url = "https://github.com/OrcaSlicer/OrcaSlicer/commit/300df7c99b0a2173f645c8bf40e8758eb5f2c486.patch";
+        hash = "sha256-hgQeagPhS3aNQoFSq0S+Ch60ygm81uHMIvGopw/AZT8=";
+      })
+
+      # Pick https://github.com/prusa3d/PrusaSlicer/pull/14207 to remove unused and insecure ilmbase dependency
+      ./patches/no-ilmbase.patch
     ];
-  };
-
-  prePatch = ''
-    sed -i 's|nlopt_cxx|nlopt|g' cmake/modules/FindNLopt.cmake
-    sed -i 's|"libnoise/noise.h"|"noise/noise.h"|' src/libslic3r/PerimeterGenerator.cpp
-    sed -i 's|"libnoise/noise.h"|"noise/noise.h"|' src/libslic3r/Feature/FuzzySkin/FuzzySkin.cpp
-  '';
-
-  cmakeFlags = [
-    (lib.cmakeBool "SLIC3R_STATIC" false)
-    (lib.cmakeBool "SLIC3R_FHS" true)
-    (lib.cmakeFeature "SLIC3R_GTK" "3")
-    (lib.cmakeBool "BBL_RELEASE_TO_PUBLIC" true)
-    (lib.cmakeBool "BBL_INTERNAL_TESTING" false)
-    (lib.cmakeBool "SLIC3R_BUILD_TESTS" false)
-    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DGL_SILENCE_DEPRECATION")
-    (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-Wl,--no-as-needed")
-    (lib.cmakeBool "ORCA_VERSION_CHECK_DEFAULT" false)
-    (lib.cmakeFeature "LIBNOISE_INCLUDE_DIR" "${libnoise}/include")
-    (lib.cmakeFeature "LIBNOISE_LIBRARY_RELEASE" "${libnoise}/lib/libnoise-static.a")
-    "-Wno-dev"
-  ];
-
-  # Generate translation files
-  postBuild = "( cd .. && ./scripts/run_gettext.sh )";
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "$out/lib:${
-        lib.makeLibraryPath [
-          glew
-        ]
-      }"
-      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
-      ${lib.optionalString withNvidiaGLWorkaround ''
-        --set __GLX_VENDOR_LIBRARY_NAME mesa
-        --set __EGL_VENDOR_LIBRARY_FILENAMES /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json
-        --set MESA_LOADER_DRIVER_OVERRIDE zink
-        --set GALLIUM_DRIVER zink
-        --set WEBKIT_DISABLE_DMABUF_RENDERER 1
-      ''}
-    )
-  '';
-
-  postInstall = ''
-    rm $out/LICENSE.txt
-  '';
-
-  meta = {
-    description = "G-code generator for 3D printers (Bambu, Prusa, Voron, VzBot, RatRig, Creality, etc.)";
-    homepage = "https://github.com/OrcaSlicer/OrcaSlicer";
-    changelog = "https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [
-      zhaofengli
-      ovlach
-      pinpox
-      liberodark
-      zraexy
+
+    doCheck = true;
+    checkInputs = [ gtest ];
+
+    separateDebugInfo = true;
+
+    env = {
+      NLOPT = nlopt;
+
+      NIX_CFLAGS_COMPILE = toString [
+        "-Wno-ignored-attributes"
+        "-I${opencv.out}/include/opencv4"
+        "-Wno-error=incompatible-pointer-types"
+        "-Wno-error=format-security"
+        "-Wno-uninitialized"
+        "-Wno-unused-result"
+        "-Wno-deprecated-declarations"
+        "-Wno-format-overflow"
+        "-DBOOST_ALLOW_DEPRECATED_HEADERS"
+        "-DBOOST_MATH_DISABLE_STD_FPCLASSIFY"
+        "-DBOOST_MATH_NO_LONG_DOUBLE_MATH_FUNCTIONS"
+        "-DBOOST_MATH_DISABLE_FLOAT128"
+        "-DBOOST_MATH_NO_QUAD_SUPPORT"
+        "-DBOOST_MATH_MAX_FLOAT128_DIGITS=0"
+        "-DBOOST_CSTDFLOAT_NO_LIBQUADMATH_SUPPORT"
+        "-DBOOST_MATH_DISABLE_FLOAT128_BUILTIN_FPCLASSIFY"
+      ];
+
+      NIX_LDFLAGS = toString [
+        (lib.optionalString withSystemd "-ludev")
+        "-L${boost186}/lib"
+        "-lboost_log"
+        "-lboost_log_setup"
+      ];
+    };
+
+    prePatch = ''
+      sed -i 's|nlopt_cxx|nlopt|g' cmake/modules/FindNLopt.cmake
+      sed -i 's|"libnoise/noise.h"|"noise/noise.h"|' src/libslic3r/PerimeterGenerator.cpp
+      sed -i 's|"libnoise/noise.h"|"noise/noise.h"|' src/libslic3r/Feature/FuzzySkin/FuzzySkin.cpp
+    '';
+
+    cmakeFlags = [
+      (lib.cmakeBool "SLIC3R_STATIC" false)
+      (lib.cmakeBool "SLIC3R_FHS" true)
+      (lib.cmakeFeature "SLIC3R_GTK" "3")
+      (lib.cmakeBool "BBL_RELEASE_TO_PUBLIC" true)
+      (lib.cmakeBool "BBL_INTERNAL_TESTING" false)
+      (lib.cmakeBool "SLIC3R_BUILD_TESTS" false)
+      (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DGL_SILENCE_DEPRECATION")
+      (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-Wl,--no-as-needed")
+      (lib.cmakeBool "ORCA_VERSION_CHECK_DEFAULT" false)
+      (lib.cmakeFeature "LIBNOISE_INCLUDE_DIR" "${libnoise}/include")
+      (lib.cmakeFeature "LIBNOISE_LIBRARY_RELEASE" "${libnoise}/lib/libnoise-static.a")
+      "-Wno-dev"
     ];
-    mainProgram = "orca-slicer";
-    platforms = lib.platforms.linux;
-  };
-})
+
+    # Generate translation files
+    postBuild = "( cd .. && ./scripts/run_gettext.sh )";
+
+    preFixup = ''
+      gappsWrapperArgs+=(
+        --prefix LD_LIBRARY_PATH : "$out/lib:${
+          lib.makeLibraryPath [
+            glew
+          ]
+        }"
+        --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+      )
+    '';
+
+    postInstall = ''
+      rm $out/LICENSE.txt
+    '';
+
+    meta = {
+      description = "G-code generator for 3D printers (Bambu, Prusa, Voron, VzBot, RatRig, Creality, etc.)";
+      homepage = "https://github.com/OrcaSlicer/OrcaSlicer";
+      changelog = "https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v${finalAttrs.version}";
+      license = lib.licenses.agpl3Only;
+      maintainers = with lib.maintainers; [
+        zhaofengli
+        ovlach
+        pinpox
+        liberodark
+        zraexy
+      ];
+      mainProgram = "orca-slicer";
+      platforms = lib.platforms.linux;
+    };
+  });
+in
+if withNvidiaGLWorkaround then
+  symlinkJoin {
+    inherit (package) meta name;
+    paths = [ package ];
+    nativeBuildInputs = [ makeWrapper ];
+    postBuild = ''
+      wrapProgram $out/bin/orca-slicer \
+        --set __GLX_VENDOR_LIBRARY_NAME mesa \
+        --set __EGL_VENDOR_LIBRARY_FILENAMES /run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json \
+        --set MESA_LOADER_DRIVER_OVERRIDE zink \
+        --set GALLIUM_DRIVER zink \
+        --set WEBKIT_DISABLE_DMABUF_RENDERER 1
+    '';
+  }
+else
+  package
