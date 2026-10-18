From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] various: migrate to pkgs/by-name (part 1)
Date: Sun, 18 Oct 2026 19:06:14 +0000
Message-ID: <575712.patch.96d0c67ecb56@nixpkgs.nixlore.dev>
In-Reply-To: <575712@nixpkgs.nixlore.dev>
References: <575712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575712/commits/96d0c67ecb56c42d59a409785442088fc31f4c6b
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fb/fbc/package.nix               | 144 +++++++++++++++++
 pkgs/by-name/fw/fwts/package.nix              |  68 ++++++++
 .../qgnomeplatform/hardcode-gsettings.patch   |  25 +++
 pkgs/by-name/qg/qgnomeplatform/package.nix    |  94 +++++++++++
 .../qg/qgnomeplatform/qt6-cursor-fix.patch    |  53 ++++++
 pkgs/by-name/qg/qgnomeplatform/qt6_10.patch   | 140 ++++++++++++++++
 pkgs/by-name/sm/smlnj/llvm.nix                |  50 ++++++
 pkgs/by-name/sm/smlnj/package.nix             | 120 ++++++++++++++
 pkgs/by-name/ul/ultrastar-creator/package.nix | 109 +++++++++++++
 pkgs/by-name/ul/ultrastar-manager/package.nix | 153 ++++++++++++++++++
 pkgs/development/compilers/fbc/default.nix    | 144 -----------------
 pkgs/development/compilers/smlnj/default.nix  | 120 --------------
 pkgs/development/compilers/smlnj/llvm.nix     |  50 ------
 .../libraries/qgnomeplatform/default.nix      |  94 -----------
 .../qgnomeplatform/hardcode-gsettings.patch   |  25 ---
 .../qgnomeplatform/qt6-cursor-fix.patch       |  53 ------
 .../libraries/qgnomeplatform/qt6_10.patch     | 140 ----------------
 pkgs/os-specific/linux/fwts/default.nix       |  68 --------
 pkgs/tools/misc/ultrastar-creator/default.nix | 109 -------------
 pkgs/tools/misc/ultrastar-manager/default.nix | 153 ------------------
 pkgs/top-level/all-packages.nix               |  13 --
 21 files changed, 956 insertions(+), 969 deletions(-)
 create mode 100644 pkgs/by-name/fb/fbc/package.nix
 create mode 100644 pkgs/by-name/fw/fwts/package.nix
 create mode 100644 pkgs/by-name/qg/qgnomeplatform/hardcode-gsettings.patch
 create mode 100644 pkgs/by-name/qg/qgnomeplatform/package.nix
 create mode 100644 pkgs/by-name/qg/qgnomeplatform/qt6-cursor-fix.patch
 create mode 100644 pkgs/by-name/qg/qgnomeplatform/qt6_10.patch
 create mode 100644 pkgs/by-name/sm/smlnj/llvm.nix
 create mode 100644 pkgs/by-name/sm/smlnj/package.nix
 create mode 100644 pkgs/by-name/ul/ultrastar-creator/package.nix
 create mode 100644 pkgs/by-name/ul/ultrastar-manager/package.nix
 delete mode 100644 pkgs/development/compilers/fbc/default.nix
 delete mode 100644 pkgs/development/compilers/smlnj/default.nix
 delete mode 100644 pkgs/development/compilers/smlnj/llvm.nix
 delete mode 100644 pkgs/development/libraries/qgnomeplatform/default.nix
 delete mode 100644 pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
 delete mode 100644 pkgs/development/libraries/qgnomeplatform/qt6-cursor-fix.patch
 delete mode 100644 pkgs/development/libraries/qgnomeplatform/qt6_10.patch
 delete mode 100644 pkgs/os-specific/linux/fwts/default.nix
 delete mode 100644 pkgs/tools/misc/ultrastar-creator/default.nix
 delete mode 100644 pkgs/tools/misc/ultrastar-manager/default.nix

