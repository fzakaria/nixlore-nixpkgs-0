From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/32] fltk_{1_3,1_4}: move to pkgs/by-name, rename from fltk{13,14}
Date: Mon, 12 Jan 2026 16:31:38 +0000
Message-ID: <479415.patch.1dbd8e14ef6f@nixpkgs.nixlore.dev>
In-Reply-To: <479415@nixpkgs.nixlore.dev>
References: <479415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479415/commits/1dbd8e14ef6fa8235e5e3800cb43238ee1b9b001
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds

Sorry this changes the "do not edit" haskell file.
How is someone supposed to rename packages that are used in there if
you first have to change the mapping in the cabal2nix repo?
---
 pkgs/applications/audio/lmms/default.nix      |   4 +-
 pkgs/applications/radio/fldigi/default.nix    |   4 +-
 pkgs/by-name/af/afterstep/package.nix         |   4 +-
 pkgs/by-name/al/alsa-tools/package.nix        |   4 +-
 pkgs/by-name/bu/butt/package.nix              |   4 +-
 pkgs/by-name/fl/flamp/package.nix             |   4 +-
 pkgs/by-name/fl/flightgear/package.nix        |   4 +-
 pkgs/by-name/fl/fllog/package.nix             |   6 +-
 pkgs/by-name/fl/flmsg/package.nix             |   4 +-
 pkgs/by-name/fl/flpsed/package.nix            |   6 +-
 pkgs/by-name/fl/flrig/package.nix             |   6 +-
 pkgs/by-name/fl/fltk_1_3/nsosv.patch          |  20 ++
 pkgs/by-name/fl/fltk_1_3/package.nix          | 200 ++++++++++++++++
 pkgs/by-name/fl/fltk_1_4/package.nix          | 221 ++++++++++++++++++
 pkgs/by-name/fl/flwrap/package.nix            |   6 +-
 .../haskell-modules/configuration-nix.nix     |   2 +-
 .../haskell-modules/hackage-packages.nix      |   6 +-
 pkgs/development/libraries/fltk/1.4.nix       | 221 ------------------
 pkgs/development/libraries/fltk/default.nix   | 200 ----------------
 pkgs/development/libraries/fltk/nsosv.patch   |  20 --
 pkgs/top-level/aliases.nix                    |   4 +
 pkgs/top-level/all-packages.nix               |  16 +-
 22 files changed, 484 insertions(+), 482 deletions(-)
 create mode 100644 pkgs/by-name/fl/fltk_1_3/nsosv.patch
 create mode 100644 pkgs/by-name/fl/fltk_1_3/package.nix
 create mode 100644 pkgs/by-name/fl/fltk_1_4/package.nix
 delete mode 100644 pkgs/development/libraries/fltk/1.4.nix
 delete mode 100644 pkgs/development/libraries/fltk/default.nix
 delete mode 100644 pkgs/development/libraries/fltk/nsosv.patch

diff --git a/pkgs/applications/audio/lmms/default.nix b/pkgs/applications/audio/lmms/default.nix
index cba49b7afe50..5031a40afc7a 100644
--- a/pkgs/applications/audio/lmms/default.nix
+++ b/pkgs/applications/audio/lmms/default.nix
@@ -7,7 +7,7 @@
   alsa-lib ? null,
   carla ? null,
   fftwFloat,
-  fltk13,
+  fltk_1_3,
   fluidsynth ? null,
   lame ? null,
   libgig ? null,
@@ -47,7 +47,7 @@ mkDerivation rec {
     carla
     alsa-lib
     fftwFloat
-    fltk13
+    fltk_1_3
     fluidsynth
     lame
     libgig
diff --git a/pkgs/applications/radio/fldigi/default.nix b/pkgs/applications/radio/fldigi/default.nix
index 695cfb9ef1a8..f15e934ded3c 100644
--- a/pkgs/applications/radio/fldigi/default.nix
+++ b/pkgs/applications/radio/fldigi/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   hamlib,
-  fltk13,
+  fltk_1_3,
   libjpeg,
   libpng,
   portaudio,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     libXinerama
     gettext
     hamlib
-    fltk13
+    fltk_1_3
     libjpeg
     libpng
     portaudio
diff --git a/pkgs/by-name/af/afterstep/package.nix b/pkgs/by-name/af/afterstep/package.nix
index f7b4e1634e4e..a71585cad7df 100644
--- a/pkgs/by-name/af/afterstep/package.nix
+++ b/pkgs/by-name/af/afterstep/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   dbus,
-  fltk13,
+  fltk_1_3,
   gtk2,
   libICE,
   libSM,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     dbus
-    fltk13
+    fltk_1_3
     gtk2
     libICE
     libSM
diff --git a/pkgs/by-name/al/alsa-tools/package.nix b/pkgs/by-name/al/alsa-tools/package.nix
index 82f238d16190..140f8bd4f2ad 100644
--- a/pkgs/by-name/al/alsa-tools/package.nix
+++ b/pkgs/by-name/al/alsa-tools/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   alsa-lib,
-  fltk13,
+  fltk_1_3,
   gtk2,
   gtk3,
   makeWrapper,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     alsa-lib
-    fltk13
+    fltk_1_3
     gtk2
     gtk3
     psmisc
diff --git a/pkgs/by-name/bu/butt/package.nix b/pkgs/by-name/bu/butt/package.nix
index 53dc3e89440e..3050588c06b8 100644
--- a/pkgs/by-name/bu/butt/package.nix
+++ b/pkgs/by-name/bu/butt/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
-  fltk13,
+  fltk_1_3,
   portaudio,
   lame,
   libvorbis,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    fltk13
+    fltk_1_3
     portaudio
     lame
     libvorbis
diff --git a/pkgs/by-name/fl/flamp/package.nix b/pkgs/by-name/fl/flamp/package.nix
index 79f5e2999ea5..841a43c6a9f5 100644
--- a/pkgs/by-name/fl/flamp/package.nix
+++ b/pkgs/by-name/fl/flamp/package.nix
@@ -4,7 +4,7 @@
   fetchgit,
   autoreconfHook,
   pkg-config,
-  fltk13,
+  fltk_1_3,
   gettext,
 }:
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    fltk13
+    fltk_1_3
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index d2d05b651f0d..929d8019f937 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -25,7 +25,7 @@
   cmake,
   libpng,
   udev,
