From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/37] qt5.qtwebengine: drop
Date: Wed, 14 Jan 2026 23:21:52 +0000
Message-ID: <480196.patch.448531580f87@nixpkgs.nixlore.dev>
In-Reply-To: <480196@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196/commits/448531580f8771c40b0dffbfdcd24a18166cd346
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/5.15/default.nix           |  28 -
 .../qt-5/5.15/qtwebengine-darwin-checks.patch |  29 -
 ...qtwebengine-darwin-no-platform-check.patch |  12 -
 .../5.15/qtwebengine-link-pulseaudio.patch    |   8 -
 ...webengine-mac-dont-set-dsymutil-path.patch |  12 -
 .../qt-5/5.15/qtwebengine-ninja-1.12.patch    |  11 -
 .../libraries/qt-5/modules/qtwebengine.nix    | 529 ------------------
 7 files changed, 629 deletions(-)
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/qtwebengine-darwin-checks.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/qtwebengine-darwin-no-platform-check.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/qtwebengine-link-pulseaudio.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/qtwebengine-mac-dont-set-dsymutil-path.patch
 delete mode 100644 pkgs/development/libraries/qt-5/5.15/qtwebengine-ninja-1.12.patch
 delete mode 100644 pkgs/development/libraries/qt-5/modules/qtwebengine.nix

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 6bb41d3a21bd..12bfafad1df1 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -189,18 +189,6 @@ let
         hash = "sha256-B/z/+tai01RU/bAJSCp5a0/dGI8g36nwso8MiJv27YM=";
       })
     ];