diff --git a/pkgs/by-name/fb/fbc/package.nix b/pkgs/by-name/fb/fbc/package.nix
new file mode 100644
index 000000000000..0b99d8209d29
--- /dev/null
+++ b/pkgs/by-name/fb/fbc/package.nix
@@ -0,0 +1,144 @@
+{
+  stdenv,
+  buildPackages,
+  lib,
+  fetchzip,
+  gpm,
+  libffi,
+  libGL,
+  libx11,
+  libxext,
+  libxpm,
+  libxrandr,
+  ncurses,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "fbc";
+  version = "1.10.1";
+
+  src = fetchzip {
+    # Bootstrap tarball has sources pretranslated from FreeBASIC to C
+    url = "https://github.com/freebasic/fbc/releases/download/${version}/FreeBASIC-${version}-source-bootstrap.tar.xz";
+    hash = "sha256-LBROv3m1DrEfSStMbNuLC+fldYNfSS+D09bJyNMNPP0=";
+  };
+
+  postPatch = ''
+    patchShebangs tests/warnings/test.sh
+  '';
+
+  dontConfigure = true;
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    buildPackages.ncurses
+    buildPackages.libffi
+  ];
+
+  buildInputs = [
+    ncurses
+    libffi
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gpm
+    libGL
+    libx11
+    libxext
+    libxpm
+    libxrandr
+  ];
+
+  enableParallelBuilding = true;
+
+  hardeningDisable = [
+    "format"
+  ];
+
+  makeFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    "TARGET=${stdenv.hostPlatform.config}"
+  ];
+
+  preBuild = ''
+    export buildJobs=$NIX_BUILD_CORES
+    if [ -z "$enableParallelBuilding" ]; then
+      buildJobs=1
+    fi
+
+    echo Bootstrap an unpatched build compiler
+    make bootstrap-minimal -j$buildJobs \
+      BUILD_PREFIX=${buildPackages.stdenv.cc.targetPrefix} LD=${buildPackages.stdenv.cc.targetPrefix}ld
+
+    echo Compile patched build compiler and host rtlib
+    make compiler -j$buildJobs \
+      "FBC=$PWD/bin/fbc${stdenv.buildPlatform.extensions.executable} -i $PWD/inc" \
+      BUILD_PREFIX=${buildPackages.stdenv.cc.targetPrefix} LD=${buildPackages.stdenv.cc.targetPrefix}ld
+    make rtlib -j$buildJobs \
+      "FBC=$PWD/bin/fbc${stdenv.buildPlatform.extensions.executable} -i $PWD/inc" \
+      ${
+        if (stdenv.buildPlatform == stdenv.hostPlatform) then
+          "BUILD_PREFIX=${buildPackages.stdenv.cc.targetPrefix} LD=${buildPackages.stdenv.cc.targetPrefix}ld"
+        else
+          "TARGET=${stdenv.hostPlatform.config}"
+      }
+
+    echo Install patched build compiler and host rtlib to local directory
+    make install-compiler prefix=$PWD/patched-fbc
+    make install-rtlib prefix=$PWD/patched-fbc ${
+      lib.optionalString (
+        stdenv.buildPlatform != stdenv.hostPlatform
+      ) "TARGET=${stdenv.hostPlatform.config}"
+    }
+    make clean
+
+    echo Compile patched host everything with previous patched stage
+    buildFlagsArray+=("FBC=$PWD/patched-fbc/bin/fbc${stdenv.buildPlatform.extensions.executable} -i $PWD/inc")
+  '';
+
+  installFlags = [
+    "prefix=${placeholder "out"}"
+  ];
+
+  # Tests do not work when cross-compiling even if build platform can execute
+  # host binaries, compiler struggles to find the cross compiler's libgcc_s
+  doCheck = stdenv.buildPlatform == stdenv.hostPlatform;
+
+  checkTarget = "unit-tests warning-tests log-tests";
+
+  checkFlags = [
+    "UNITTEST_RUN_ARGS=--verbose" # see what unit-tests are doing
+    "ABORT_CMD=false" # abort log-tests on failure
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    # Some tests fail with too much parallelism
+    export maxCheckJobs=50
+    export checkJobs=$(($NIX_BUILD_CORES<=$maxCheckJobs ? $NIX_BUILD_CORES : $maxCheckJobs))
+    if [ -z "$enableParallelChecking" ]; then
+      checkJobs=1
+    fi
+
+    # Run check targets in series, else the logs are a mess
+    for target in $checkTarget; do
+      make $target -j$checkJobs $makeFlags $checkFlags
+    done
+
+    runHook postCheck
+  '';
+
+  meta = {
+    homepage = "https://www.freebasic.net/";
+    description = "Multi-platform BASIC Compiler";
+    mainProgram = "fbc";
+    longDescription = ''
+      FreeBASIC is a completely free, open-source, multi-platform BASIC compiler (fbc),
+      with syntax similar to (and support for) MS-QuickBASIC, that adds new features
+      such as pointers, object orientation, unsigned data types, inline assembly,
+      and many others.
+    '';
+    license = lib.licenses.gpl2Plus; # runtime & graphics libraries are LGPLv2+ w/ static linking exception
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = with lib.platforms; windows ++ linux;
+  };
+}
diff --git a/pkgs/by-name/fw/fwts/package.nix b/pkgs/by-name/fw/fwts/package.nix
new file mode 100644
index 000000000000..c1a893b72b24
--- /dev/null
+++ b/pkgs/by-name/fw/fwts/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  glib,
+  json_c,
+  flex,
+  bison,
+  dtc,
+  pciutils,
+  dmidecode,
+  acpica-tools,
+  libbsd,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fwts";
+  version = "26.07.00";
+
+  src = fetchFromGitHub {
+    owner = "fwts";
+    repo = "fwts";
+    rev = "V${finalAttrs.version}";
+    hash = "sha256-82rk3yOvQCBfq833xiD82QParDJi8voszMGp47UR0qk=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    json_c
+    flex
+    bison
+    dtc
+    pciutils
+    dmidecode
+    acpica-tools
+    libbsd
+    zlib
+  ];
+
+  postPatch = ''
+    substituteInPlace src/lib/include/fwts_binpaths.h \
+      --replace-fail "/usr/bin/lspci"      "${pciutils}/bin/lspci" \
+      --replace-fail "/usr/sbin/dmidecode" "${dmidecode}/bin/dmidecode" \
+      --replace-fail "/usr/bin/iasl"       "${acpica-tools}/bin/iasl"
+
+    substituteInPlace src/lib/src/fwts_devicetree.c \
+                      src/devicetree/dt_base/dt_base.c \
+      --replace-fail "dtc -I" "${dtc}/bin/dtc -I"
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://wiki.ubuntu.com/FirmwareTestSuite";
+    description = "Firmware Test Suite";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ tadfisher ];
+  };
+})
diff --git a/pkgs/by-name/qg/qgnomeplatform/hardcode-gsettings.patch b/pkgs/by-name/qg/qgnomeplatform/hardcode-gsettings.patch
new file mode 100644
index 000000000000..40f7f98f25c7
--- /dev/null
+++ b/pkgs/by-name/qg/qgnomeplatform/hardcode-gsettings.patch
@@ -0,0 +1,25 @@
+diff --git a/src/common/gnomesettings.cpp b/src/common/gnomesettings.cpp
+index 717cc9b..ee255ea 100644
+--- a/src/common/gnomesettings.cpp
++++ b/src/common/gnomesettings.cpp
+@@ -150,10 +150,18 @@ GnomeSettingsPrivate::GnomeSettingsPrivate(QObject *parent)
+     : GnomeSettings(parent)
+     , m_usePortal(checkUsePortalSupport())
+     , m_canUseFileChooserPortal(!m_usePortal)
+-    , m_gnomeDesktopSettings(g_settings_new("org.gnome.desktop.wm.preferences"))
+-    , m_settings(g_settings_new("org.gnome.desktop.interface"))
+     , m_fallbackFont(new QFont(QLatin1String("Sans"), 10))
+ {
++    g_autoptr(GSettingsSchemaSource) schemaSource = nullptr;
++    g_autoptr(GSettingsSchema) gnomeDesktopSchema = nullptr;
++    g_autoptr(GSettingsSchema) settingsSchema = nullptr;
++
++    schemaSource = g_settings_schema_source_new_from_directory("@gds_gsettings_path@", g_settings_schema_source_get_default(), true, nullptr);
++    gnomeDesktopSchema = g_settings_schema_source_lookup(schemaSource, "org.gnome.desktop.wm.preferences", false);
++    m_gnomeDesktopSettings = g_settings_new_full(gnomeDesktopSchema, nullptr, nullptr);
++    settingsSchema = g_settings_schema_source_lookup(schemaSource, "org.gnome.desktop.interface", false);
++    m_settings = g_settings_new_full(settingsSchema, nullptr, nullptr);
++
+     gtk_init(nullptr, nullptr);
+ 
+     // Set log handler to suppress false GtkDialog warnings
diff --git a/pkgs/by-name/qg/qgnomeplatform/package.nix b/pkgs/by-name/qg/qgnomeplatform/package.nix
new file mode 100644
index 000000000000..bac8395333b4
--- /dev/null
+++ b/pkgs/by-name/qg/qgnomeplatform/package.nix
@@ -0,0 +1,94 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  pkg-config,
+  adwaita-qt,
+  adwaita-qt6,
+  glib,
+  gtk3,
+  qt5,
+  qt6,
+  replaceVars,
+  gsettings-desktop-schemas,
+  useQt6 ? false,
+}:
+
+let
+  qt = if useQt6 then qt6 else qt5;
+  inherit (qt)
+    qtbase
+    qtwayland
+    ;
+in
+stdenv.mkDerivation rec {
+  pname = "qgnomeplatform";
+  version = "0.8.4";
+
+  src = fetchFromGitHub {
+    owner = "FedoraQt";
+    repo = "QGnomePlatform";
+    rev = version;
+    hash = "sha256-DaIBtWmce+58OOhqFG5802c3EprBAtDXhjiSPIImoOM=";
+  };
+
+  patches = [
+    # Hardcode GSettings schema path to avoid crashes from missing schemas
+    (replaceVars ./hardcode-gsettings.patch {
+      gds_gsettings_path = glib.getSchemaPath gsettings-desktop-schemas;
+    })
+
+    # Backport cursor fix for Qt6 apps
+    # Adjusted from https://github.com/FedoraQt/QGnomePlatform/pull/138
+    ./qt6-cursor-fix.patch
+
+    # fixing build with Qt>=6.10
+    ./qt6_10.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    qtbase
+    qtwayland
+  ]
+  ++ lib.optionals (!useQt6) [
+    adwaita-qt
+  ]
+  ++ lib.optionals useQt6 [
+    adwaita-qt6
+  ];
+
+  # Qt setup hook complains about missing `wrapQtAppsHook` otherwise.
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    "-DGLIB_SCHEMAS_DIR=${glib.getSchemaPath gsettings-desktop-schemas}"
+    "-DQT_PLUGINS_DIR=${placeholder "out"}/${qtbase.qtPluginPrefix}"
+
+    # Workaround CMake 4 compat
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.31")
+  ]
+  ++ lib.optionals useQt6 [
+    "-DUSE_QT6=true"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "QPlatformTheme for a better Qt application inclusion in GNOME";
+    homepage = "https://github.com/FedoraQt/QGnomePlatform";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/qg/qgnomeplatform/qt6-cursor-fix.patch b/pkgs/by-name/qg/qgnomeplatform/qt6-cursor-fix.patch
new file mode 100644
index 000000000000..40438aae33ed
--- /dev/null
+++ b/pkgs/by-name/qg/qgnomeplatform/qt6-cursor-fix.patch
@@ -0,0 +1,53 @@
+diff --git a/src/common/gnomesettings.cpp b/src/common/gnomesettings.cpp
+index 961f75d..d947eb2 100644
+--- a/src/common/gnomesettings.cpp
++++ b/src/common/gnomesettings.cpp
+@@ -210,7 +210,7 @@ GnomeSettingsPrivate::GnomeSettingsPrivate(QObject *parent)
+                                               QStringLiteral("SettingChanged"), this, SLOT(portalSettingChanged(QString,QString,QDBusVariant)));
+     }
+ 
+-    if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
++    if (true) {
+         cursorSizeChanged();
+         cursorThemeChanged();
+     }
+@@ -347,11 +347,11 @@ void GnomeSettingsPrivate::gsettingPropertyChanged(GSettings *settings, gchar *k
+     } else if (changedProperty == QStringLiteral("monospace-font-name")) {
+         gnomeSettings->fontChanged();
+     } else if (changedProperty == QStringLiteral("cursor-size")) {
+-        if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
++        if (true) {
+             gnomeSettings->cursorSizeChanged();
+         }
+     } else if (changedProperty == QStringLiteral("cursor-theme")) {
+-        if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
++        if (true) {
+             gnomeSettings->cursorThemeChanged();
+         }
+     // Org.gnome.wm.preferences
+@@ -393,13 +393,23 @@ void GnomeSettingsPrivate::cursorBlinkTimeChanged()
+ void GnomeSettingsPrivate::cursorSizeChanged()
+ {
+     int cursorSize = getSettingsProperty<int>(QStringLiteral("cursor-size"));
+-    qputenv("XCURSOR_SIZE", QString::number(cursorSize).toUtf8());
++    if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
++        qputenv("XCURSOR_SIZE", QString::number(cursorSize).toUtf8());
++    }
++#if QT_VERSION >= QT_VERSION_CHECK(6, 5, 0)
++    m_hints[QPlatformTheme::MouseCursorSize] = QSize(cursorSize, cursorSize);
++#endif
+ }
+ 
+ void GnomeSettingsPrivate::cursorThemeChanged()
+ {
+     const QString cursorTheme = getSettingsProperty<QString>(QStringLiteral("cursor-theme"));
+-    qputenv("XCURSOR_THEME", cursorTheme.toUtf8());
++    if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
++        qputenv("XCURSOR_THEME", cursorTheme.toUtf8());
++    }
++#if QT_VERSION >= QT_VERSION_CHECK(6, 5, 0)
++    m_hints[QPlatformTheme::MouseCursorTheme] = cursorTheme;
++#endif
+ }
+ 
+ void GnomeSettingsPrivate::fontChanged()
diff --git a/pkgs/by-name/qg/qgnomeplatform/qt6_10.patch b/pkgs/by-name/qg/qgnomeplatform/qt6_10.patch
new file mode 100644
index 000000000000..93466e80ef28
--- /dev/null
+++ b/pkgs/by-name/qg/qgnomeplatform/qt6_10.patch
@@ -0,0 +1,140 @@
+diff --git a/src/common/CMakeLists.txt b/src/common/CMakeLists.txt
+index e6dcf06..287824c 100644
+--- a/src/common/CMakeLists.txt
++++ b/src/common/CMakeLists.txt
+@@ -3,6 +3,10 @@ set(common_SRCS
+     gnomesettings.cpp
+ )
+ 
++if(QT_VERSION_MAJOR EQUAL 6)
++    find_package(Qt6 REQUIRED COMPONENTS GuiPrivate)
++endif()
++
+ add_library(qgnomeplatform${LIBQGNOMEPLATFORM_SUFFIX} SHARED ${common_SRCS})
+ target_link_libraries(qgnomeplatform${LIBQGNOMEPLATFORM_SUFFIX}
+     Qt${QT_VERSION_MAJOR}::Core
+diff --git a/src/decoration/CMakeLists.txt b/src/decoration/CMakeLists.txt
+index a6fb227..7b6647c 100644
+--- a/src/decoration/CMakeLists.txt
++++ b/src/decoration/CMakeLists.txt
+@@ -8,6 +8,11 @@ set(decoration_SRCS
+     qgnomeplatformdecoration.cpp
+ )
+ 
++if(QT_VERSION_MAJOR EQUAL 6)
++    find_package(Qt6 REQUIRED COMPONENTS GuiPrivate)
++    find_package(Qt6 REQUIRED COMPONENTS WaylandClientPrivate)
++endif()
++
+ add_library(qgnomeplatformdecoration MODULE ${decoration_SRCS})
+ target_link_libraries(qgnomeplatformdecoration
+     qgnomeplatform${LIBQGNOMEPLATFORM_SUFFIX}
+diff --git a/src/decoration/qgnomeplatformdecoration.cpp b/src/decoration/qgnomeplatformdecoration.cpp
+index a719cb3..79c0be0 100644
+--- a/src/decoration/qgnomeplatformdecoration.cpp
++++ b/src/decoration/qgnomeplatformdecoration.cpp
+@@ -616,8 +616,12 @@ void QGnomePlatformDecoration::processMouseTop(QWaylandInputDevice *inputDevice,
+         if (local.x() <= margins().left()) {
+             //top left bit
+ #if QT_CONFIG(cursor)
++#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
++            waylandWindow()->applyCursor(inputDevice, Qt::SizeFDiagCursor);
++#else
+             waylandWindow()->setMouseCursor(inputDevice, Qt::SizeFDiagCursor);
+ #endif
++#endif
+ #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
+             startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_TOP_LEFT, b);
+ #else
+@@ -626,8 +630,12 @@ void QGnomePlatformDecoration::processMouseTop(QWaylandInputDevice *inputDevice,
+         } else if (local.x() > window()->width() + margins().left()) {
+             //top right bit
+ #if QT_CONFIG(cursor)
++#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
++            waylandWindow()->applyCursor(inputDevice, Qt::SizeBDiagCursor);
++#else
+             waylandWindow()->setMouseCursor(inputDevice, Qt::SizeBDiagCursor);
+ #endif
++#endif
+ #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
+             startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_TOP_RIGHT, b);
+ #else
+@@ -636,8 +644,12 @@ void QGnomePlatformDecoration::processMouseTop(QWaylandInputDevice *inputDevice,
+         } else {
+             //top resize bit
+ #if QT_CONFIG(cursor)
++#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
++            waylandWindow()->applyCursor(inputDevice, Qt::SplitVCursor);
++#else
+             waylandWindow()->setMouseCursor(inputDevice, Qt::SplitVCursor);
+ #endif
++#endif
+ #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
+             startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_TOP, b);
+ #else
+@@ -682,8 +694,12 @@ void QGnomePlatformDecoration::processMouseBottom(QWaylandInputDevice *inputDevi
+     if (local.x() <= margins().left()) {
+         //bottom left bit
+ #if QT_CONFIG(cursor)
++#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
++        waylandWindow()->applyCursor(inputDevice, Qt::SizeBDiagCursor);
++#else
+         waylandWindow()->setMouseCursor(inputDevice, Qt::SizeBDiagCursor);
+ #endif
++#endif
+ #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
+         startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_BOTTOM_LEFT, b);
+ #else
+@@ -692,8 +708,12 @@ void QGnomePlatformDecoration::processMouseBottom(QWaylandInputDevice *inputDevi
+     } else if (local.x() > window()->width() + margins().right()) {
+         //bottom right bit
+ #if QT_CONFIG(cursor)
++#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
++        waylandWindow()->applyCursor(inputDevice, Qt::SizeFDiagCursor);
++#else
+         waylandWindow()->setMouseCursor(inputDevice, Qt::SizeFDiagCursor);
+ #endif
++#endif
+ #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
+         startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_BOTTOM_RIGHT, b);
+ #else
+@@ -702,8 +722,12 @@ void QGnomePlatformDecoration::processMouseBottom(QWaylandInputDevice *inputDevi
+     } else {
+         //bottom bit
+ #if QT_CONFIG(cursor)
++#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
++        waylandWindow()->applyCursor(inputDevice, Qt::SplitVCursor);
++#else
+         waylandWindow()->setMouseCursor(inputDevice, Qt::SplitVCursor);
+ #endif
++#endif
+ #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
+         startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_BOTTOM, b);
+ #else
+@@ -717,8 +741,12 @@ void QGnomePlatformDecoration::processMouseLeft(QWaylandInputDevice *inputDevice
+     Q_UNUSED(local)
+     Q_UNUSED(mods)
+ #if QT_CONFIG(cursor)
++#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
++    waylandWindow()->applyCursor(inputDevice, Qt::SplitHCursor);
++#else
+     waylandWindow()->setMouseCursor(inputDevice, Qt::SplitHCursor);
+ #endif
++#endif
+ #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
+         startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_LEFT, b);
+ #else
+@@ -731,8 +759,12 @@ void QGnomePlatformDecoration::processMouseRight(QWaylandInputDevice *inputDevic
+     Q_UNUSED(local)
+     Q_UNUSED(mods)
+ #if QT_CONFIG(cursor)
++#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
++    waylandWindow()->applyCursor(inputDevice, Qt::SplitHCursor);
++#else
+     waylandWindow()->setMouseCursor(inputDevice, Qt::SplitHCursor);
+ #endif
++#endif
+ #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
+         startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_RIGHT, b);
+ #else
+
diff --git a/pkgs/by-name/sm/smlnj/llvm.nix b/pkgs/by-name/sm/smlnj/llvm.nix
new file mode 100644
index 000000000000..46e4b2c67a0b
--- /dev/null
+++ b/pkgs/by-name/sm/smlnj/llvm.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  git,
+  python3,
+  ninja,
+  src,
+  version,
+}:
+let
+  targets =
+    lib.optional stdenv.targetPlatform.isx86_64 "X86"
+    ++ lib.optional stdenv.targetPlatform.isAarch64 "AArch64";
+in
+stdenv.mkDerivation {
+  pname = "smlnj-llvm";
+  inherit version;
+  src = "${src}/runtime/llvm21";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    git
+    python3
+    ninja
+  ];
+
+  cmakeFlags = [
+    "--preset=smlnj-llvm-release"
+    (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" (lib.concatStringsSep ";" targets))
+    (lib.cmakeBool "LLVM_ENABLE_DUMP" true)
+  ];
+
+  meta = {
+    description = "Custom LLVM for Standard ML of New Jersey";
+    homepage = "https://smlnj.org";
+    license = lib.licenses.bsd3;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [
+      skyesoss
+    ];
+  };
+}
diff --git a/pkgs/by-name/sm/smlnj/package.nix b/pkgs/by-name/sm/smlnj/package.nix
new file mode 100644
index 000000000000..a481c668c459
--- /dev/null
+++ b/pkgs/by-name/sm/smlnj/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  fetchurl,
+  automake,
+  autoconf,
+  cmake,
+  coreutils,
+  gnugrep,
+  gnused,
+  gawk,
+  versionCheckHook,
+  bashInteractive,
+}:
+let
+  version = "2026.3";
+  src = fetchFromGitHub {
+    owner = "smlnj";
+    repo = "smlnj";
+    tag = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-DnKvuo+35P8npuc9hwN+eBWsOBVfTxL4mk4mzcYwBtk=";
+  };
+
+  llvm = callPackage ./llvm.nix { inherit src version; };
+
+  bootFile =
+    if stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isx86_64 then
+      fetchurl {
+        url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/boot.amd64-unix.tgz";
+        hash = "sha256-TaW+EBUPZJx5fI/rZD/RD251bS2mWd++r24SwAARopQ=";
+      }
+    else if stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isAarch64 then
+      fetchurl {
+        url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/boot.arm64-unix.tgz";
+        hash = "sha256-54JTOkRyD3qojwH5L1hxiC/ECmzVA9OHAvb6ABZjW7o=";
+      }
+    else
+      throw "Unsupported host platform: ${stdenv.hostPlatform.config}";
+
+in
+stdenv.mkDerivation {
+  pname = "smlnj";
+  inherit src version;
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    cmake
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontUseCmakeConfigure = true;
+
+  postPatch = ''
+    substituteInPlace config/_ml-build \
+      --replace-fail '#!@SHELL@' '#!${lib.getExe bashInteractive}'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    unpackFile ${bootFile}
+    mkdir -pv $out/bin $out/lib bin lib
+    ln -s ${llvm}/bin/llvm-config     bin/llvm-config
+    ln -s ${llvm}/bin/llvm-config     $out/bin/llvm-config
+    ln -s ${llvm}/lib/libCFGCodeGen.a lib/libCFGCodeGen.a
+    ln -s ${llvm}/lib/libCFGCodeGen.a $out/lib/libCFGCodeGen.a
+
+    ./build.sh -install $out
+
+    rm $out/bin/llvm-config $out/lib/libCFGCodeGen.a $out/bin/heap2exec
+
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/bin/.run-sml \
+      --replace-fail basename ${lib.getExe' coreutils "basename"} \
+      --replace-fail grep ${lib.getExe gnugrep} \
+      --replace-fail sed ${lib.getExe gnused}
+    substituteInPlace $out/bin/ml-build \
+      --replace-fail basename ${lib.getExe' coreutils "basename"} \
+      --replace-fail cat ${lib.getExe' coreutils "cat"}
+    substituteInPlace $out/bin/ml-makedepend \
+      --replace-fail rm ${lib.getExe' coreutils "rm"} \
+      --replace-fail cat ${lib.getExe' coreutils "cat"} \
+      --replace-fail awk ${lib.getExe gawk}
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "@SMLversion";
+  doInstallCheck = true;
+
+  passthru.llvm = llvm;
+
+  meta = {
+    description = "Standard ML of New Jersey, a Standard ML compiler";
+    homepage = "https://smlnj.org";
+    downloadPage = "https://smlnj.org/dist/working/${version}/install.html";
+    changelog = "https://smlnj.org/dist/working/${version}/README.html";
+    license = lib.licenses.bsd3;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+    ];
+    maintainers = [ lib.maintainers.skyesoss ];
+    mainProgram = "sml";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
+  };
+}
diff --git a/pkgs/by-name/ul/ultrastar-creator/package.nix b/pkgs/by-name/ul/ultrastar-creator/package.nix
new file mode 100644
index 000000000000..cee19b476b27
--- /dev/null
+++ b/pkgs/by-name/ul/ultrastar-creator/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+  pkg-config,
+  taglib,
+  alsa-lib,
+  pulseaudio,
+  cld2,
+  libbass,
+  libbass_fx,
+  makeDesktopItem,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ultrastar-creator";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "UltraStar-Deluxe";
+    repo = "UltraStar-Creator";
+    tag = finalAttrs.version;
+    hash = "sha256-QWlgMpyNadRh6Tkg1mAtb11mKbk4thE6sCQKiDyR/SA=";
+  };
+
+  postPatch = ''
+    rm -rf lib include/bass include/bass_fx include/cld2
+
+    echo 'const char *revision = "${finalAttrs.version}"; const char *date_time = "unknown";' \
+      > src/version.h
+
+    substituteInPlace src/UltraStar-Creator.pro \
+      --replace-fail 'DESTDIR = ../bin/release' "DESTDIR = $out/bin" \
+      --replace-fail 'DESTDIR = ../bin/debug'   "DESTDIR = $out/bin" \
+      --replace-fail '../include/bass_fx'        '${lib.getLib libbass_fx}/include' \
+      --replace-fail '../include/bass'           '${lib.getLib libbass}/include' \
+      --replace-fail '../include/cld2/public'    '${cld2}/include/cld2/public' \
+      --replace-fail '../include/taglib'         '${lib.getDev taglib}/include'
+
+    sed -i \
+      -e 's|-L"../lib/unix"||' \
+      -e 's|-L"/usr/lib/x86_64-linux-gnu"||' \
+      -e '/QMAKE_POST_LINK/d' \
+      src/UltraStar-Creator.pro
+
+    sed -i \
+      -e '/QMAKE_EXTRA_TARGETS.*revtarget/d' \
+      -e '/PRE_TARGETDEPS.*version\.h/d' \
+      -e '/^revtarget\.target/d' \
+      -e '/^\trevtarget\./d' \
+      -e '/^revtarget\.depends/,/[^\\]$/d' \
+      src/UltraStar-Creator.pro
+  '';
+
+  preConfigure = ''
+    cd src
+  '';
+
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [
+        alsa-lib
+        pulseaudio
+      ]
+    }"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    qt6.qmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    cld2
+    libbass
+    libbass_fx
+    qt6.qtbase
+    taglib
+    alsa-lib
+    pulseaudio
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 ../setup/unix/UltraStar-Creator.png $out/share/icons/hicolor/128x128/apps/ultrastar-creator.png
+    ln -s "$desktopItem/share/applications" "$out/share/"
+
+    runHook postInstall
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = finalAttrs.pname;
+    desktopName = "UltraStar-Creator";
+    exec = "UltraStar-Creator";
+    icon = "ultrastar-creator";
+  };
+
+  meta = {
+    mainProgram = "UltraStar-Creator";
+    description = "Ultrastar karaoke song creation tool";
+    homepage = "https://github.com/UltraStar-Deluxe/UltraStar-Creator";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ mooses ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ul/ultrastar-manager/package.nix b/pkgs/by-name/ul/ultrastar-manager/package.nix
new file mode 100644
index 000000000000..43406536ec63
--- /dev/null
+++ b/pkgs/by-name/ul/ultrastar-manager/package.nix
@@ -0,0 +1,153 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  qt5,
+  symlinkJoin,
+  diffPlugins,
+  taglib,
+  libmediainfo,
+  libzen,
+  libbass,
+}:
+
+let
+  version = "2019-04-23";
+  rev = "ef4524e2239ddbb60f26e05bfba1f4f28cb7b54f";
+  sha256 = "0dl2qp686vbs160b3i9qypb7sv37phy2wn21kgzljbk3wnci3yv4";
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtmultimedia
+    taglib
+    libmediainfo
+    libzen
+    libbass
+  ];
+
+  plugins = [
+    "albumartex"
+    "amazon"
+    "audiotag"
+    "cleanup"
+    "freecovers"
+    "lyric"
+    "preparatory"
+    "rename"
+  ];
+
+  patchedSrc =
+    let
+      src = fetchFromGitHub {
+        owner = "UltraStar-Deluxe";
+        repo = "UltraStar-Manager";
+        inherit rev sha256;
+      };
+    in
+    stdenv.mkDerivation {
+      name = "${src.name}-patched";
+      inherit src;
+
+      nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+      dontInstall = true;
+
+      patchPhase = ''
+        # we don’t want prebuild binaries checked into version control!
+        rm -rf lib include
+
+        # fix up main project file
+        sed -e 's|-L.*unix.*lbass.*$|-lbass|' \
+            -e "/QMAKE_POST_LINK/d" \
+            -e "s|../include/bass|${lib.getLib libbass}/include|g" \
+            -e "s|../include/taglib|${lib.getLib taglib}/include|g" \
+            -e "s|../include/mediainfo|${lib.getLib libmediainfo}/include|g" \
+            -i src/UltraStar-Manager.pro
+
+        # if more plugins start depending on ../../../include,
+        # it should be abstracted out for all .pro files
+        sed -e "s|../../../include/taglib|${lib.getLib taglib}/include/taglib|g" \
+            -i src/plugins/audiotag/audiotag.pro
+
+        mkdir $out
+        mv * $out
+      '';
+    };
+
+  patchApplicationPath = file: path: ''
+    sed -e "s|QCore.*applicationDirPath()|QString(\"${path}\")|" -i "${file}"
+  '';
+
+  buildPlugin =
+    name:
+    stdenv.mkDerivation {
+      name = "ultrastar-manager-${name}-plugin-${version}";
+      src = patchedSrc;
+
+      nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+      buildInputs = [ qt5.qmake ] ++ buildInputs;
+
+      postPatch = ''
+        sed -e "s|DESTDIR = .*$|DESTDIR = $out|" \
+            -i src/plugins/${name}/${name}.pro
+
+        # plugins use the application’s binary folder (wtf)
+        for f in $(grep -lr "QCoreApplication::applicationDirPath" src/plugins); do
+          ${patchApplicationPath "$f" "\$out"}
+        done
+
+      '';
+      preConfigure = ''
+        cd src/plugins/${name}
+      '';
+    };
+
+  builtPlugins = symlinkJoin {
+    name = "ultrastar-manager-plugins-${version}";
+    paths = map buildPlugin plugins;
+  };
+
+in
+stdenv.mkDerivation {
+  pname = "ultrastar-manager";
+  inherit version;
+  src = patchedSrc;
+
+  postPatch = ''
+    sed -e "s|DESTDIR =.*$|DESTDIR = $out/bin|" \
+        -i src/UltraStar-Manager.pro
+    # patch plugin manager to point to the collected plugin folder
+    ${patchApplicationPath "src/plugins/QUPluginManager.cpp" builtPlugins}
+  '';
+
+  buildPhase = ''
+    find -path './src/plugins/*' -prune -type d -print0 \
+      | xargs -0 -i'{}' basename '{}' \
+      | sed -e '/shared/d' \
+      > found_plugins
+    ${diffPlugins plugins "found_plugins"}
+
+    cd src && qmake && make
+  '';
+
+  # is not installPhase so that qt post hooks can run
+  preInstall = ''
+    make install
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    qt5.wrapQtAppsHook
+  ];
+
+  inherit buildInputs;
+
+  meta = {
+    description = "Ultrastar karaoke song manager";
+    mainProgram = "UltraStar-Manager";
+    homepage = "https://github.com/UltraStar-Deluxe/UltraStar-Manager";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/compilers/fbc/default.nix b/pkgs/development/compilers/fbc/default.nix
deleted file mode 100644
index 0b99d8209d29..000000000000
--- a/pkgs/development/compilers/fbc/default.nix
+++ /dev/null
@@ -1,144 +0,0 @@
-{
-  stdenv,
-  buildPackages,
-  lib,
-  fetchzip,
-  gpm,
-  libffi,
-  libGL,
-  libx11,
-  libxext,
-  libxpm,
-  libxrandr,
-  ncurses,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "fbc";
-  version = "1.10.1";
-
-  src = fetchzip {
-    # Bootstrap tarball has sources pretranslated from FreeBASIC to C
-    url = "https://github.com/freebasic/fbc/releases/download/${version}/FreeBASIC-${version}-source-bootstrap.tar.xz";
-    hash = "sha256-LBROv3m1DrEfSStMbNuLC+fldYNfSS+D09bJyNMNPP0=";
-  };
-
-  postPatch = ''
-    patchShebangs tests/warnings/test.sh
-  '';
-
-  dontConfigure = true;
-
-  depsBuildBuild = [
-    buildPackages.stdenv.cc
-    buildPackages.ncurses
-    buildPackages.libffi
-  ];
-
-  buildInputs = [
-    ncurses
-    libffi
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    gpm
-    libGL
-    libx11
-    libxext
-    libxpm
-    libxrandr
-  ];
-
-  enableParallelBuilding = true;
-
-  hardeningDisable = [
-    "format"
-  ];
-
-  makeFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    "TARGET=${stdenv.hostPlatform.config}"
-  ];
-
-  preBuild = ''
-    export buildJobs=$NIX_BUILD_CORES
-    if [ -z "$enableParallelBuilding" ]; then
-      buildJobs=1
-    fi
-
-    echo Bootstrap an unpatched build compiler
-    make bootstrap-minimal -j$buildJobs \
-      BUILD_PREFIX=${buildPackages.stdenv.cc.targetPrefix} LD=${buildPackages.stdenv.cc.targetPrefix}ld
-
-    echo Compile patched build compiler and host rtlib
-    make compiler -j$buildJobs \
-      "FBC=$PWD/bin/fbc${stdenv.buildPlatform.extensions.executable} -i $PWD/inc" \
-      BUILD_PREFIX=${buildPackages.stdenv.cc.targetPrefix} LD=${buildPackages.stdenv.cc.targetPrefix}ld
-    make rtlib -j$buildJobs \
-      "FBC=$PWD/bin/fbc${stdenv.buildPlatform.extensions.executable} -i $PWD/inc" \
-      ${
-        if (stdenv.buildPlatform == stdenv.hostPlatform) then
-          "BUILD_PREFIX=${buildPackages.stdenv.cc.targetPrefix} LD=${buildPackages.stdenv.cc.targetPrefix}ld"
-        else
-          "TARGET=${stdenv.hostPlatform.config}"
-      }
-
-    echo Install patched build compiler and host rtlib to local directory
-    make install-compiler prefix=$PWD/patched-fbc
-    make install-rtlib prefix=$PWD/patched-fbc ${
-      lib.optionalString (
-        stdenv.buildPlatform != stdenv.hostPlatform
-      ) "TARGET=${stdenv.hostPlatform.config}"
-    }
-    make clean
-
-    echo Compile patched host everything with previous patched stage
-    buildFlagsArray+=("FBC=$PWD/patched-fbc/bin/fbc${stdenv.buildPlatform.extensions.executable} -i $PWD/inc")
-  '';
-
-  installFlags = [
-    "prefix=${placeholder "out"}"
-  ];
-
-  # Tests do not work when cross-compiling even if build platform can execute
-  # host binaries, compiler struggles to find the cross compiler's libgcc_s
-  doCheck = stdenv.buildPlatform == stdenv.hostPlatform;
-
-  checkTarget = "unit-tests warning-tests log-tests";
-
-  checkFlags = [
-    "UNITTEST_RUN_ARGS=--verbose" # see what unit-tests are doing
-    "ABORT_CMD=false" # abort log-tests on failure
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    # Some tests fail with too much parallelism
-    export maxCheckJobs=50
-    export checkJobs=$(($NIX_BUILD_CORES<=$maxCheckJobs ? $NIX_BUILD_CORES : $maxCheckJobs))
-    if [ -z "$enableParallelChecking" ]; then
-      checkJobs=1
-    fi
-
-    # Run check targets in series, else the logs are a mess
-    for target in $checkTarget; do
-      make $target -j$checkJobs $makeFlags $checkFlags
-    done
-
-    runHook postCheck
-  '';
-
-  meta = {
-    homepage = "https://www.freebasic.net/";
-    description = "Multi-platform BASIC Compiler";
-    mainProgram = "fbc";
-    longDescription = ''
-      FreeBASIC is a completely free, open-source, multi-platform BASIC compiler (fbc),
-      with syntax similar to (and support for) MS-QuickBASIC, that adds new features
-      such as pointers, object orientation, unsigned data types, inline assembly,
-      and many others.
-    '';
-    license = lib.licenses.gpl2Plus; # runtime & graphics libraries are LGPLv2+ w/ static linking exception
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-    platforms = with lib.platforms; windows ++ linux;
-  };
-}
diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
deleted file mode 100644
index a481c668c459..000000000000
--- a/pkgs/development/compilers/smlnj/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-  fetchFromGitHub,
-  fetchurl,
-  automake,
-  autoconf,
-  cmake,
-  coreutils,
-  gnugrep,
-  gnused,
-  gawk,
-  versionCheckHook,
-  bashInteractive,
-}:
-let
-  version = "2026.3";
-  src = fetchFromGitHub {
-    owner = "smlnj";
-    repo = "smlnj";
-    tag = "v${version}";
-    fetchSubmodules = true;
-    hash = "sha256-DnKvuo+35P8npuc9hwN+eBWsOBVfTxL4mk4mzcYwBtk=";
-  };
-
-  llvm = callPackage ./llvm.nix { inherit src version; };
-
-  bootFile =
-    if stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isx86_64 then
-      fetchurl {
-        url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/boot.amd64-unix.tgz";
-        hash = "sha256-TaW+EBUPZJx5fI/rZD/RD251bS2mWd++r24SwAARopQ=";
-      }
-    else if stdenv.hostPlatform.isUnix && stdenv.hostPlatform.isAarch64 then
-      fetchurl {
-        url = "https://smlnj.cs.uchicago.edu/dist/working/${version}/boot.arm64-unix.tgz";
-        hash = "sha256-54JTOkRyD3qojwH5L1hxiC/ECmzVA9OHAvb6ABZjW7o=";
-      }
-    else
-      throw "Unsupported host platform: ${stdenv.hostPlatform.config}";
-
-in
-stdenv.mkDerivation {
-  pname = "smlnj";
-  inherit src version;
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    cmake
-  ];
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  dontUseCmakeConfigure = true;
-
-  postPatch = ''
-    substituteInPlace config/_ml-build \
-      --replace-fail '#!@SHELL@' '#!${lib.getExe bashInteractive}'
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    unpackFile ${bootFile}
-    mkdir -pv $out/bin $out/lib bin lib
-    ln -s ${llvm}/bin/llvm-config     bin/llvm-config
-    ln -s ${llvm}/bin/llvm-config     $out/bin/llvm-config
-    ln -s ${llvm}/lib/libCFGCodeGen.a lib/libCFGCodeGen.a
-    ln -s ${llvm}/lib/libCFGCodeGen.a $out/lib/libCFGCodeGen.a
-
-    ./build.sh -install $out
-
-    rm $out/bin/llvm-config $out/lib/libCFGCodeGen.a $out/bin/heap2exec
-
-    runHook postBuild
-  '';
-
-  postInstall = ''
-    substituteInPlace $out/bin/.run-sml \
-      --replace-fail basename ${lib.getExe' coreutils "basename"} \
-      --replace-fail grep ${lib.getExe gnugrep} \
-      --replace-fail sed ${lib.getExe gnused}
-    substituteInPlace $out/bin/ml-build \
-      --replace-fail basename ${lib.getExe' coreutils "basename"} \
-      --replace-fail cat ${lib.getExe' coreutils "cat"}
-    substituteInPlace $out/bin/ml-makedepend \
-      --replace-fail rm ${lib.getExe' coreutils "rm"} \
-      --replace-fail cat ${lib.getExe' coreutils "cat"} \
-      --replace-fail awk ${lib.getExe gawk}
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "@SMLversion";
-  doInstallCheck = true;
-
-  passthru.llvm = llvm;
-
-  meta = {
-    description = "Standard ML of New Jersey, a Standard ML compiler";
-    homepage = "https://smlnj.org";
-    downloadPage = "https://smlnj.org/dist/working/${version}/install.html";
-    changelog = "https://smlnj.org/dist/working/${version}/README.html";
-    license = lib.licenses.bsd3;
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryNativeCode
-    ];
-    maintainers = [ lib.maintainers.skyesoss ];
-    mainProgram = "sml";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
-    broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
-  };
-}
diff --git a/pkgs/development/compilers/smlnj/llvm.nix b/pkgs/development/compilers/smlnj/llvm.nix
deleted file mode 100644
index 46e4b2c67a0b..000000000000
--- a/pkgs/development/compilers/smlnj/llvm.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  git,
-  python3,
-  ninja,
-  src,
-  version,
-}:
-let
-  targets =
-    lib.optional stdenv.targetPlatform.isx86_64 "X86"
-    ++ lib.optional stdenv.targetPlatform.isAarch64 "AArch64";
-in
-stdenv.mkDerivation {
-  pname = "smlnj-llvm";
-  inherit version;
-  src = "${src}/runtime/llvm21";
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [
-    cmake
-    git
-    python3
-    ninja
-  ];
-
-  cmakeFlags = [
-    "--preset=smlnj-llvm-release"
-    (lib.cmakeFeature "LLVM_TARGETS_TO_BUILD" (lib.concatStringsSep ";" targets))
-    (lib.cmakeBool "LLVM_ENABLE_DUMP" true)
-  ];
-
-  meta = {
-    description = "Custom LLVM for Standard ML of New Jersey";
-    homepage = "https://smlnj.org";
-    license = lib.licenses.bsd3;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
-    maintainers = with lib.maintainers; [
-      skyesoss
-    ];
-  };
-}
diff --git a/pkgs/development/libraries/qgnomeplatform/default.nix b/pkgs/development/libraries/qgnomeplatform/default.nix
deleted file mode 100644
index bac8395333b4..000000000000
--- a/pkgs/development/libraries/qgnomeplatform/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  nix-update-script,
-  cmake,
-  pkg-config,
-  adwaita-qt,
-  adwaita-qt6,
-  glib,
-  gtk3,
-  qt5,
-  qt6,
-  replaceVars,
-  gsettings-desktop-schemas,
-  useQt6 ? false,
-}:
-
-let
-  qt = if useQt6 then qt6 else qt5;
-  inherit (qt)
-    qtbase
-    qtwayland
-    ;
-in
-stdenv.mkDerivation rec {
-  pname = "qgnomeplatform";
-  version = "0.8.4";
-
-  src = fetchFromGitHub {
-    owner = "FedoraQt";
-    repo = "QGnomePlatform";
-    rev = version;
-    hash = "sha256-DaIBtWmce+58OOhqFG5802c3EprBAtDXhjiSPIImoOM=";
-  };
-
-  patches = [
-    # Hardcode GSettings schema path to avoid crashes from missing schemas
-    (replaceVars ./hardcode-gsettings.patch {
-      gds_gsettings_path = glib.getSchemaPath gsettings-desktop-schemas;
-    })
-
-    # Backport cursor fix for Qt6 apps
-    # Adjusted from https://github.com/FedoraQt/QGnomePlatform/pull/138
-    ./qt6-cursor-fix.patch
-
-    # fixing build with Qt>=6.10
-    ./qt6_10.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    qtbase
-    qtwayland
-  ]
-  ++ lib.optionals (!useQt6) [
-    adwaita-qt
-  ]
-  ++ lib.optionals useQt6 [
-    adwaita-qt6
-  ];
-
-  # Qt setup hook complains about missing `wrapQtAppsHook` otherwise.
-  dontWrapQtApps = true;
-
-  cmakeFlags = [
-    "-DGLIB_SCHEMAS_DIR=${glib.getSchemaPath gsettings-desktop-schemas}"
-    "-DQT_PLUGINS_DIR=${placeholder "out"}/${qtbase.qtPluginPrefix}"
-
-    # Workaround CMake 4 compat
-    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.31")
-  ]
-  ++ lib.optionals useQt6 [
-    "-DUSE_QT6=true"
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "QPlatformTheme for a better Qt application inclusion in GNOME";
-    homepage = "https://github.com/FedoraQt/QGnomePlatform";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch b/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
deleted file mode 100644
index 40f7f98f25c7..000000000000
--- a/pkgs/development/libraries/qgnomeplatform/hardcode-gsettings.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-diff --git a/src/common/gnomesettings.cpp b/src/common/gnomesettings.cpp
-index 717cc9b..ee255ea 100644
---- a/src/common/gnomesettings.cpp
-+++ b/src/common/gnomesettings.cpp
-@@ -150,10 +150,18 @@ GnomeSettingsPrivate::GnomeSettingsPrivate(QObject *parent)
-     : GnomeSettings(parent)
-     , m_usePortal(checkUsePortalSupport())
-     , m_canUseFileChooserPortal(!m_usePortal)
--    , m_gnomeDesktopSettings(g_settings_new("org.gnome.desktop.wm.preferences"))
--    , m_settings(g_settings_new("org.gnome.desktop.interface"))
-     , m_fallbackFont(new QFont(QLatin1String("Sans"), 10))
- {
-+    g_autoptr(GSettingsSchemaSource) schemaSource = nullptr;
-+    g_autoptr(GSettingsSchema) gnomeDesktopSchema = nullptr;
-+    g_autoptr(GSettingsSchema) settingsSchema = nullptr;
-+
-+    schemaSource = g_settings_schema_source_new_from_directory("@gds_gsettings_path@", g_settings_schema_source_get_default(), true, nullptr);
-+    gnomeDesktopSchema = g_settings_schema_source_lookup(schemaSource, "org.gnome.desktop.wm.preferences", false);
-+    m_gnomeDesktopSettings = g_settings_new_full(gnomeDesktopSchema, nullptr, nullptr);
-+    settingsSchema = g_settings_schema_source_lookup(schemaSource, "org.gnome.desktop.interface", false);
-+    m_settings = g_settings_new_full(settingsSchema, nullptr, nullptr);
-+
-     gtk_init(nullptr, nullptr);
- 
-     // Set log handler to suppress false GtkDialog warnings
diff --git a/pkgs/development/libraries/qgnomeplatform/qt6-cursor-fix.patch b/pkgs/development/libraries/qgnomeplatform/qt6-cursor-fix.patch
deleted file mode 100644
index 40438aae33ed..000000000000
--- a/pkgs/development/libraries/qgnomeplatform/qt6-cursor-fix.patch
+++ /dev/null
@@ -1,53 +0,0 @@
-diff --git a/src/common/gnomesettings.cpp b/src/common/gnomesettings.cpp
-index 961f75d..d947eb2 100644
---- a/src/common/gnomesettings.cpp
-+++ b/src/common/gnomesettings.cpp
-@@ -210,7 +210,7 @@ GnomeSettingsPrivate::GnomeSettingsPrivate(QObject *parent)
-                                               QStringLiteral("SettingChanged"), this, SLOT(portalSettingChanged(QString,QString,QDBusVariant)));
-     }
- 
--    if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
-+    if (true) {
-         cursorSizeChanged();
-         cursorThemeChanged();
-     }
-@@ -347,11 +347,11 @@ void GnomeSettingsPrivate::gsettingPropertyChanged(GSettings *settings, gchar *k
-     } else if (changedProperty == QStringLiteral("monospace-font-name")) {
-         gnomeSettings->fontChanged();
-     } else if (changedProperty == QStringLiteral("cursor-size")) {
--        if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
-+        if (true) {
-             gnomeSettings->cursorSizeChanged();
-         }
-     } else if (changedProperty == QStringLiteral("cursor-theme")) {
--        if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
-+        if (true) {
-             gnomeSettings->cursorThemeChanged();
-         }
-     // Org.gnome.wm.preferences
-@@ -393,13 +393,23 @@ void GnomeSettingsPrivate::cursorBlinkTimeChanged()
- void GnomeSettingsPrivate::cursorSizeChanged()
- {
-     int cursorSize = getSettingsProperty<int>(QStringLiteral("cursor-size"));
--    qputenv("XCURSOR_SIZE", QString::number(cursorSize).toUtf8());
-+    if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
-+        qputenv("XCURSOR_SIZE", QString::number(cursorSize).toUtf8());
-+    }
-+#if QT_VERSION >= QT_VERSION_CHECK(6, 5, 0)
-+    m_hints[QPlatformTheme::MouseCursorSize] = QSize(cursorSize, cursorSize);
-+#endif
- }
- 
- void GnomeSettingsPrivate::cursorThemeChanged()
- {
-     const QString cursorTheme = getSettingsProperty<QString>(QStringLiteral("cursor-theme"));
--    qputenv("XCURSOR_THEME", cursorTheme.toUtf8());
-+    if (QGuiApplication::platformName() != QStringLiteral("xcb")) {
-+        qputenv("XCURSOR_THEME", cursorTheme.toUtf8());
-+    }
-+#if QT_VERSION >= QT_VERSION_CHECK(6, 5, 0)
-+    m_hints[QPlatformTheme::MouseCursorTheme] = cursorTheme;
-+#endif
- }
- 
- void GnomeSettingsPrivate::fontChanged()
diff --git a/pkgs/development/libraries/qgnomeplatform/qt6_10.patch b/pkgs/development/libraries/qgnomeplatform/qt6_10.patch
deleted file mode 100644
index 93466e80ef28..000000000000
--- a/pkgs/development/libraries/qgnomeplatform/qt6_10.patch
+++ /dev/null
@@ -1,140 +0,0 @@
-diff --git a/src/common/CMakeLists.txt b/src/common/CMakeLists.txt
-index e6dcf06..287824c 100644
---- a/src/common/CMakeLists.txt
-+++ b/src/common/CMakeLists.txt
-@@ -3,6 +3,10 @@ set(common_SRCS
-     gnomesettings.cpp
- )
- 
-+if(QT_VERSION_MAJOR EQUAL 6)
-+    find_package(Qt6 REQUIRED COMPONENTS GuiPrivate)
-+endif()
-+
- add_library(qgnomeplatform${LIBQGNOMEPLATFORM_SUFFIX} SHARED ${common_SRCS})
- target_link_libraries(qgnomeplatform${LIBQGNOMEPLATFORM_SUFFIX}
-     Qt${QT_VERSION_MAJOR}::Core
-diff --git a/src/decoration/CMakeLists.txt b/src/decoration/CMakeLists.txt
-index a6fb227..7b6647c 100644
---- a/src/decoration/CMakeLists.txt
-+++ b/src/decoration/CMakeLists.txt
-@@ -8,6 +8,11 @@ set(decoration_SRCS
-     qgnomeplatformdecoration.cpp
- )
- 
-+if(QT_VERSION_MAJOR EQUAL 6)
-+    find_package(Qt6 REQUIRED COMPONENTS GuiPrivate)
-+    find_package(Qt6 REQUIRED COMPONENTS WaylandClientPrivate)
-+endif()
-+
- add_library(qgnomeplatformdecoration MODULE ${decoration_SRCS})
- target_link_libraries(qgnomeplatformdecoration
-     qgnomeplatform${LIBQGNOMEPLATFORM_SUFFIX}
-diff --git a/src/decoration/qgnomeplatformdecoration.cpp b/src/decoration/qgnomeplatformdecoration.cpp
-index a719cb3..79c0be0 100644
---- a/src/decoration/qgnomeplatformdecoration.cpp
-+++ b/src/decoration/qgnomeplatformdecoration.cpp
-@@ -616,8 +616,12 @@ void QGnomePlatformDecoration::processMouseTop(QWaylandInputDevice *inputDevice,
-         if (local.x() <= margins().left()) {
-             //top left bit
- #if QT_CONFIG(cursor)
-+#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
-+            waylandWindow()->applyCursor(inputDevice, Qt::SizeFDiagCursor);
-+#else
-             waylandWindow()->setMouseCursor(inputDevice, Qt::SizeFDiagCursor);
- #endif
-+#endif
- #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
-             startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_TOP_LEFT, b);
- #else
-@@ -626,8 +630,12 @@ void QGnomePlatformDecoration::processMouseTop(QWaylandInputDevice *inputDevice,
-         } else if (local.x() > window()->width() + margins().left()) {
-             //top right bit
- #if QT_CONFIG(cursor)
-+#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
-+            waylandWindow()->applyCursor(inputDevice, Qt::SizeBDiagCursor);
-+#else
-             waylandWindow()->setMouseCursor(inputDevice, Qt::SizeBDiagCursor);
- #endif
-+#endif
- #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
-             startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_TOP_RIGHT, b);
- #else
-@@ -636,8 +644,12 @@ void QGnomePlatformDecoration::processMouseTop(QWaylandInputDevice *inputDevice,
-         } else {
-             //top resize bit
- #if QT_CONFIG(cursor)
-+#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
-+            waylandWindow()->applyCursor(inputDevice, Qt::SplitVCursor);
-+#else
-             waylandWindow()->setMouseCursor(inputDevice, Qt::SplitVCursor);
- #endif
-+#endif
- #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
-             startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_TOP, b);
- #else
-@@ -682,8 +694,12 @@ void QGnomePlatformDecoration::processMouseBottom(QWaylandInputDevice *inputDevi
-     if (local.x() <= margins().left()) {
-         //bottom left bit
- #if QT_CONFIG(cursor)
-+#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
-+        waylandWindow()->applyCursor(inputDevice, Qt::SizeBDiagCursor);
-+#else
-         waylandWindow()->setMouseCursor(inputDevice, Qt::SizeBDiagCursor);
- #endif
-+#endif
- #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
-         startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_BOTTOM_LEFT, b);
- #else
-@@ -692,8 +708,12 @@ void QGnomePlatformDecoration::processMouseBottom(QWaylandInputDevice *inputDevi
-     } else if (local.x() > window()->width() + margins().right()) {
-         //bottom right bit
- #if QT_CONFIG(cursor)
-+#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
-+        waylandWindow()->applyCursor(inputDevice, Qt::SizeFDiagCursor);
-+#else
-         waylandWindow()->setMouseCursor(inputDevice, Qt::SizeFDiagCursor);
- #endif
-+#endif
- #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
-         startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_BOTTOM_RIGHT, b);
- #else
-@@ -702,8 +722,12 @@ void QGnomePlatformDecoration::processMouseBottom(QWaylandInputDevice *inputDevi
-     } else {
-         //bottom bit
- #if QT_CONFIG(cursor)
-+#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
-+        waylandWindow()->applyCursor(inputDevice, Qt::SplitVCursor);
-+#else
-         waylandWindow()->setMouseCursor(inputDevice, Qt::SplitVCursor);
- #endif
-+#endif
- #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
-         startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_BOTTOM, b);
- #else
-@@ -717,8 +741,12 @@ void QGnomePlatformDecoration::processMouseLeft(QWaylandInputDevice *inputDevice
-     Q_UNUSED(local)
-     Q_UNUSED(mods)
- #if QT_CONFIG(cursor)
-+#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
-+    waylandWindow()->applyCursor(inputDevice, Qt::SplitHCursor);
-+#else
-     waylandWindow()->setMouseCursor(inputDevice, Qt::SplitHCursor);
- #endif
-+#endif
- #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
-         startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_LEFT, b);
- #else
-@@ -731,8 +759,12 @@ void QGnomePlatformDecoration::processMouseRight(QWaylandInputDevice *inputDevic
-     Q_UNUSED(local)
-     Q_UNUSED(mods)
- #if QT_CONFIG(cursor)
-+#if (QT_VERSION >= QT_VERSION_CHECK(6, 10, 0))
-+    waylandWindow()->applyCursor(inputDevice, Qt::SplitHCursor);
-+#else
-     waylandWindow()->setMouseCursor(inputDevice, Qt::SplitHCursor);
- #endif
-+#endif
- #if (QT_VERSION < QT_VERSION_CHECK(5, 13, 0))
-         startResize(inputDevice, WL_SHELL_SURFACE_RESIZE_RIGHT, b);
- #else
-
diff --git a/pkgs/os-specific/linux/fwts/default.nix b/pkgs/os-specific/linux/fwts/default.nix
deleted file mode 100644
index c1a893b72b24..000000000000
--- a/pkgs/os-specific/linux/fwts/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  glib,
-  json_c,
-  flex,
-  bison,
-  dtc,
-  pciutils,
-  dmidecode,
-  acpica-tools,
-  libbsd,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "fwts";
-  version = "26.07.00";
-
-  src = fetchFromGitHub {
-    owner = "fwts";
-    repo = "fwts";
-    rev = "V${finalAttrs.version}";
-    hash = "sha256-82rk3yOvQCBfq833xiD82QParDJi8voszMGp47UR0qk=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [
-    glib
-    json_c
-    flex
-    bison
-    dtc
-    pciutils
-    dmidecode
-    acpica-tools
-    libbsd
-    zlib
-  ];
-
-  postPatch = ''
-    substituteInPlace src/lib/include/fwts_binpaths.h \
-      --replace-fail "/usr/bin/lspci"      "${pciutils}/bin/lspci" \
-      --replace-fail "/usr/sbin/dmidecode" "${dmidecode}/bin/dmidecode" \
-      --replace-fail "/usr/bin/iasl"       "${acpica-tools}/bin/iasl"
-
-    substituteInPlace src/lib/src/fwts_devicetree.c \
-                      src/devicetree/dt_base/dt_base.c \
-      --replace-fail "dtc -I" "${dtc}/bin/dtc -I"
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://wiki.ubuntu.com/FirmwareTestSuite";
-    description = "Firmware Test Suite";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ tadfisher ];
-  };
-})
diff --git a/pkgs/tools/misc/ultrastar-creator/default.nix b/pkgs/tools/misc/ultrastar-creator/default.nix
deleted file mode 100644
index cee19b476b27..000000000000
--- a/pkgs/tools/misc/ultrastar-creator/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qt6,
-  pkg-config,
-  taglib,
-  alsa-lib,
-  pulseaudio,
-  cld2,
-  libbass,
-  libbass_fx,
-  makeDesktopItem,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ultrastar-creator";
-  version = "1.3.1";
-
-  src = fetchFromGitHub {
-    owner = "UltraStar-Deluxe";
-    repo = "UltraStar-Creator";
-    tag = finalAttrs.version;
-    hash = "sha256-QWlgMpyNadRh6Tkg1mAtb11mKbk4thE6sCQKiDyR/SA=";
-  };
-
-  postPatch = ''
-    rm -rf lib include/bass include/bass_fx include/cld2
-
-    echo 'const char *revision = "${finalAttrs.version}"; const char *date_time = "unknown";' \
-      > src/version.h
-
-    substituteInPlace src/UltraStar-Creator.pro \
-      --replace-fail 'DESTDIR = ../bin/release' "DESTDIR = $out/bin" \
-      --replace-fail 'DESTDIR = ../bin/debug'   "DESTDIR = $out/bin" \
-      --replace-fail '../include/bass_fx'        '${lib.getLib libbass_fx}/include' \
-      --replace-fail '../include/bass'           '${lib.getLib libbass}/include' \
-      --replace-fail '../include/cld2/public'    '${cld2}/include/cld2/public' \
-      --replace-fail '../include/taglib'         '${lib.getDev taglib}/include'
-
-    sed -i \
-      -e 's|-L"../lib/unix"||' \
-      -e 's|-L"/usr/lib/x86_64-linux-gnu"||' \
-      -e '/QMAKE_POST_LINK/d' \
-      src/UltraStar-Creator.pro
-
-    sed -i \
-      -e '/QMAKE_EXTRA_TARGETS.*revtarget/d' \
-      -e '/PRE_TARGETDEPS.*version\.h/d' \
-      -e '/^revtarget\.target/d' \
-      -e '/^\trevtarget\./d' \
-      -e '/^revtarget\.depends/,/[^\\]$/d' \
-      src/UltraStar-Creator.pro
-  '';
-
-  preConfigure = ''
-    cd src
-  '';
-
-  qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        alsa-lib
-        pulseaudio
-      ]
-    }"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    qt6.qmake
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    cld2
-    libbass
-    libbass_fx
-    qt6.qtbase
-    taglib
-    alsa-lib
-    pulseaudio
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 ../setup/unix/UltraStar-Creator.png $out/share/icons/hicolor/128x128/apps/ultrastar-creator.png
-    ln -s "$desktopItem/share/applications" "$out/share/"
-
-    runHook postInstall
-  '';
-
-  desktopItem = makeDesktopItem {
-    name = finalAttrs.pname;
-    desktopName = "UltraStar-Creator";
-    exec = "UltraStar-Creator";
-    icon = "ultrastar-creator";
-  };
-
-  meta = {
-    mainProgram = "UltraStar-Creator";
-    description = "Ultrastar karaoke song creation tool";
-    homepage = "https://github.com/UltraStar-Deluxe/UltraStar-Creator";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ mooses ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/tools/misc/ultrastar-manager/default.nix b/pkgs/tools/misc/ultrastar-manager/default.nix
deleted file mode 100644
index 43406536ec63..000000000000
--- a/pkgs/tools/misc/ultrastar-manager/default.nix
+++ /dev/null
@@ -1,153 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  qt5,
-  symlinkJoin,
-  diffPlugins,
-  taglib,
-  libmediainfo,
-  libzen,
-  libbass,
-}:
-
-let
-  version = "2019-04-23";
-  rev = "ef4524e2239ddbb60f26e05bfba1f4f28cb7b54f";
-  sha256 = "0dl2qp686vbs160b3i9qypb7sv37phy2wn21kgzljbk3wnci3yv4";
-  buildInputs = [
-    qt5.qtbase
-    qt5.qtmultimedia
-    taglib
-    libmediainfo
-    libzen
-    libbass
-  ];
-
-  plugins = [
-    "albumartex"
-    "amazon"
-    "audiotag"
-    "cleanup"
-    "freecovers"
-    "lyric"
-    "preparatory"
-    "rename"
-  ];
-
-  patchedSrc =
-    let
-      src = fetchFromGitHub {
-        owner = "UltraStar-Deluxe";
-        repo = "UltraStar-Manager";
-        inherit rev sha256;
-      };
-    in
-    stdenv.mkDerivation {
-      name = "${src.name}-patched";
-      inherit src;
-
-      nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-
-      dontInstall = true;
-
-      patchPhase = ''
-        # we don’t want prebuild binaries checked into version control!
-        rm -rf lib include
-
-        # fix up main project file
-        sed -e 's|-L.*unix.*lbass.*$|-lbass|' \
-            -e "/QMAKE_POST_LINK/d" \
-            -e "s|../include/bass|${lib.getLib libbass}/include|g" \
-            -e "s|../include/taglib|${lib.getLib taglib}/include|g" \
-            -e "s|../include/mediainfo|${lib.getLib libmediainfo}/include|g" \
-            -i src/UltraStar-Manager.pro
-
-        # if more plugins start depending on ../../../include,
-        # it should be abstracted out for all .pro files
-        sed -e "s|../../../include/taglib|${lib.getLib taglib}/include/taglib|g" \
-            -i src/plugins/audiotag/audiotag.pro
-
-        mkdir $out
-        mv * $out
-      '';
-    };
-
-  patchApplicationPath = file: path: ''
-    sed -e "s|QCore.*applicationDirPath()|QString(\"${path}\")|" -i "${file}"
-  '';
-
-  buildPlugin =
-    name:
-    stdenv.mkDerivation {
-      name = "ultrastar-manager-${name}-plugin-${version}";
-      src = patchedSrc;
-
-      nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-
-      buildInputs = [ qt5.qmake ] ++ buildInputs;
-
-      postPatch = ''
-        sed -e "s|DESTDIR = .*$|DESTDIR = $out|" \
-            -i src/plugins/${name}/${name}.pro
-
-        # plugins use the application’s binary folder (wtf)
-        for f in $(grep -lr "QCoreApplication::applicationDirPath" src/plugins); do
-          ${patchApplicationPath "$f" "\$out"}
-        done
-
-      '';
-      preConfigure = ''
-        cd src/plugins/${name}
-      '';
-    };
-
-  builtPlugins = symlinkJoin {
-    name = "ultrastar-manager-plugins-${version}";
-    paths = map buildPlugin plugins;
-  };
-
-in
-stdenv.mkDerivation {
-  pname = "ultrastar-manager";
-  inherit version;
-  src = patchedSrc;
-
-  postPatch = ''
-    sed -e "s|DESTDIR =.*$|DESTDIR = $out/bin|" \
-        -i src/UltraStar-Manager.pro
-    # patch plugin manager to point to the collected plugin folder
-    ${patchApplicationPath "src/plugins/QUPluginManager.cpp" builtPlugins}
-  '';
-
-  buildPhase = ''
-    find -path './src/plugins/*' -prune -type d -print0 \
-      | xargs -0 -i'{}' basename '{}' \
-      | sed -e '/shared/d' \
-      > found_plugins
-    ${diffPlugins plugins "found_plugins"}
-
-    cd src && qmake && make
-  '';
-
-  # is not installPhase so that qt post hooks can run
-  preInstall = ''
-    make install
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    qt5.wrapQtAppsHook
-  ];
-
-  inherit buildInputs;
-
-  meta = {
-    description = "Ultrastar karaoke song manager";
-    mainProgram = "UltraStar-Manager";
-    homepage = "https://github.com/UltraStar-Deluxe/UltraStar-Manager";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df0f698f19aa..e3b74b16a068 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3109,8 +3109,6 @@ with pkgs;
   };
   fasm-bin = callPackage ../development/compilers/fasm/bin.nix { };
 