-  fltk13,
+  fltk_1_3,
   apr,
   qt5,
   glew,
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
     boost
     libpng
     udev
-    fltk13
+    fltk_1_3
     apr
     qt5.qtbase
     qt5.qtquickcontrols2
diff --git a/pkgs/by-name/fl/fllog/package.nix b/pkgs/by-name/fl/fllog/package.nix
index 80e8f96ed4e6..3a49e0f43048 100644
--- a/pkgs/by-name/fl/fllog/package.nix
+++ b/pkgs/by-name/fl/fllog/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  fltk13,
+  fltk_1_3,
   libjpeg,
   pkg-config,
 }:
@@ -17,12 +17,12 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    fltk13
+    fltk_1_3
     libjpeg
   ];
 
   nativeBuildInputs = [
-    fltk13 # fltk-config
+    fltk_1_3 # fltk-config
     pkg-config
   ];
 
diff --git a/pkgs/by-name/fl/flmsg/package.nix b/pkgs/by-name/fl/flmsg/package.nix
index 4dd5825472ce..4ad285524d3a 100644
--- a/pkgs/by-name/fl/flmsg/package.nix
+++ b/pkgs/by-name/fl/flmsg/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  fltk13,
+  fltk_1_3,
   libjpeg,
   pkg-config,
 }:
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    fltk13
+    fltk_1_3
     libjpeg
   ];
 
diff --git a/pkgs/by-name/fl/flpsed/package.nix b/pkgs/by-name/fl/flpsed/package.nix
index 4171a77d0901..a8662e465487 100644
--- a/pkgs/by-name/fl/flpsed/package.nix
+++ b/pkgs/by-name/fl/flpsed/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  fltk13,
+  fltk_1_3,
   ghostscript,
 }:
 
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     sha256 = "0vngqxanykicabhfdznisv82k5ypkxwg0s93ms9ribvhpm8vf2xp";
   };
 
-  buildInputs = [ fltk13 ];
+  buildInputs = [ fltk_1_3 ];
 
   postPatch = ''
     # replace the execvp call to ghostscript
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "ac_cv_func_malloc_0_nonnull=yes"
     "ac_cv_func_realloc_0_nonnull=yes"
