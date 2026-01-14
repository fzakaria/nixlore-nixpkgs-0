From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/37] libopenshot: 0.4.0 -> 0.7.0-unstable-2026-04-21, migrate to qt6
Date: Wed, 14 Jan 2026 23:21:22 +0000
Message-ID: <480196.patch.6f2929f0c241@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/6f2929f0c2415f5366350e9e128c8b10971d5c60
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libopenshot/0001-link-magickcore.diff  | 12 +++
 pkgs/by-name/li/libopenshot/package.nix       | 95 ++++++++++++++++++
 .../libopenshot/0001-link-magickcore.diff     | 12 ---
 .../libraries/libopenshot/default.nix         | 99 -------------------
 pkgs/top-level/qt5-packages.nix               |  2 -
 5 files changed, 107 insertions(+), 113 deletions(-)
 create mode 100644 pkgs/by-name/li/libopenshot/0001-link-magickcore.diff
 create mode 100644 pkgs/by-name/li/libopenshot/package.nix
 delete mode 100644 pkgs/development/libraries/libopenshot/0001-link-magickcore.diff
 delete mode 100644 pkgs/development/libraries/libopenshot/default.nix

diff --git a/pkgs/by-name/li/libopenshot/0001-link-magickcore.diff b/pkgs/by-name/li/libopenshot/0001-link-magickcore.diff
new file mode 100644
index 000000000000..e5055d3f3089
--- /dev/null
+++ b/pkgs/by-name/li/libopenshot/0001-link-magickcore.diff
@@ -0,0 +1,12 @@
+diff -Naur source/src/CMakeLists.txt source-new/src/CMakeLists.txt
+--- source/src/CMakeLists.txt	1969-12-31 21:00:01.000000000 -0300
++++ source-new/src/CMakeLists.txt	2023-11-30 09:39:45.442332463 -0300
+@@ -231,7 +231,7 @@
+     target_compile_definitions(openshot PUBLIC USE_IMAGEMAGICK=1)
+ 
+     # Link with ImageMagick library
+-    target_link_libraries(openshot PUBLIC ImageMagick::Magick++)
++    target_link_libraries(openshot PUBLIC ImageMagick::Magick++ ImageMagick::MagickCore)
+ 
+     set(HAVE_IMAGEMAGICK TRUE CACHE BOOL "Building with ImageMagick support" FORCE)
+     mark_as_advanced(HAVE_IMAGEMAGICK)
diff --git a/pkgs/by-name/li/libopenshot/package.nix b/pkgs/by-name/li/libopenshot/package.nix
new file mode 100644
index 000000000000..4d9bdabc6166
--- /dev/null
+++ b/pkgs/by-name/li/libopenshot/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  alsa-lib,
+  cmake,
+  cppzmq,
+  doxygen,
+  ffmpeg,
+  imagemagick,
+  jsoncpp,
+  libopenshot-audio,
+  llvmPackages,
+  pkg-config,
+  python3,
+  qt6,
+  swig,
+  zeromq,
+  resvg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libopenshot";
+  version = "0.7.0-unstable-2026-04-21";
+
+  src = fetchFromGitHub {
+    owner = "OpenShot";
+    repo = "libopenshot";
+    rev = "a58565292cb84438b1c6a039c343b4c65003bd82";
+    hash = "sha256-zUzyi/VydrxDLCY7E/LBr7+btthOjal3c7md6PTXQWA=";
+  };
+
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Darwin requires both Magick++ and MagickCore for a successful linkage
+    ./0001-link-magickcore.diff
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    pkg-config
+    swig
+  ];
+
+  buildInputs = [
+    cppzmq
+    ffmpeg
+    imagemagick
+    jsoncpp
+    libopenshot-audio
+    python3
+    qt6.qtbase
+    qt6.qtmultimedia
+    zeromq
+    resvg
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    llvmPackages.openmp
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontWrapQtApps = true;
+
+  doCheck = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_RUBY" false)
+    (lib.cmakeBool "ENABLE_PYTHON" true)
+    (lib.cmakeOptionType "filepath" "PYTHON_EXECUTABLE" (lib.getExe python3))
+    (lib.cmakeOptionType "filepath" "PYTHON_MODULE_PATH" python3.sitePackages)
+    "-DUSE_QT6=ON"
+  ];
+
+  passthru = {
+    inherit libopenshot-audio;
+  };
+
+  meta = {
+    homepage = "http://openshot.org/";
+    description = "Free, open-source video editor library";
+    longDescription = ''
+      OpenShot Library (libopenshot) is an open-source project dedicated to
+      delivering high quality video editing, animation, and playback solutions
+      to the world. API currently supports C++, Python, and Ruby.
+    '';
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/libopenshot/0001-link-magickcore.diff b/pkgs/development/libraries/libopenshot/0001-link-magickcore.diff
deleted file mode 100644
index e5055d3f3089..000000000000
--- a/pkgs/development/libraries/libopenshot/0001-link-magickcore.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -Naur source/src/CMakeLists.txt source-new/src/CMakeLists.txt
---- source/src/CMakeLists.txt	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/src/CMakeLists.txt	2023-11-30 09:39:45.442332463 -0300
-@@ -231,7 +231,7 @@
-     target_compile_definitions(openshot PUBLIC USE_IMAGEMAGICK=1)
- 
-     # Link with ImageMagick library
--    target_link_libraries(openshot PUBLIC ImageMagick::Magick++)
-+    target_link_libraries(openshot PUBLIC ImageMagick::Magick++ ImageMagick::MagickCore)
- 
-     set(HAVE_IMAGEMAGICK TRUE CACHE BOOL "Building with ImageMagick support" FORCE)
-     mark_as_advanced(HAVE_IMAGEMAGICK)
diff --git a/pkgs/development/libraries/libopenshot/default.nix b/pkgs/development/libraries/libopenshot/default.nix
deleted file mode 100644
index 841190c1fc90..000000000000
--- a/pkgs/development/libraries/libopenshot/default.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  alsa-lib,
-  cmake,
-  cppzmq,
-  doxygen,
-  ffmpeg,
-  imagemagick,
-  jsoncpp,
-  libopenshot-audio,
-  llvmPackages,
-  pkg-config,
-  python3,
-  qtbase,
-  qtmultimedia,
-  swig,
-  zeromq,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libopenshot";
-  version = "0.4.0";
-
-  src = fetchFromGitHub {
-    owner = "OpenShot";
-    repo = "libopenshot";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-zroTnJRYIIglhha6jQvaVNTgnIV6kUWcu7s5zEvgH6Q=";
-  };
-
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    # Darwin requires both Magick++ and MagickCore for a successful linkage
-    ./0001-link-magickcore.diff
-  ];
-
-  postPatch = ''
-    # Fix FFmpeg 8.0 API compatibility (FF_PROFILE_* -> AV_PROFILE_*)
-    substituteInPlace src/FFmpegWriter.cpp \
-      --replace-fail "FF_PROFILE_H264_BASELINE" "AV_PROFILE_H264_BASELINE" \
-      --replace-fail "FF_PROFILE_H264_CONSTRAINED" "AV_PROFILE_H264_CONSTRAINED"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    doxygen
-    pkg-config
-    swig
-  ];
-
-  buildInputs = [
-    cppzmq
-    ffmpeg
-    imagemagick
-    jsoncpp
-    libopenshot-audio
-    python3
-    qtbase
-    qtmultimedia
-    zeromq
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    llvmPackages.openmp
-  ];
-
-  strictDeps = true;
-
-  dontWrapQtApps = true;
-
-  doCheck = true;
-
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_RUBY" false)
-    (lib.cmakeBool "ENABLE_PYTHON" true)
-    (lib.cmakeOptionType "filepath" "PYTHON_EXECUTABLE" (lib.getExe python3))
-    (lib.cmakeOptionType "filepath" "PYTHON_MODULE_PATH" python3.sitePackages)
-  ];
-
-  passthru = {
-    inherit libopenshot-audio;
-  };
-
-  meta = {
-    homepage = "http://openshot.org/";
-    description = "Free, open-source video editor library";
-    longDescription = ''
-      OpenShot Library (libopenshot) is an open-source project dedicated to
-      delivering high quality video editing, animation, and playback solutions
-      to the world. API currently supports C++, Python, and Ruby.
-    '';
-    license = with lib.licenses; [ gpl3Plus ];
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 0cd7dcd2efcd..13b52c3035f0 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -108,8 +108,6 @@ makeScopeWithSplicing' {
 
         liblastfm = callPackage ../development/libraries/liblastfm { };
 
-        libopenshot = callPackage ../development/libraries/libopenshot { };
-
         libqglviewer = callPackage ../development/libraries/libqglviewer { };
 
         libqofono = callPackage ../development/libraries/libqofono { };