-  fbc = callPackage ../development/compilers/fbc { };
-
   filecheck = with python3Packages; toPythonApplication filecheck;
 
   flutterPackages-bin = recurseIntoAttrs (callPackage ../development/compilers/flutter { });
@@ -4024,8 +4022,6 @@ with pkgs;
     coursier = coursier.override { jre = jdk8; };
   };
 
-  smlnj = callPackage ../development/compilers/smlnj { };
-
   squeak = callPackage ../development/compilers/squeak {
     stdenv = clangStdenv;
   };
@@ -6432,8 +6428,6 @@ with pkgs;
     useQt6 = true;
   };
 
-  qgnomeplatform = callPackage ../development/libraries/qgnomeplatform { };
-
   qgnomeplatform-qt6 = qgnomeplatform.override {
     useQt6 = true;
   };
@@ -7575,9 +7569,6 @@ with pkgs;
 
   dmraid = callPackage ../os-specific/linux/dmraid { lvm2 = lvm2_dmeventd; };
 
-  # unstable until the first 1.x release
-  fwts = callPackage ../os-specific/linux/fwts { };
-
   libuuid = if stdenv.hostPlatform.isLinux then util-linuxMinimal else null;
 
   error-inject = recurseIntoAttrs (callPackages ../os-specific/linux/error-inject { });
@@ -9763,10 +9754,6 @@ with pkgs;
 
   teeworlds-server = teeworlds.override { buildClient = false; };
 
-  ultrastar-creator = callPackage ../tools/misc/ultrastar-creator { };
-
-  ultrastar-manager = callPackage ../tools/misc/ultrastar-manager { };
-
   ut2004Packages = recurseIntoAttrs (callPackage ../by-name/ut/ut2004/packages.nix { });
 
   # To ensure vdrift's code is built on hydra