-    "FLTKCONFIG=${lib.getExe' (lib.getDev fltk13) "fltk-config"}"
+    "FLTKCONFIG=${lib.getExe' (lib.getDev fltk_1_3) "fltk-config"}"
   ];
 
   meta = {
diff --git a/pkgs/by-name/fl/flrig/package.nix b/pkgs/by-name/fl/flrig/package.nix
index de57d3647394..b0390c36501f 100644
--- a/pkgs/by-name/fl/flrig/package.nix
+++ b/pkgs/by-name/fl/flrig/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  fltk13,
+  fltk_1_3,
   libjpeg,
   eudev,
   pkg-config,
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
-    fltk13
+    fltk_1_3
     libjpeg
     eudev
   ];
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
-  env.FLTK_CONFIG = lib.getExe' (lib.getDev fltk13) "fltk-config";
+  env.FLTK_CONFIG = lib.getExe' (lib.getDev fltk_1_3) "fltk-config";
 
   meta = {
     description = "Digital modem rig control program";
diff --git a/pkgs/by-name/fl/fltk_1_3/nsosv.patch b/pkgs/by-name/fl/fltk_1_3/nsosv.patch
new file mode 100644
index 000000000000..9e55b011b571
--- /dev/null
+++ b/pkgs/by-name/fl/fltk_1_3/nsosv.patch
@@ -0,0 +1,20 @@
+diff --git a/src/Fl_cocoa.mm b/src/Fl_cocoa.mm
+index 6f5b8b1..2c7763d 100644
+--- a/src/Fl_cocoa.mm
++++ b/src/Fl_cocoa.mm
+@@ -4074,15 +4074,6 @@ Window fl_xid(const Fl_Window* w)
+ static int calc_mac_os_version() {
+   int M, m, b = 0;
+   NSAutoreleasePool *localPool = [[NSAutoreleasePool alloc] init];
+-#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_10
+-  if ([NSProcessInfo instancesRespondToSelector:@selector(operatingSystemVersion)]) {
+-    NSOperatingSystemVersion version = [[NSProcessInfo processInfo] operatingSystemVersion];
+-    M = version.majorVersion;
+-    m = version.minorVersion;
+-    b = version.patchVersion;
+-  }
+-  else
+-#endif
+   {
+     NSDictionary * sv = [NSDictionary dictionaryWithContentsOfFile:@"/System/Library/CoreServices/SystemVersion.plist"];
+     const char *s = [[sv objectForKey:@"ProductVersion"] UTF8String];
diff --git a/pkgs/by-name/fl/fltk_1_3/package.nix b/pkgs/by-name/fl/fltk_1_3/package.nix
new file mode 100644
index 000000000000..2b2242107d8a
--- /dev/null
+++ b/pkgs/by-name/fl/fltk_1_3/package.nix
@@ -0,0 +1,200 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  zlib,
+  libjpeg,
+  libpng,
+  fontconfig,
+  freetype,
+  libX11,
+  libXext,
+  libXinerama,
+  libXfixes,
+  libXcursor,
+  libXft,
+  libXrender,
+
+  withGL ? true,
+  libGL,
+  libGLU,
+  glew,
+
+  withCairo ? true,
+  cairo,
+
+  withDocs ? true,
+  doxygen,
+  graphviz,
+
+  withXorg ? stdenv.hostPlatform.isLinux,
+
+  withExamples ? (stdenv.buildPlatform == stdenv.hostPlatform),
+  withShared ? true,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fltk";
+  version = "1.3.11";
+
+  src = fetchFromGitHub {
+    owner = "fltk";
+    repo = "fltk";
+    rev = "release-${finalAttrs.version}";
+    hash = "sha256-aN0WdHDjxb9O4OgTfBncIj12tRYfeltKev6pgSMu6/E=";
+  };
+
+  outputs = [ "out" ] ++ lib.optional withExamples "bin" ++ lib.optional withDocs "doc";
+
+  # Manually move example & test binaries to $bin to avoid cyclic dependencies on dev binaries
+  outputBin = lib.optionalString withExamples "out";
+
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    ./nsosv.patch
+  ];
+
+  postPatch = ''
+    patchShebangs documentation/make_*
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optionals withDocs [
+    doxygen
+    graphviz
+  ];
+
+  buildInputs =
+    lib.optionals (withGL && !stdenv.hostPlatform.isDarwin) [
+      libGL
+      libGLU
+    ]
+    ++ lib.optionals (withExamples && withGL) [
+      glew
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      fontconfig
+    ];
+
+  propagatedBuildInputs = [
+    zlib
+    libjpeg
+    libpng
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    freetype
+  ]
+  ++ lib.optionals withXorg [
+    libX11
+    libXext
+    libXinerama
+    libXfixes
+    libXcursor
+    libXft
+    libXrender
+  ]
+  ++ lib.optionals withCairo [
+    cairo
+  ];
+
+  cmakeFlags = [
+    # Common
+    (lib.cmakeBool "OPTION_BUILD_SHARED_LIBS" withShared)
+    (lib.cmakeBool "OPTION_USE_SYSTEM_ZLIB" true)
+    (lib.cmakeBool "OPTION_USE_SYSTEM_LIBJPEG" true)
+    (lib.cmakeBool "OPTION_USE_SYSTEM_LIBPNG" true)
+
+    # X11
+    (lib.cmakeBool "OPTION_USE_XINERAMA" withXorg)
+    (lib.cmakeBool "OPTION_USE_XFIXES" withXorg)
+    (lib.cmakeBool "OPTION_USE_XCURSOR" withXorg)
+    (lib.cmakeBool "OPTION_USE_XFT" withXorg)
+    (lib.cmakeBool "OPTION_USE_XRENDER" withXorg)
+    (lib.cmakeBool "OPTION_USE_XDBE" withXorg)
+
+    # GL
+    (lib.cmakeBool "OPTION_USE_GL" withGL)
+    "-DOpenGL_GL_PREFERENCE=GLVND"
+
+    # Cairo
+    (lib.cmakeBool "OPTION_CAIRO" withCairo)
+    (lib.cmakeBool "OPTION_CAIROEXT" withCairo)
+
+    # Examples & Tests
+    (lib.cmakeBool "FLTK_BUILD_EXAMPLES" withExamples)
+    (lib.cmakeBool "FLTK_BUILD_TEST" withExamples)
+
+    # Docs
+    (lib.cmakeBool "OPTION_BUILD_HTML_DOCUMENTATION" withDocs)
+    (lib.cmakeBool "OPTION_INSTALL_HTML_DOCUMENTATION" withDocs)
+    (lib.cmakeBool "OPTION_INCLUDE_DRIVER_DOCUMENTATION" withDocs)
+    (lib.cmakeBool "OPTION_BUILD_PDF_DOCUMENTATION" false)
+    (lib.cmakeBool "OPTION_INSTALL_PDF_DOCUMENTATION" false)
+
+    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
+    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+  ];
+
+  preBuild = lib.optionalString (withCairo && withShared && stdenv.hostPlatform.isDarwin) ''
+    # unresolved symbols in cairo dylib without this: https://github.com/fltk/fltk/issues/250
+    export NIX_LDFLAGS="$NIX_LDFLAGS -undefined dynamic_lookup"
+  '';
+
+  postBuild = lib.optionalString withDocs ''
+    make docs
+  '';
+
+  postInstall =
+    lib.optionalString withExamples ''
+      mkdir -p $bin/bin
+      mv bin/{test,examples}/* $bin/bin/
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Library/Frameworks
+      mv $out{,/Library/Frameworks}/FLTK.framework
+
+      moveAppBundles() {
+        echo "Moving and symlinking $1"
+        appname="$(basename "$1")"
+        binname="$(basename "$(find "$1"/Contents/MacOS/ -type f -executable | head -n1)")"
+        curpath="$(dirname "$1")"
+
+        mkdir -p "$curpath"/../Applications/
+        mv "$1" "$curpath"/../Applications/
+        [ -f "$curpath"/"$binname" ] && rm "$curpath"/"$binname"
+        ln -s ../Applications/"$appname"/Contents/MacOS/"$binname" "$curpath"/"$binname"
+      }
+
+      rm $out/bin/fluid.icns
+      for app in $out/bin/*.app ${lib.optionalString withExamples "$bin/bin/*.app"}; do
+        moveAppBundles "$app"
+      done
+    '';
+
+  postFixup = ''
+    substituteInPlace $out/bin/fltk-config \
+      --replace-fail "/$out/" "/"
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(1\\.3\\.[0-9.]+)"
+    ];
+  };
+
+  meta = {
+    description = "C++ cross-platform lightweight GUI library";
+    homepage = "https://www.fltk.org";
+    platforms = lib.platforms.unix;
+    # LGPL2 with static linking exception
+    # https://www.fltk.org/COPYING.php
+    license = lib.licenses.lgpl2Only;
+  };
+})
diff --git a/pkgs/by-name/fl/fltk_1_4/package.nix b/pkgs/by-name/fl/fltk_1_4/package.nix
new file mode 100644
index 000000000000..b6da2c585748
--- /dev/null
+++ b/pkgs/by-name/fl/fltk_1_4/package.nix
@@ -0,0 +1,221 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  zlib,
+  libjpeg,
+  libpng,
+  fontconfig,
+  freetype,
+  libX11,
+  libXext,
+  libXinerama,
+  libXfixes,
+  libXcursor,
+  libXft,
+  libXrender,
+
+  withGL ? true,
+  libGL,
+  libGLU,
+  glew,
+
+  withCairo ? true,
+  cairo,
+
+  # pango depends on Xft, and implicitly enables cairo.
+  # So only enable pango if cairo is enabled too.
+  withPango ? withXorg && withCairo,
+  pango,
+
+  withDocs ? true,
+  doxygen,
+  graphviz,
+
+  withXorg ? stdenv.hostPlatform.isLinux,
+
+  withWayland ? stdenv.hostPlatform.isLinux && withCairo,
+  wayland,
+  wayland-protocols,
+  libxkbcommon,
+  wayland-scanner,
+  libdecor,
+
+  withExamples ? (stdenv.buildPlatform == stdenv.hostPlatform),
+
+  nix-update-script,
+}:
+
+# pango support depends on Xft
+assert withPango -> withXorg;
+
+# wayland support depends on cairo
+assert withWayland -> withCairo;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fltk";
+  version = "1.4.4";
+
+  src = fetchFromGitHub {
+    owner = "fltk";
+    repo = "fltk";
+    rev = "release-${finalAttrs.version}";
+    hash = "sha256-xba9uiiwQhM4a3Rf4PoGshY3mUKZrcsm+Iv7qnE2sEA=";
+  };
+
+  outputs = [ "out" ] ++ lib.optional withExamples "bin" ++ lib.optional withDocs "doc";
+
+  # Manually move example & test binaries to $bin to avoid cyclic dependencies on dev binaries
+  outputBin = lib.optionalString withExamples "out";
+
+  postPatch = ''
+    patchShebangs documentation/make_*
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optionals withWayland [
+    wayland-scanner
+  ]
+  ++ lib.optionals withDocs [
+    doxygen
+    graphviz
+  ];
+
+  buildInputs =
+    lib.optionals (withGL && !stdenv.hostPlatform.isDarwin) [
+      libGL
+      libGLU
+    ]
+    ++ lib.optionals (withExamples && withGL) [
+      glew
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      fontconfig
+    ];
+
+  propagatedBuildInputs = [
+    zlib
+    libjpeg
+    libpng
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    freetype
+  ]
+  ++ lib.optionals withXorg [
+    libX11
+    libXext
+    libXinerama
+    libXfixes
+    libXcursor
+    libXft
+    libXrender
+  ]
+  ++ lib.optionals withWayland [
+    wayland
+    wayland-protocols
+    libxkbcommon
+    libdecor
+  ]
+  ++ lib.optionals withCairo [
+    cairo
+  ]
+  ++ lib.optionals withPango [
+    pango
+  ];
+
+  cmakeFlags = [
+    # Common
+    (lib.cmakeBool "FLTK_BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "FLTK_USE_SYSTEM_LIBDECOR" true)
+    (lib.cmakeBool "FLTK_USE_SYSTEM_LIBJPEG" true)
+    (lib.cmakeBool "FLTK_USE_SYSTEM_LIBPNG" true)
+    (lib.cmakeBool "FLTK_USE_SYSTEM_ZLIB" true)
+
+    # X11
+    (lib.cmakeBool "FLTK_USE_XINERAMA" withXorg)
+    (lib.cmakeBool "FLTK_USE_XFIXES" withXorg)
+    (lib.cmakeBool "FLTK_USE_XCURSOR" withXorg)
+    (lib.cmakeBool "FLTK_USE_XFT" withXorg)
+    (lib.cmakeBool "FLTK_USE_XRENDER" withXorg)
+
+    # Wayland
+    (lib.cmakeBool "FLTK_BACKEND_WAYLAND" withWayland)
+
+    # GL
+    (lib.cmakeBool "FLTK_BUILD_GL" withGL)
+
+    # Cairo
+    (lib.cmakeBool "FLTK_OPTION_CAIRO_WINDOW" withCairo)
+    (lib.cmakeBool "FLTK_OPTION_CAIRO_EXT" withCairo)
+
+    # Pango
+    (lib.cmakeBool "FLTK_USE_PANGO" withPango)
+
+    # Examples & Tests
+    (lib.cmakeBool "FLTK_BUILD_EXAMPLES" withExamples)
+    (lib.cmakeBool "FLTK_BUILD_TEST" withExamples)
+
+    # Docs
+    (lib.cmakeBool "FLTK_BUILD_HTML_DOCS" withDocs)
+    (lib.cmakeBool "FLTK_INSTALL_HTML_DOCS" withDocs)
+    (lib.cmakeBool "FLTK_INCLUDE_DRIVER_DOCS" withDocs)
+    (lib.cmakeBool "FLTK_BUILD_PDF_DOCS" false)
+    (lib.cmakeBool "FLTK_INSTALL_PDF_DOCS" false)
+
+    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
+    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+  ];
+
+  postBuild = lib.optionalString withDocs ''
+    make docs
+  '';
+
+  postInstall =
+    lib.optionalString withExamples ''
+      mkdir -p $bin/bin
+      mv bin/{test,examples}/* $bin/bin/
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      moveAppBundles() {
+        echo "Moving and symlinking $1"
+        appname="$(basename "$1")"
+        binname="$(basename "$(find "$1"/Contents/MacOS/ -type f -executable | head -n1)")"
+        curpath="$(dirname "$1")"
+
+        mkdir -p "$curpath"/../Applications/
+        mv "$1" "$curpath"/../Applications/
+        [ -f "$curpath"/"$binname" ] && rm "$curpath"/"$binname"
+        ln -s ../Applications/"$appname"/Contents/MacOS/"$binname" "$curpath"/"$binname"
+      }
+
+      for app in $out/bin/*.app ${lib.optionalString withExamples "$bin/bin/*.app"}; do
+        moveAppBundles "$app"
+      done
+    '';
+
+  postFixup = ''
+    substituteInPlace $out/bin/fltk-config \
+      --replace-fail "/$out/" "/"
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(1\\.4\\.[0-9.]+)"
+    ];
+  };
+
+  meta = {
+    description = "C++ cross-platform lightweight GUI library";
+    homepage = "https://www.fltk.org";
+    platforms = lib.platforms.unix;
+    # LGPL2 with static linking exception
+    # https://www.fltk.org/COPYING.php
+    license = lib.licenses.lgpl2Only;
+  };
+})
diff --git a/pkgs/by-name/fl/flwrap/package.nix b/pkgs/by-name/fl/flwrap/package.nix
index 1666191e48a5..5ec29e1d11c8 100644
--- a/pkgs/by-name/fl/flwrap/package.nix
+++ b/pkgs/by-name/fl/flwrap/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  fltk13,
+  fltk_1_3,
   libjpeg,
   pkg-config,
 }:
@@ -21,12 +21,12 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    fltk13
+    fltk_1_3
     libjpeg
   ];
 
   configureFlags = [
-    "FLTK_CONFIG=${lib.getExe' (lib.getDev fltk13) "fltk-config"}"
+    "FLTK_CONFIG=${lib.getExe' (lib.getDev fltk_1_3) "fltk-config"}"
   ];
 
   meta = {
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 0484220e09e5..a2ff42270836 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -760,7 +760,7 @@ builtins.intersectAttrs super {
   fltkhs = overrideCabal (drv: {
     libraryToolDepends = (drv.libraryToolDepends or [ ]) ++ [ pkgs.buildPackages.autoconf ];
     librarySystemDepends = (drv.librarySystemDepends or [ ]) ++ [
-      pkgs.fltk13
+      pkgs.fltk_1_3
       pkgs.libGL
       pkgs.libjpeg
     ];
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 9996c4aa1233..c05545e4e5cc 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -239746,7 +239746,7 @@ self: {
           Cabal,
           directory,
           filepath,
-          fltk14,
+          fltk_1_4,
           libGL,
           libGLU,
           mtl,
@@ -239775,7 +239775,7 @@ self: {
             text
             vector
           ];
-          librarySystemDepends = [ fltk14 ];
+          librarySystemDepends = [ fltk_1_4 ];
           libraryPkgconfigDepends = [
             libGL
             libGLU
@@ -239800,7 +239800,7 @@ self: {
         }
       )
       {
-        inherit (pkgs) fltk14;
+        inherit (pkgs) fltk_1_4;
         inherit (pkgs) libGL;
         inherit (pkgs) libGLU;
         inherit (pkgs) pkg-config;
diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
deleted file mode 100644
index b6da2c585748..000000000000
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ /dev/null
@@ -1,221 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  zlib,
-  libjpeg,
-  libpng,
-  fontconfig,
-  freetype,
-  libX11,
-  libXext,
-  libXinerama,
-  libXfixes,
-  libXcursor,
-  libXft,
-  libXrender,
-
-  withGL ? true,
-  libGL,
-  libGLU,
-  glew,
-
-  withCairo ? true,
-  cairo,
-
-  # pango depends on Xft, and implicitly enables cairo.
-  # So only enable pango if cairo is enabled too.
-  withPango ? withXorg && withCairo,
-  pango,
-
-  withDocs ? true,
-  doxygen,
-  graphviz,
-
-  withXorg ? stdenv.hostPlatform.isLinux,
-
-  withWayland ? stdenv.hostPlatform.isLinux && withCairo,
-  wayland,
-  wayland-protocols,
-  libxkbcommon,
-  wayland-scanner,
-  libdecor,
-
-  withExamples ? (stdenv.buildPlatform == stdenv.hostPlatform),
-
-  nix-update-script,
-}:
-
-# pango support depends on Xft
-assert withPango -> withXorg;
-
-# wayland support depends on cairo
-assert withWayland -> withCairo;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fltk";
-  version = "1.4.4";
-
-  src = fetchFromGitHub {
-    owner = "fltk";
-    repo = "fltk";
-    rev = "release-${finalAttrs.version}";
-    hash = "sha256-xba9uiiwQhM4a3Rf4PoGshY3mUKZrcsm+Iv7qnE2sEA=";
-  };
-
-  outputs = [ "out" ] ++ lib.optional withExamples "bin" ++ lib.optional withDocs "doc";
-
-  # Manually move example & test binaries to $bin to avoid cyclic dependencies on dev binaries
-  outputBin = lib.optionalString withExamples "out";
-
-  postPatch = ''
-    patchShebangs documentation/make_*
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ]
-  ++ lib.optionals withWayland [
-    wayland-scanner
-  ]
-  ++ lib.optionals withDocs [
-    doxygen
-    graphviz
-  ];
-
-  buildInputs =
-    lib.optionals (withGL && !stdenv.hostPlatform.isDarwin) [
-      libGL
-      libGLU
-    ]
-    ++ lib.optionals (withExamples && withGL) [
-      glew
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      fontconfig
-    ];
-
-  propagatedBuildInputs = [
-    zlib
-    libjpeg
-    libpng
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    freetype
-  ]
-  ++ lib.optionals withXorg [
-    libX11
-    libXext
-    libXinerama
-    libXfixes
-    libXcursor
-    libXft
-    libXrender
-  ]
-  ++ lib.optionals withWayland [
-    wayland
-    wayland-protocols
-    libxkbcommon
-    libdecor
-  ]
-  ++ lib.optionals withCairo [
-    cairo
-  ]
-  ++ lib.optionals withPango [
-    pango
-  ];
-
-  cmakeFlags = [
-    # Common
-    (lib.cmakeBool "FLTK_BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
-    (lib.cmakeBool "FLTK_USE_SYSTEM_LIBDECOR" true)
-    (lib.cmakeBool "FLTK_USE_SYSTEM_LIBJPEG" true)
-    (lib.cmakeBool "FLTK_USE_SYSTEM_LIBPNG" true)
-    (lib.cmakeBool "FLTK_USE_SYSTEM_ZLIB" true)
-
-    # X11
-    (lib.cmakeBool "FLTK_USE_XINERAMA" withXorg)
-    (lib.cmakeBool "FLTK_USE_XFIXES" withXorg)
-    (lib.cmakeBool "FLTK_USE_XCURSOR" withXorg)
-    (lib.cmakeBool "FLTK_USE_XFT" withXorg)
-    (lib.cmakeBool "FLTK_USE_XRENDER" withXorg)
-
-    # Wayland
-    (lib.cmakeBool "FLTK_BACKEND_WAYLAND" withWayland)
-
-    # GL
-    (lib.cmakeBool "FLTK_BUILD_GL" withGL)
-
-    # Cairo
-    (lib.cmakeBool "FLTK_OPTION_CAIRO_WINDOW" withCairo)
-    (lib.cmakeBool "FLTK_OPTION_CAIRO_EXT" withCairo)
-
-    # Pango
-    (lib.cmakeBool "FLTK_USE_PANGO" withPango)
-
-    # Examples & Tests
-    (lib.cmakeBool "FLTK_BUILD_EXAMPLES" withExamples)
-    (lib.cmakeBool "FLTK_BUILD_TEST" withExamples)
-
-    # Docs
-    (lib.cmakeBool "FLTK_BUILD_HTML_DOCS" withDocs)
-    (lib.cmakeBool "FLTK_INSTALL_HTML_DOCS" withDocs)
-    (lib.cmakeBool "FLTK_INCLUDE_DRIVER_DOCS" withDocs)
-    (lib.cmakeBool "FLTK_BUILD_PDF_DOCS" false)
-    (lib.cmakeBool "FLTK_INSTALL_PDF_DOCS" false)
-
-    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
-    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
-  ];
-
-  postBuild = lib.optionalString withDocs ''
-    make docs
-  '';
-
-  postInstall =
-    lib.optionalString withExamples ''
-      mkdir -p $bin/bin
-      mv bin/{test,examples}/* $bin/bin/
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      moveAppBundles() {
-        echo "Moving and symlinking $1"
-        appname="$(basename "$1")"
-        binname="$(basename "$(find "$1"/Contents/MacOS/ -type f -executable | head -n1)")"
-        curpath="$(dirname "$1")"
-
-        mkdir -p "$curpath"/../Applications/
-        mv "$1" "$curpath"/../Applications/
-        [ -f "$curpath"/"$binname" ] && rm "$curpath"/"$binname"
-        ln -s ../Applications/"$appname"/Contents/MacOS/"$binname" "$curpath"/"$binname"
-      }
-
-      for app in $out/bin/*.app ${lib.optionalString withExamples "$bin/bin/*.app"}; do
-        moveAppBundles "$app"
-      done
-    '';
-
-  postFixup = ''
-    substituteInPlace $out/bin/fltk-config \
-      --replace-fail "/$out/" "/"
-  '';
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "release-(1\\.4\\.[0-9.]+)"
-    ];
-  };
-
-  meta = {
-    description = "C++ cross-platform lightweight GUI library";
-    homepage = "https://www.fltk.org";
-    platforms = lib.platforms.unix;
-    # LGPL2 with static linking exception
-    # https://www.fltk.org/COPYING.php
-    license = lib.licenses.lgpl2Only;
-  };
-})
diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
deleted file mode 100644
index 2b2242107d8a..000000000000
--- a/pkgs/development/libraries/fltk/default.nix
+++ /dev/null
@@ -1,200 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  zlib,
-  libjpeg,
-  libpng,
-  fontconfig,
-  freetype,
-  libX11,
-  libXext,
-  libXinerama,
-  libXfixes,
-  libXcursor,
-  libXft,
-  libXrender,
-
-  withGL ? true,
-  libGL,
-  libGLU,
-  glew,
-
-  withCairo ? true,
-  cairo,
-
-  withDocs ? true,
-  doxygen,
-  graphviz,
-
-  withXorg ? stdenv.hostPlatform.isLinux,
-
-  withExamples ? (stdenv.buildPlatform == stdenv.hostPlatform),
-  withShared ? true,
-
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fltk";
-  version = "1.3.11";
-
-  src = fetchFromGitHub {
-    owner = "fltk";
-    repo = "fltk";
-    rev = "release-${finalAttrs.version}";
-    hash = "sha256-aN0WdHDjxb9O4OgTfBncIj12tRYfeltKev6pgSMu6/E=";
-  };
-
-  outputs = [ "out" ] ++ lib.optional withExamples "bin" ++ lib.optional withDocs "doc";
-
-  # Manually move example & test binaries to $bin to avoid cyclic dependencies on dev binaries
-  outputBin = lib.optionalString withExamples "out";
-
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    ./nsosv.patch
-  ];
-
-  postPatch = ''
-    patchShebangs documentation/make_*
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ]
-  ++ lib.optionals withDocs [
-    doxygen
-    graphviz
-  ];
-
-  buildInputs =
-    lib.optionals (withGL && !stdenv.hostPlatform.isDarwin) [
-      libGL
-      libGLU
-    ]
-    ++ lib.optionals (withExamples && withGL) [
-      glew
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      fontconfig
-    ];
-
-  propagatedBuildInputs = [
-    zlib
-    libjpeg
-    libpng
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    freetype
-  ]
-  ++ lib.optionals withXorg [
-    libX11
-    libXext
-    libXinerama
-    libXfixes
-    libXcursor
-    libXft
-    libXrender
-  ]
-  ++ lib.optionals withCairo [
-    cairo
-  ];
-
-  cmakeFlags = [
-    # Common
-    (lib.cmakeBool "OPTION_BUILD_SHARED_LIBS" withShared)
-    (lib.cmakeBool "OPTION_USE_SYSTEM_ZLIB" true)
-    (lib.cmakeBool "OPTION_USE_SYSTEM_LIBJPEG" true)
-    (lib.cmakeBool "OPTION_USE_SYSTEM_LIBPNG" true)
-
-    # X11
-    (lib.cmakeBool "OPTION_USE_XINERAMA" withXorg)
-    (lib.cmakeBool "OPTION_USE_XFIXES" withXorg)
-    (lib.cmakeBool "OPTION_USE_XCURSOR" withXorg)
-    (lib.cmakeBool "OPTION_USE_XFT" withXorg)
-    (lib.cmakeBool "OPTION_USE_XRENDER" withXorg)
-    (lib.cmakeBool "OPTION_USE_XDBE" withXorg)
-
-    # GL
-    (lib.cmakeBool "OPTION_USE_GL" withGL)
-    "-DOpenGL_GL_PREFERENCE=GLVND"
-
-    # Cairo
-    (lib.cmakeBool "OPTION_CAIRO" withCairo)
-    (lib.cmakeBool "OPTION_CAIROEXT" withCairo)
-
-    # Examples & Tests
-    (lib.cmakeBool "FLTK_BUILD_EXAMPLES" withExamples)
-    (lib.cmakeBool "FLTK_BUILD_TEST" withExamples)
-
-    # Docs
-    (lib.cmakeBool "OPTION_BUILD_HTML_DOCUMENTATION" withDocs)
-    (lib.cmakeBool "OPTION_INSTALL_HTML_DOCUMENTATION" withDocs)
-    (lib.cmakeBool "OPTION_INCLUDE_DRIVER_DOCUMENTATION" withDocs)
-    (lib.cmakeBool "OPTION_BUILD_PDF_DOCUMENTATION" false)
-    (lib.cmakeBool "OPTION_INSTALL_PDF_DOCUMENTATION" false)
-
-    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
-    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
-  ];
-
-  preBuild = lib.optionalString (withCairo && withShared && stdenv.hostPlatform.isDarwin) ''
-    # unresolved symbols in cairo dylib without this: https://github.com/fltk/fltk/issues/250
-    export NIX_LDFLAGS="$NIX_LDFLAGS -undefined dynamic_lookup"
-  '';
-
-  postBuild = lib.optionalString withDocs ''
-    make docs
-  '';
-
-  postInstall =
-    lib.optionalString withExamples ''
-      mkdir -p $bin/bin
-      mv bin/{test,examples}/* $bin/bin/
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Library/Frameworks
-      mv $out{,/Library/Frameworks}/FLTK.framework
-
-      moveAppBundles() {
-        echo "Moving and symlinking $1"
-        appname="$(basename "$1")"
-        binname="$(basename "$(find "$1"/Contents/MacOS/ -type f -executable | head -n1)")"
-        curpath="$(dirname "$1")"
-
-        mkdir -p "$curpath"/../Applications/
-        mv "$1" "$curpath"/../Applications/
-        [ -f "$curpath"/"$binname" ] && rm "$curpath"/"$binname"
-        ln -s ../Applications/"$appname"/Contents/MacOS/"$binname" "$curpath"/"$binname"
-      }
-
-      rm $out/bin/fluid.icns
-      for app in $out/bin/*.app ${lib.optionalString withExamples "$bin/bin/*.app"}; do
-        moveAppBundles "$app"
-      done
-    '';
-
-  postFixup = ''
-    substituteInPlace $out/bin/fltk-config \
-      --replace-fail "/$out/" "/"
-  '';
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "release-(1\\.3\\.[0-9.]+)"
-    ];
-  };
-
-  meta = {
-    description = "C++ cross-platform lightweight GUI library";
-    homepage = "https://www.fltk.org";
-    platforms = lib.platforms.unix;
-    # LGPL2 with static linking exception
-    # https://www.fltk.org/COPYING.php
-    license = lib.licenses.lgpl2Only;
-  };
-})
diff --git a/pkgs/development/libraries/fltk/nsosv.patch b/pkgs/development/libraries/fltk/nsosv.patch
deleted file mode 100644
index 9e55b011b571..000000000000
--- a/pkgs/development/libraries/fltk/nsosv.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/src/Fl_cocoa.mm b/src/Fl_cocoa.mm
-index 6f5b8b1..2c7763d 100644
---- a/src/Fl_cocoa.mm
-+++ b/src/Fl_cocoa.mm
-@@ -4074,15 +4074,6 @@ Window fl_xid(const Fl_Window* w)
- static int calc_mac_os_version() {
-   int M, m, b = 0;
-   NSAutoreleasePool *localPool = [[NSAutoreleasePool alloc] init];
--#if MAC_OS_X_VERSION_MAX_ALLOWED >= MAC_OS_X_VERSION_10_10
--  if ([NSProcessInfo instancesRespondToSelector:@selector(operatingSystemVersion)]) {
--    NSOperatingSystemVersion version = [[NSProcessInfo processInfo] operatingSystemVersion];
--    M = version.majorVersion;
--    m = version.minorVersion;
--    b = version.patchVersion;
--  }
--  else
--#endif
-   {
-     NSDictionary * sv = [NSDictionary dictionaryWithContentsOfFile:@"/System/Library/CoreServices/SystemVersion.plist"];
-     const char *s = [[sv objectForKey:@"ProductVersion"] UTF8String];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index aaf4c59ed243..d1e450b62dc6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -628,6 +628,10 @@ mapAliases {
   floorp = throw "floorp has been replaced with floorp-bin, as building from upstream sources has become unfeasible starting with version 12.x"; # Added 2025-09-06
   floorp-unwrapped = throw "floorp-unwrapped has been replaced with floorp-bin-unwrapped, as building from upstream sources has become unfeasible starting with version 12.x"; # Added 2025-09-06
   flow-editor = throw "'flow-editor' has been renamed to/replaced by 'flow-control'"; # Converted to throw 2025-10-27
+  fltk13 = warnAlias "'fltk13' has been renamed to 'fltk_1_3'" fltk_1_3; # Added 2026-01-14
+  fltk13-minimal = warnAlias "'fltk13-minimal' has been renamed to 'fltk_1_3-minimal'" fltk_1_3-minimal; # Added 2026-01-14
+  fltk14 = warnAlias "'fltk14' has been renamed to 'fltk_1_4'" fltk_1_4; # Added 2026-01-14
+  fltk14-minimal = warnAlias "'fltk14-minimal' has been renamed to 'fltk_1_4-minimal'" fltk_1_4-minimal; # Added 2026-01-14
   flut-renamer = throw "flut-renamer is unmaintained and has been removed"; # Added 2025-08-26
   flutter324 = throw "flutter324 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-10-28
   flutter326 = throw "flutter326 has been removed because it isn't updated anymore, and no packages in nixpkgs use it. If you still need it, use flutter.mkFlutter to get a custom version"; # Added 2025-06-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e10513c9f168..faa6247acfbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6747,23 +6747,21 @@ with pkgs;
   };
   fftwMpi = fftw.override { enableMpi = true; };
 
-  fltk13 = callPackage ../development/libraries/fltk { };
-  fltk14 = callPackage ../development/libraries/fltk/1.4.nix { };
-  fltk13-minimal = fltk13.override {
+  fltk_1_3-minimal = fltk_1_3.override {
     withGL = false;
     withCairo = false;
     withExamples = false;
     withDocs = false;
   };
-  fltk14-minimal = fltk14.override {
+  fltk_1_4-minimal = fltk_1_4.override {
     withGL = false;
     withCairo = false;
     withPango = false;
     withExamples = false;
     withDocs = false;
   };
-  fltk = fltk13;
-  fltk-minimal = fltk13-minimal;
+  fltk = fltk_1_3;
+  fltk-minimal = fltk_1_3-minimal;
 
   inherit (callPackages ../development/libraries/fmt { })
     fmt_9
@@ -11583,7 +11581,7 @@ with pkgs;
   };
 
   rakarrack = callPackage ../applications/audio/rakarrack {
-    fltk = fltk13;
+    fltk = fltk_1_3;
   };
 
   rawtherapee = callPackage ../applications/graphics/rawtherapee {
@@ -12028,7 +12026,7 @@ with pkgs;
   );
 
   virtualglLib = callPackage ../tools/X11/virtualgl/lib.nix {
-    fltk = fltk13;
+    fltk = fltk_1_3;
   };
 
   virtualgl = callPackage ../tools/X11/virtualgl {
@@ -13878,7 +13876,7 @@ with pkgs;
   yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
 
   dillo = callPackage ../by-name/di/dillo/package.nix {
-    fltk = fltk13;
+    fltk = fltk_1_3;
   };
 
   libkazv = callPackage ../by-name/li/libkazv/package.nix {