-    qtwebengine = [
-      ./qtwebengine-link-pulseaudio.patch
-      # Fixes Chromium build failure with Ninja 1.12.
-      # See: https://bugreports.qt.io/browse/QTBUG-124375
-      # Backport of: https://code.qt.io/cgit/qt/qtwebengine-chromium.git/commit/?id=a766045f65f934df3b5f1aa63bc86fbb3e003a09
-      ./qtwebengine-ninja-1.12.patch
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      ./qtwebengine-darwin-no-platform-check.patch
-      ./qtwebengine-mac-dont-set-dsymutil-path.patch
-      ./qtwebengine-darwin-checks.patch
-    ];
     qtwebkit = [
       (fetchpatch {
         name = "qtwebkit-python39-json.patch";
@@ -315,22 +303,6 @@ let
       qtvirtualkeyboard = callPackage ../modules/qtvirtualkeyboard.nix { };
       qtwayland = callPackage ../modules/qtwayland.nix { };
       qtwebchannel = callPackage ../modules/qtwebchannel.nix { };
-      qtwebengine =
-        # Actually propagating stdenv change
-        let
-          # Won’t build with Clang 20, as `-Wenum-constexpr-conversion`
-          # was made a hard error.
-          # qt5webengine no longer maintained, FTBFS with GCC 15
-          stdenv' = if stdenv.cc.isClang then llvmPackages_19.stdenv else gcc14Stdenv;
-          qtModule' = qtModuleWithStdenv stdenv';
-        in
-        callPackage ../modules/qtwebengine.nix {
-          inherit (srcs.qtwebengine) version;
-          inherit (darwin) bootstrap_cmds;
-          stdenv = stdenv';
-          qtModule = qtModule';
-          python = python3;
-        };
       qtwebglplugin = callPackage ../modules/qtwebglplugin.nix { };
       qtwebkit = callPackage ../modules/qtwebkit.nix { };
       qtwebsockets = callPackage ../modules/qtwebsockets.nix { };
diff --git a/pkgs/development/libraries/qt-5/5.15/qtwebengine-darwin-checks.patch b/pkgs/development/libraries/qt-5/5.15/qtwebengine-darwin-checks.patch
deleted file mode 100644
index 213fb624dab1..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/qtwebengine-darwin-checks.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/configure.pri b/configure.pri
-index 3a33bdc82..c1460b8b5 100644
---- a/configure.pri
-+++ b/configure.pri
-@@ -442,24 +442,6 @@ defineTest(qtwebengine_isWindowsPlatformSupported) {
- }
- 
- defineTest(qtwebengine_isMacOsPlatformSupported) {
--    !qtwebengine_isMinXcodeVersion(10, 0, 0) {
--        qtwebengine_platformError("requires at least version 10.0.0, but using Xcode version $${QMAKE_XCODE_VERSION}.")
--        return(false)
--    }
--    !clang|intel_icc {
--        qtwebengine_platformError("requires Clang.")
--        return(false)
--    }
--    # We require macOS 10.13 (darwin version 17.0.0) or newer.
--    darwin_major_version = $$section(QMAKE_HOST.version, ., 0, 0)
--    lessThan(darwin_major_version, 17) {
--        qtwebengine_platformError("requires macOS version 10.13 or newer.")
--        return(false)
--    }
--    !qtwebengine_isMinOSXSDKVersion(10, 13): {
--        qtwebengine_platformError("requires a macOS SDK version of 10.13 or newer. Current version is $${WEBENGINE_OSX_SDK_PRODUCT_VERSION}.")
--        return(false)
--    }
-     CONFIG(debug, debug|release):isUniversal(){
-         qtwebengine_platformError("Universal builds can not be done with debug configuration due to large binary size.")
-         return(false)
diff --git a/pkgs/development/libraries/qt-5/5.15/qtwebengine-darwin-no-platform-check.patch b/pkgs/development/libraries/qt-5/5.15/qtwebengine-darwin-no-platform-check.patch
deleted file mode 100644
index 86663ee80b57..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/qtwebengine-darwin-no-platform-check.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff a/src/buildtools/config/mac_osx.pri b/src/buildtools/config/mac_osx.pri
---- a/src/buildtools/config/mac_osx.pri
-+++ b/src/buildtools/config/mac_osx.pri
-@@ -5,8 +5,6 @@ load(functions)
- # otherwise query for it.
- QMAKE_MAC_SDK_VERSION = $$eval(QMAKE_MAC_SDK.$${QMAKE_MAC_SDK}.SDKVersion)
- isEmpty(QMAKE_MAC_SDK_VERSION) {
--     QMAKE_MAC_SDK_VERSION = $$system("/usr/bin/xcodebuild -sdk $${QMAKE_MAC_SDK} -version SDKVersion 2>/dev/null")
--     isEmpty(QMAKE_MAC_SDK_VERSION): error("Could not resolve SDK version for \'$${QMAKE_MAC_SDK}\'")
- }
- 
- # chromium/build/mac/find_sdk.py expects the SDK version (mac_sdk_min) in Major.Minor format.
diff --git a/pkgs/development/libraries/qt-5/5.15/qtwebengine-link-pulseaudio.patch b/pkgs/development/libraries/qt-5/5.15/qtwebengine-link-pulseaudio.patch
deleted file mode 100644
index 052ec89dbc17..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/qtwebengine-link-pulseaudio.patch
+++ /dev/null
@@ -1,8 +0,0 @@
---- a/src/core/config/common.pri
-+++ b/src/core/config/common.pri
-@@ -47,3 +47,5 @@
-
- !qtConfig(webengine-nodejs10): gn_args += use_rollup=false
- gn_args += enable_ipc_logging=false
-+
-+gn_args += link_pulseaudio=true
diff --git a/pkgs/development/libraries/qt-5/5.15/qtwebengine-mac-dont-set-dsymutil-path.patch b/pkgs/development/libraries/qt-5/5.15/qtwebengine-mac-dont-set-dsymutil-path.patch
deleted file mode 100644
index dcdf5f57ffdc..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/qtwebengine-mac-dont-set-dsymutil-path.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff a/src/3rdparty/chromium/build/toolchain/mac/BUILD.gn b/src/3rdparty/chromium/build/toolchain/mac/BUILD.gn
---- a/src/3rdparty/chromium/build/toolchain/mac/BUILD.gn
-+++ b/src/3rdparty/chromium/build/toolchain/mac/BUILD.gn
-@@ -184,8 +184,6 @@ template("mac_toolchain") {
-     # If dSYMs are enabled, this flag will be added to the link tools.
-     if (_enable_dsyms) {
-       dsym_switch = " -Wcrl,dsym,{{root_out_dir}} "
--      dsym_switch += "-Wcrl,dsymutilpath," +
--                     "${prefix}dsymutil" + " "
- 
-       dsym_output_dir =
-           "{{root_out_dir}}/{{target_output_name}}{{output_extension}}.dSYM"
diff --git a/pkgs/development/libraries/qt-5/5.15/qtwebengine-ninja-1.12.patch b/pkgs/development/libraries/qt-5/5.15/qtwebengine-ninja-1.12.patch
deleted file mode 100644
index c70788516fd4..000000000000
--- a/pkgs/development/libraries/qt-5/5.15/qtwebengine-ninja-1.12.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff -ur a/src/3rdparty/chromium/content/public/browser/BUILD.gn b/src/3rdparty/chromium/content/public/browser/BUILD.gn
---- a/src/3rdparty/chromium/content/public/browser/BUILD.gn	1969-12-31 19:00:01.000000000 -0500
-+++ b/src/3rdparty/chromium/content/public/browser/BUILD.gn	2024-05-29 22:12:36.416136269 -0400
-@@ -469,6 +469,7 @@
-     "//build:chromeos_buildflags",
-     "//cc",
-     "//components/viz/host",
-+    "//components/spellcheck:buildflags",
-     "//content/browser",  # Must not be public_deps!
-     "//device/fido",
-     "//gpu",
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
deleted file mode 100644
index 72d34f9245db..000000000000
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ /dev/null
@@ -1,529 +0,0 @@
-{
-  qtModule,
-  qtdeclarative,
-  qtquickcontrols,
-  qtlocation,
-  qtwebchannel,
-  fetchpatch,
-  fetchpatch2,
-
-  bison,
-  flex,
-  gperf,
-  ninja,
-  pkg-config,
-  python,
-  which,
-  nodejs,
-  perl,
-  buildPackages,
-  pkgsBuildTarget,
-  pkgsBuildBuild,
-
-  expat,
-  libxdamage,
-  libxcomposite,
-  xrandr,
-  libxkbfile,
-  libpciaccess,
-  libxcursor,
-  libxscrnsaver,
-  libxrandr,
-  libxtst,
-  fontconfig,
-  freetype,
-  harfbuzz,
-  icu,
-  dbus,
-  libdrm,
-  zlib,
-  minizip,
-  libjpeg,
-  libpng,
-  libtiff,
-  libwebp,
-  libopus,
-  jsoncpp,
-  protobuf,
-  libvpx,
-  srtp,
-  snappy,
-  nss,
-  libevent,
-  alsa-lib,
-  pulseaudio,
-  libcap,
-  pciutils,
-  systemd,
-  enableProprietaryCodecs ? true,
-  gn,
-  cctools,
-  cups,
-  bootstrap_cmds,
-  xcbuild,
-  writeScriptBin,
-  ffmpeg_7 ? null,
-  lib,
-  stdenv,
-  version ? null,
-  qtCompatVersion,
-  pipewireSupport ? stdenv.hostPlatform.isLinux,
-  pipewire,
-  postPatch ? "",
-  nspr,
-  lndir,
-}:
-
-let
-  # qtwebengine expects to find an executable in $PATH which runs on
-  # the build platform yet knows about the host `.pc` files.  Most
-  # configury allows setting $PKG_CONFIG to point to an
-  # arbitrarily-named script which serves this purpose; however QT
-  # insists that it is named `pkg-config` with no target prefix.  So
-  # we re-wrap the host platform's pkg-config.
-  pkg-config-wrapped-without-prefix = stdenv.mkDerivation {
-    name = "pkg-config-wrapper-without-target-prefix";
-    dontUnpack = true;
-    dontBuild = true;
-    installPhase = ''
-      mkdir -p $out/bin
-      ln -s '${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config' $out/bin/pkg-config
-    '';
-  };
-
-in
-
-qtModule (
-  {
-    pname = "qtwebengine";
-    nativeBuildInputs = [
-      bison
-      flex
-      gperf
-      ninja
-      pkg-config
-      (python.withPackages (ps: [ ps.html5lib ]))
-      which
-      gn
-      nodejs
-    ]
-    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-      perl
-      lndir
-      (lib.getDev pkgsBuildTarget.targetPackages.qt5.qtbase)
-      pkgsBuildBuild.pkg-config
-      (lib.getDev pkgsBuildTarget.targetPackages.qt5.qtquickcontrols)
-      pkg-config-wrapped-without-prefix
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      bootstrap_cmds
-      xcbuild
-    ];
-    doCheck = true;
-    outputs = [
-      "bin"
-      "dev"
-      "out"
-    ];
-
-    enableParallelBuilding = true;
-
-    # Don’t use the gn setup hook
-    dontUseGnConfigure = true;
-
-    # ninja builds some components with -Wno-format,
-    # which cannot be set at the same time as -Wformat-security
-    hardeningDisable = [ "format" ];
-
-    patches = [
-      # Support FFmpeg 5
-      (fetchpatch2 {
-        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/qt5-webengine/-/raw/14074e4d789167bd776939037fe6df8d4d7dc0b3/qt5-webengine-ffmpeg5.patch";
-        hash = "sha256-jTbJFXBPwRMzr8IeTxrv9dtS+/xDS/zR4dysV/bRg3I=";
-        stripLen = 1;
-        extraPrefix = "src/3rdparty/";
-      })
-
-      # Support FFmpeg 7
-      (fetchpatch2 {
-        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/qt5-webengine/-/raw/e8fb4f86104243b90966b69cdfaa967273d834b6/qt5-webengine-ffmpeg7.patch";
-        hash = "sha256-YNeHmOVp0M5HB+b91AOxxJxl+ktBtLYVdHlq13F7xtY=";
-        stripLen = 1;
-        extraPrefix = "src/3rdparty/chromium/";
-      })
-
-      # Support PipeWire ≥ 0.3
-      (fetchpatch2 {
-        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/qt5-webengine/-/raw/c9db2cd9e144bd7a5e9246f5f7a01fe52fd089ba/qt5-webengine-pipewire-0.3.patch";
-        hash = "sha256-mGexRfVDF3yjNzSi9BjavhzPtsXI0BooSr/rZ1z/BDo=";
-        stripLen = 1;
-        extraPrefix = "src/3rdparty/";
-      })
-
-      # Fix race condition exposed by missing dependency
-      # https://bugs.gentoo.org/933368
-      ./qtwebengine-fix_build_pdf_extension_util.patch
-
-      # The latest version of Clang changed what macros it predefines on Apple
-      # targets, causing errors about predefined macros in zlib.
-      (fetchpatch2 {
-        url = "https://github.com/chromium/chromium/commit/2f39ac8d0a414dd65c0e1d5aae38c8f97aa06ae9.patch";
-        hash = "sha256-3kA2os0IntxIiJwzS5nPd7QWYlOWOpoLKYsOQFYv0Sk=";
-        stripLen = 1;
-        extraPrefix = "src/3rdparty/chromium/";
-      })
-
-      # The latest version of Clang changed what macros it predefines on Apple
-      # targets, causing errors about predefined macros in libpng.
-      (fetchpatch2 {
-        url = "https://github.com/chromium/chromium/commit/66defc14abe47c0494da9faebebfa0a5b6efcf38.patch";
-        hash = "sha256-ErS5Eycls5+xQLGYKz1r/tQC6IcRJWb/WoGsUyzO9WY=";
-        stripLen = 1;
-        extraPrefix = "src/3rdparty/chromium/";
-      })
-
-      # https://trac.macports.org/ticket/71563
-      # src/3rdparty/chromium/third_party/freetype/src/src/gzip/ftzconf.h:228:12: error: unknown type name 'Byte'
-      (fetchpatch2 {
-        url = "https://github.com/macports/macports-ports/raw/f9a4136c48020b01ecc6dffa99b88333c360f056/aqua/qt5/files/patch-qtwebengine-chromium-freetype-gzip.diff";
-        hash = "sha256-NeLmMfYMo80u3h+5GTenMANWfWLPeS35cKg+h3vzW4g=";
-        extraPrefix = "";
-      })
-
-      # src/3rdparty/chromium/base/process/process_metrics_mac.cc:303:17: error: static assertion expression is not an integral constant expression
-      (fetchpatch2 {
-        url = "https://github.com/macports/macports-ports/raw/f9a4136c48020b01ecc6dffa99b88333c360f056/aqua/qt5/files/patch-qtwebengine_chromium_static_page_size.diff";
-        hash = "sha256-8TFN5XU0SUvPJCFU6wvcKP5a8HCd0ygUnLT8BF4MZ/E=";
-        extraPrefix = "";
-      })
-
-      # Add "-target-feature +aes" to the arm crc32c build flags
-      (fetchpatch2 {
-        url = "https://github.com/chromium/chromium/commit/9f43d823b6b4cdea62f0cc7563ff01f9239b8970.patch";
-        hash = "sha256-2WCx+ZOWA8ZyV2yiSQLx9uFZOoeWQHxLqwLEZsV41QU=";
-        stripLen = 1;
-        extraPrefix = "src/3rdparty/chromium/";
-      })
-
-      # Fix build with clang and libc++ 19
-      # https://github.com/freebsd/freebsd-ports/commit/0ddd6468fb3cb9ba390973520517cb1ca2cd690d
-      (fetchpatch2 {
-        url = "https://github.com/freebsd/freebsd-ports/raw/0ddd6468fb3cb9ba390973520517cb1ca2cd690d/www/qt5-webengine/files/patch-libc++19";
-        hash = "sha256-pSVPnuEpjFHW60dbId5sZ3zHP709EWG4LSWoS+TkgcQ=";
-        extraPrefix = "";
-      })
-      (fetchpatch2 {
-        url = "https://github.com/freebsd/freebsd-ports/raw/0ddd6468fb3cb9ba390973520517cb1ca2cd690d/www/qt5-webengine/files/patch-src_3rdparty_chromium_third__party_blink_renderer_platform_wtf_hash__table.h";
-        hash = "sha256-+vyWC7Indd1oBhvL5fMTlIH4mM4INgISZFAbHsq32Lg=";
-        extraPrefix = "";
-      })
-      (fetchpatch2 {
-        url = "https://github.com/freebsd/freebsd-ports/raw/0ddd6468fb3cb9ba390973520517cb1ca2cd690d/www/qt5-webengine/files/patch-src_3rdparty_chromium_third__party_perfetto_include_perfetto_tracing_internal_track__event__data__source.h";
-        hash = "sha256-DcAYOV9b30ogPCiedvQimEmiZpUJquk5j6WLjJxR54U=";
-        extraPrefix = "";
-      })
-
-      # Fix the build with gperf ≥ 3.2 and Clang 19.
-      ./qtwebengine-gperf-3.2.patch
-    ];
-
-    postPatch = ''
-      # Patch Chromium build tools
-      (
-        cd src/3rdparty/chromium;
-
-        patch -p1 < ${
-          (fetchpatch {
-            # support for building with python 3.12
-            name = "python312-six.patch";
-            url = "https://gitlab.archlinux.org/archlinux/packaging/packages/qt5-webengine/-/raw/6b0c0e76e0934db2f84be40cb5978cee47266e78/python3.12-six.patch";
-            hash = "sha256-YgP9Sq5+zTC+U7+0hQjZokwb+fytk0UEIJztUXFhTkI=";
-          })
-        }
-
-        # Manually fix unsupported shebangs
-        substituteInPlace third_party/harfbuzz-ng/src/src/update-unicode-tables.make \
-          --replace "/usr/bin/env -S make -f" "/usr/bin/make -f" || true
-
-        # TODO: be more precise
-        patchShebangs .
-      )
-    ''
-    # Prevent Chromium build script from making the path to `clang` relative to
-    # the build directory.  `clang_base_path` is the value of `QMAKE_CLANG_DIR`
-    # from `src/core/config/mac_osx.pri`.
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace ./src/3rdparty/chromium/build/toolchain/mac/BUILD.gn \
-        --replace 'prefix = rebase_path("$clang_base_path/bin/", root_build_dir)' 'prefix = "$clang_base_path/bin/"'
-    ''
-    # Patch library paths in Qt sources
-    + ''
-      sed -i \
-        -e "s,QLibraryInfo::location(QLibraryInfo::DataPath),QLatin1String(\"$out\"),g" \
-        -e "s,QLibraryInfo::location(QLibraryInfo::TranslationsPath),QLatin1String(\"$out/translations\"),g" \
-        -e "s,QLibraryInfo::location(QLibraryInfo::LibraryExecutablesPath),QLatin1String(\"$out/libexec\"),g" \
-        src/core/web_engine_library_info.cpp
-    ''
-    # Patch library paths in Chromium sources
-    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      sed -i -e '/lib_loader.*Load/s!"\(libudev\.so\)!"${lib.getLib systemd}/lib/\1!' \
-        src/3rdparty/chromium/device/udev_linux/udev?_loader.cc
-
-      sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
-        src/3rdparty/chromium/gpu/config/gpu_info_collector_linux.cc
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace src/buildtools/config/mac_osx.pri \
-        --replace 'QMAKE_CLANG_DIR = "/usr"' 'QMAKE_CLANG_DIR = "${stdenv.cc}"'
-
-      # Use system ffmpeg
-      echo "gn_args += use_system_ffmpeg=true" >> src/core/config/mac_osx.pri
-      echo "LIBS += -lavformat -lavcodec -lavutil" >> src/core/core_common.pri
-    ''
-    + postPatch;
-
-    env = {
-      NIX_CFLAGS_COMPILE = toString (
-        lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-          "-w "
-        ]
-        ++ lib.optionals stdenv.cc.isGNU [
-          # with gcc8, -Wclass-memaccess became part of -Wall and this exceeds the logging limit
-          "-Wno-class-memaccess"
-        ]
-        ++ lib.optionals (stdenv.hostPlatform.gcc.arch or "" == "sandybridge") [
-          # it fails when compiled with -march=sandybridge https://github.com/NixOS/nixpkgs/pull/59148#discussion_r276696940
-          # TODO: investigate and fix properly
-          "-march=westmere"
-        ]
-        ++ lib.optionals stdenv.cc.isClang [
-          "-Wno-elaborated-enum-base"
-          # 5.15.17: need to silence these two warnings
-          # https://trac.macports.org/ticket/70850
-          "-Wno-enum-constexpr-conversion"
-          "-Wno-unused-but-set-variable"
-          # Clang 19
-          "-Wno-error=missing-template-arg-list-after-template-kw"
-        ]
-      );
-    }
-    // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
-      NIX_CFLAGS_LINK = "-Wl,--no-warn-search-mismatch";
-      "NIX_CFLAGS_LINK_${buildPackages.stdenv.cc.suffixSalt}" = "-Wl,--no-warn-search-mismatch";
-    };
-
-    preConfigure = ''
-      export NINJAFLAGS=-j$NIX_BUILD_CORES
-
-      if [ -d "$PWD/tools/qmake" ]; then
-          QMAKEPATH="$PWD/tools/qmake''${QMAKEPATH:+:}$QMAKEPATH"
-      fi
-    ''
-    + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-      export QMAKE_CC=$CC
-      export QMAKE_CXX=$CXX
-      export QMAKE_LINK=$CXX
-      export QMAKE_AR=$AR
-    '';
-
-    qmakeFlags = [
-      "--"
-      "-system-ffmpeg"
-    ]
-    ++ lib.optionals (pipewireSupport && stdenv.buildPlatform == stdenv.hostPlatform) [
-      "-webengine-webrtc-pipewire"
-    ]
-    ++ lib.optionals enableProprietaryCodecs [
-      "-proprietary-codecs"
-    ];
-
-    propagatedBuildInputs = [
-      qtdeclarative
-      qtquickcontrols
-      qtlocation
-      qtwebchannel
-
-      # Image formats
-      libjpeg
-      libpng
-      libtiff
-      libwebp
-
-      # Video formats
-      srtp
-      libvpx
-
-      # Audio formats
-      libopus
-
-      # Text rendering
-      harfbuzz
-      icu
-
-      expat
-      libevent
-      ffmpeg_7
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      dbus
-      zlib
-      minizip
-      snappy
-      nss
-      protobuf
-      jsoncpp
-
-      # Audio formats
-      alsa-lib
-      pulseaudio
-
-      # Text rendering
-      fontconfig
-      freetype
-
-      libcap
-      pciutils
-
-      # X11 libs
-      xrandr
-      libxscrnsaver
-      libxcursor
-      libxrandr
-      libpciaccess
-      libxtst
-      libxcomposite
-      libxdamage
-      libdrm
-      libxkbfile
-
-    ]
-    ++ lib.optionals pipewireSupport [
-      # Pipewire
-      pipewire
-    ]
-
-    # FIXME These dependencies shouldn't be needed but can't find a way
-    # around it. Chromium pulls this in while bootstrapping GN.
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      cctools.libtool
-    ];
-
-    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-      cups
-
-      # `sw_vers` is used by `src/3rdparty/chromium/build/config/mac/sdk_info.py`
-      # to get some information about the host platform.
-      (writeScriptBin "sw_vers" ''
-        #!${stdenv.shell}
-
-        while [ $# -gt 0 ]; do
-          case "$1" in
-            -buildVersion) echo "17E199";;
-          *) break ;;
-
-          esac
-          shift
-        done
-      '')
-    ];
-
-    dontUseNinjaBuild = true;
-    dontUseNinjaInstall = true;
-
-    postInstall =
-      lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-        mkdir -p $out/libexec
-      ''
-      + lib.optionalString stdenv.hostPlatform.isLinux ''
-        cat > $out/libexec/qt.conf <<EOF
-        [Paths]
-        Prefix = ..
-        EOF
-
-      ''
-      + ''
-        # Fix for out-of-sync QtWebEngine and Qt releases (since 5.15.3)
-        sed 's/${lib.head (lib.splitString "-" version)} /${qtCompatVersion} /' -i "$out"/lib/cmake/*/*Config.cmake
-      '';
-
-    requiredSystemFeatures = [ "big-parallel" ];
-
-    meta = {
-      description = "Web engine based on the Chromium web browser";
-      mainProgram = "qwebengine_convert_dict";
-      maintainers = [ ];
-
-      # qtwebengine-5.15.8: "QtWebEngine can only be built for x86,
-      # x86-64, ARM, Aarch64, and MIPSel architectures."
-      platforms =
-        with lib.systems.inspect.patterns;
-        let
-          inherit (lib.systems.inspect) patternLogicalAnd;
-        in
-        lib.concatMap (patternLogicalAnd isUnix) (
-          lib.concatMap lib.toList [
-            isx86_32
-            isx86_64
-            isAarch32
-            isAarch64
-            (patternLogicalAnd isMips isLittleEndian)
-          ]
-        );
-
-      # This build takes a long time; particularly on slow architectures
-      timeout = 24 * 3600;
-
-      knownVulnerabilities = [
-        ''
-          qt5 qtwebengine is unmaintained upstream since april 2025.
-          It is based on chromium 87.0.4280.144, and supposedly patched up to 135.0.7049.95 which is outdated.
-
-          Security issues are frequently discovered in chromium.
-          The following list of CVEs was fixed in the life cycle of chromium 138 and likely also affects qtwebengine:
-          - CVE-2025-8879
-          - CVE-2025-8880
-          - CVE-2025-8901
-          - CVE-2025-8881
-          - CVE-2025-8882
-          - CVE-2025-8576
-          - CVE-2025-8577
-          - CVE-2025-8578
-          - CVE-2025-8579
-          - CVE-2025-8580
-          - CVE-2025-8581
-          - CVE-2025-8582
-          - CVE-2025-8583
-          - CVE-2025-8292
-          - CVE-2025-8010
-          - CVE-2025-8011
-          - CVE-2025-7656
-          - CVE-2025-6558 (known to be exploited in the wild)
-          - CVE-2025-7657
-          - CVE-2025-6554
-          - CVE-2025-6555
-          - CVE-2025-6556
-          - CVE-2025-6557
-
-          The actual list of CVEs affecting qtwebengine is likely much longer,
-          as this list is missing issues fixed in chromium 136/137 and even more
-          issues are continuously discovered and lack upstream fixes in qtwebengine.
-        ''
-      ];
-    };
-
-  }
-  // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
-    configurePlatforms = [ ];
-    # to get progress output in `nix-build` and `nix build -L`
-    preBuild = ''
-      export TERM=dumb
-    '';
-    depsBuildBuild = [
-      pkgsBuildBuild.stdenv
-      zlib
-      nss
-      nspr
-    ];
-
-  }
-)
