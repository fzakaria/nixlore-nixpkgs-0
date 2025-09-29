From: "outfoxxed" <outfoxxed@outfoxxed.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6: support cross compilation
Date: Mon, 29 Sep 2025 01:28:39 +0000
Message-ID: <447041.patch.eb6578e1e620@nixpkgs.nixlore.dev>
In-Reply-To: <447041@nixpkgs.nixlore.dev>
References: <447041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447041/commits/eb6578e1e620b38094b9be8a6cd42c01996d7c81
X-GitHub-Login: outfoxxed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implements support for cross compilation most of Qt 6, excluding pyside.
---
 pkgs/development/libraries/qt-6/default.nix   | 12 ++--
 .../libraries/qt-6/hooks/qtbase-setup-hook.sh | 66 ++++++++++++-------
 .../qtbase/cross-search-host-paths.patch      | 13 ++++
 .../libraries/qt-6/modules/qtbase/default.nix | 15 +++--
 .../qt-6/modules/qtdeclarative/default.nix    | 16 +++--
 .../qt-6/modules/qtmultimedia/default.nix     |  5 +-
 .../libraries/qt-6/modules/qtquick3d.nix      |  9 +++
 .../qt-6/modules/qtquickeffectmaker.nix       | 14 ----
 .../qtquickeffectmaker/cross-compile.patch    | 16 +++++
 .../modules/qtquickeffectmaker/default.nix    | 19 ++++++
 .../qt-6/modules/qtremoteobjects.nix          |  9 +++
 .../libraries/qt-6/modules/qtscxml.nix        |  8 +++
 .../libraries/qt-6/modules/qtshadertools.nix  |  9 +--
 .../qt-6/modules/qttools/default.nix          | 19 +++---
 .../libraries/qt-6/modules/qtwayland.nix      | 10 ++-
 pkgs/development/libraries/qt-6/qtModule.nix  |  6 ++
 16 files changed, 167 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/cross-search-host-paths.patch
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtquickeffectmaker/cross-compile.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtquickeffectmaker/default.nix

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index bfab871bc314..d5279f00ca8e 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -153,17 +153,19 @@ let
       qtspeech = callPackage ./modules/qtspeech.nix { };
       qtquick3d = callPackage ./modules/qtquick3d.nix { };
       qtquick3dphysics = callPackage ./modules/qtquick3dphysics.nix { };
-      qtquickeffectmaker = callPackage ./modules/qtquickeffectmaker.nix { };
+      qtquickeffectmaker = callPackage ./modules/qtquickeffectmaker { };
       qtquicktimeline = callPackage ./modules/qtquicktimeline.nix { };
       qtremoteobjects = callPackage ./modules/qtremoteobjects.nix { };
       qtsvg = callPackage ./modules/qtsvg.nix { };
       qtscxml = callPackage ./modules/qtscxml.nix { };
       qttools = callPackage ./modules/qttools { };
       qttranslations = callPackage ./modules/qttranslations.nix {
-        qttools = self.qttools.override {
-          qtbase = self.qtbase.override { qttranslations = null; };
-          qtdeclarative = null;
-        };
+        qttools = self.qttools.override (
+          lib.optionalAttrs (self.qtbase.stdenv.buildPlatform.canExecute self.qtbase.stdenv.hostPlatform) {
+            qtbase = self.qtbase.override { qttranslations = null; };
+            qtdeclarative = null;
+          }
+        );
       };
       qtvirtualkeyboard = callPackage ./modules/qtvirtualkeyboard.nix { };
       qtwayland = callPackage ./modules/qtwayland.nix { };
diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index 44e48db7dad8..c4fd704871e6 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -1,14 +1,22 @@
+if [[ -n "${__nix_qt_skip_setup-}" ]]; then return; fi
+
+if [[ -n "@qtCrossBuild@" ]]; then
+    export __nix_qt_crossbuild=1
+    declare -n __nix_qtbase_check=__nix_qtbase_cross
+else
+    declare -n __nix_qtbase_check=__nix_qtbase
+fi
+
 if [[ -n "${__nix_qtbase-}" ]]; then
     # Throw an error if a different version of Qt was already set up.
-    if [[ "$__nix_qtbase" != "@out@" ]]; then
+
+    if [[ -n "${__nix_qtbase_check-}" && "${__nix_qtbase_check}" != "@out@" ]]; then
         echo >&2 "Error: detected mismatched Qt dependencies:"
         echo >&2 "    @out@"
-        echo >&2 "    $__nix_qtbase"
+        echo >&2 "    $__nix_qtbase_check"
         exit 1
     fi
 else # Only set up Qt once.
-    __nix_qtbase="@out@"
-
     qtPluginPrefix=@qtPluginPrefix@
     qtQmlPrefix=@qtQmlPrefix@
 
@@ -35,22 +43,6 @@ else # Only set up Qt once.
     }
     envBuildHostHooks+=(qmakePathHook)
 
-    declare -g qttoolsPathSeen=
-    qtToolsHook() {
-        if [ -f "$1/libexec/qhelpgenerator" ]; then
-            if [[ -n "${qtToolsPathSeen:-}" && "${qttoolsPathSeen:-}" != "$1" ]]; then
-                echo >&2 "Error: detected mismatched Qt dependencies:"
-                echo >&2 "    $1"
-                echo >&2 "    $qttoolsPathSeen"
-                exit 1
-            fi
-
-            qttoolsPathSeen=$1
-            appendToVar cmakeFlags "-DQT_OPTIONAL_TOOLS_PATH=$1"
-        fi
-    }
-    addEnvHooks "$hostOffset" qtToolsHook
-
     postPatchMkspecs() {
         # Prevent this hook from running multiple times
         dontPatchMkspecs=1
@@ -87,10 +79,34 @@ else # Only set up Qt once.
         fi
     }
     appendToVar prePhases qtPreHook
+fi
 
-    addQtModulePrefix() {
-        addToSearchPath QT_ADDITIONAL_PACKAGES_PREFIX_PATH $1
-    }
-    addEnvHooks "$hostOffset" addQtModulePrefix
+__nix_qtbase_check="@out@"
 
-fi
+declare -g qttoolsPathSeen=
+qtToolsHook() {
+    # If cross building, only QtTools versions executable on the build host should be considered.
+    if [[ -n "${__nix_qt_crossbuild-}" && "${depHostOffset}" -ge 0 ]]; then return; fi
+
+    if [ -f "$1/libexec/qhelpgenerator" ]; then
+        if [[ -n "${qtToolsPathSeen:-}" && "${qttoolsPathSeen:-}" != "$1" ]]; then
+            echo >&2 "Error: detected mismatched Qt dependencies:"
+            echo >&2 "    $1"
+            echo >&2 "    $qttoolsPathSeen"
+            exit 1
+        fi
+
+        qttoolsPathSeen=$1
+        appendToVar cmakeFlags "-DQT_OPTIONAL_TOOLS_PATH=$1"
+    fi
+}
+addEnvHooks "$hostOffset" qtToolsHook
+
+addQtModulePrefix() {
+    if [[ -z "${__nix_qt_crossbuild-}" || "$depHostOffset" -ge 0 ]]; then
+        addToSearchPath QT_ADDITIONAL_PACKAGES_PREFIX_PATH "$1"
+    else
+        addToSearchPath QT_ADDITIONAL_HOST_PACKAGES_PREFIX_PATH "$1"
+    fi
+}
+addEnvHooks "$hostOffset" addQtModulePrefix
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/cross-search-host-paths.patch b/pkgs/development/libraries/qt-6/modules/qtbase/cross-search-host-paths.patch
new file mode 100644
index 000000000000..9325842a9dd9
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/cross-search-host-paths.patch
@@ -0,0 +1,13 @@
+diff --git a/cmake/QtToolHelpers.cmake b/cmake/QtToolHelpers.cmake
+index a7e1842c..ee9406ff 100644
+--- a/cmake/QtToolHelpers.cmake
++++ b/cmake/QtToolHelpers.cmake
+@@ -723,6 +723,8 @@ function(qt_internal_find_tool out_var target_name tools_target)
+         endif()
+         set(CMAKE_PREFIX_PATH "${qt_host_path_cmake_dir_absolute}")
+ 
++				list(PREPEND CMAKE_PREFIX_PATH "${_qt_additional_host_packages_prefix_paths}")
++
+         # Look for tools in additional host Qt installations. This is done for conan support where
+         # we have separate installation prefixes per package. For simplicity, we assume here that
+         # all host Qt installations use the same value of INSTALL_LIBDIR.
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index df8286ee8f46..a16200ea311e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -69,7 +69,7 @@
   darwinVersionInputs,
   xcbuild,
   # mingw
-  pkgsBuildBuild,
+  pkgsBuildHost,
   # optional dependencies
   cups,
   libmysqlclient,
@@ -80,6 +80,7 @@
   libinput,
   # options
   qttranslations ? null,
+  qtbase,
 }:
 
 let
@@ -179,6 +180,8 @@ stdenv.mkDerivation rec {
     cmake
     ninja
   ]
+  # When cross building, qtbase depends on tools from the host version of itself
+  ++ lib.optional isCrossBuild qtbase
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ moveBuildTree ];
 
   propagatedNativeBuildInputs = [
@@ -217,7 +220,9 @@ stdenv.mkDerivation rec {
     ./qmlimportscanner-import-path.patch
     # don't pass qtbase's QML directory to qmlimportscanner if it's empty
     ./skip-missing-qml-directory.patch
-  ];
+  ]
+  # use the QT_ADDITIONAL_HOST_PACKAGES_PREFIX_PATH environment variable to find host packages
+  ++ lib.optional isCrossBuild ./cross-search-host-paths.patch;
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # TODO: Verify that this catches all the occurrences?
@@ -274,10 +279,7 @@ stdenv.mkDerivation rec {
     # to query the version.
     "-DQT_INTERNAL_XCODE_VERSION=0.1"
   ]
-  ++ lib.optionals isCrossBuild [
-    "-DQT_HOST_PATH=${pkgsBuildBuild.qt6.qtbase}"
-    "-DQt6HostInfo_DIR=${pkgsBuildBuild.qt6.qtbase}/lib/cmake/Qt6HostInfo"
-  ]
+  ++ lib.optional isCrossBuild "-DQT_HOST_PATH=${pkgsBuildHost.qt6.qtbase}"
   ++ lib.optional (
     qttranslations != null && !isCrossBuild
   ) "-DINSTALL_TRANSLATIONSDIR=${qttranslations}/translations";
@@ -306,6 +308,7 @@ stdenv.mkDerivation rec {
   dontWrapQtApps = true;
 
   setupHook = ../../hooks/qtbase-setup-hook.sh;
+  qtCrossBuild = isCrossBuild;
 
   meta = with lib; {
     homepage = "https://www.qt.io/";
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index 4cdc80a4090a..1db1fd267f36 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -3,12 +3,13 @@
   qtbase,
   qtlanguageserver,
   qtshadertools,
+  qtdeclarative,
   qtsvg,
   openssl,
   darwin,
   stdenv,
   lib,
-  pkgsBuildBuild,
+  pkgsBuildHost,
   replaceVars,
 }:
 
@@ -28,6 +29,12 @@ qtModule {
     darwin.sigtool
   ];
 
+  # When cross building, qtdeclarative depends on tools from the host version of itself
+  propagatedNativeBuildInputs = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    qtdeclarative
+    qtshadertools
+  ];
+
   patches = [
     # invalidates qml caches created from nix applications at different
     # store paths and disallows saving caches of bare qml files in the store.
@@ -51,13 +58,8 @@ qtModule {
     '';
 
   cmakeFlags = [
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
     # for some reason doesn't get found automatically on Darwin
-    "-DPython_EXECUTABLE=${lib.getExe pkgsBuildBuild.python3}"
-  ]
-  # Conditional is required to prevent infinite recursion during a cross build
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+    "-DPython_EXECUTABLE=${lib.getExe pkgsBuildHost.python3}"
   ];
 
   meta.maintainers = with lib.maintainers; [
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index 16c9f4d501a6..1ee3d83d673e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -24,7 +24,6 @@
   elfutils,
   libunwind,
   orc,
-  pkgsBuildBuild,
 }:
 
 qtModule {
@@ -50,7 +49,6 @@ qtModule {
     qtbase
     qtdeclarative
     qtsvg
-    qtshadertools
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [ qtquick3d ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -62,6 +60,8 @@ qtModule {
     gst-vaapi
   ];
 
+  propagatedNativeBuildInputs = [ qtshadertools ];
+
   patches = lib.optionals stdenv.hostPlatform.isMinGW [
     ./windows-no-uppercase-libs.patch
     ./windows-resolve-function-name.patch
@@ -69,7 +69,6 @@ qtModule {
 
   cmakeFlags = [
     "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0"
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
   ];
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-include AudioToolbox/AudioToolbox.h";
diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
index 40b95dfb9588..f2ba47f14d07 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
@@ -1,7 +1,10 @@
 {
+  lib,
+  stdenv,
   qtModule,
   qtbase,
   qtdeclarative,
+  qtquick3d,
   openssl,
 }:
 
@@ -11,5 +14,11 @@ qtModule {
     qtbase
     qtdeclarative
   ];
+
+  # When cross building, qtquick3d depends on tools from the host version of itself
+  propagatedNativeBuildInputs = lib.optional (
+    !stdenv.buildPlatform.canExecute stdenv.hostPlatform
+  ) qtquick3d;
+
   buildInputs = [ openssl ];
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
deleted file mode 100644
index f71c891e5f8f..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{
-  qtModule,
-  qtbase,
-  qtquick3d,
-}:
-
-qtModule {
-  pname = "qtquickeffectmaker";
-  propagatedBuildInputs = [
-    qtbase
-    qtquick3d
-  ];
-  meta.mainProgram = "qqem";
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker/cross-compile.patch b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker/cross-compile.patch
new file mode 100644
index 000000000000..06cf10fab8f9
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker/cross-compile.patch
@@ -0,0 +1,16 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b39a73c..31c4a3b 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -49,11 +49,6 @@ if(WASM)
+     return()
+ endif()
+ 
+-if(CMAKE_CROSSCOMPILING)
+-    message(NOTICE "Skipping the build as the condition \"NOT CMAKE_CROSSCOMPILING\" is not met.")
+-    return()
+-endif()
+-
+ # Copy nodes content
+ set(nodes_folders
+     "nodes/basic"
diff --git a/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker/default.nix b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker/default.nix
new file mode 100644
index 000000000000..bb1b742d5785
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtquickeffectmaker/default.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  stdenv,
+  qtModule,
+  qtbase,
+  qtquick3d,
+}:
+
+qtModule {
+  pname = "qtquickeffectmaker";
+  propagatedBuildInputs = [
+    qtbase
+    qtquick3d
+  ];
+
+  patches = lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ./cross-compile.patch;
+
+  meta.mainProgram = "qqem";
+}
diff --git a/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix b/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
index 42ad13e3a8fe..8bc0e129dde5 100644
--- a/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
@@ -1,13 +1,22 @@
 {
+  lib,
+  stdenv,
   qtModule,
   qtbase,
   qtdeclarative,
+  qtremoteobjects,
 }:
 
 qtModule {
   pname = "qtremoteobjects";
+
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
   ];
+
+  # When cross building, qtremoteobjects depends on tools from the host version of itself
+  propagatedNativeBuildInputs = lib.optional (
+    !stdenv.buildPlatform.canExecute stdenv.hostPlatform
+  ) qtremoteobjects;
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtscxml.nix b/pkgs/development/libraries/qt-6/modules/qtscxml.nix
index a0a821a302e0..5ee8eb18921a 100644
--- a/pkgs/development/libraries/qt-6/modules/qtscxml.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtscxml.nix
@@ -1,7 +1,10 @@
 {
+  lib,
+  stdenv,
   qtModule,
   qtbase,
   qtdeclarative,
+  qtscxml,
 }:
 
 qtModule {
@@ -10,4 +13,9 @@ qtModule {
     qtbase
     qtdeclarative
   ];
+
+  # When cross building, qtscxml depends on tools from the host version of itself
+  propagatedNativeBuildInputs = lib.optional (
+    !stdenv.buildPlatform.canExecute stdenv.hostPlatform
+  ) qtscxml;
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
index 0d8c8111f328..66ff1d9e0c55 100644
--- a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
@@ -1,16 +1,17 @@
 {
   qtModule,
   qtbase,
+  qtshadertools,
   stdenv,
   lib,
-  pkgsBuildBuild,
 }:
 
 qtModule {
   pname = "qtshadertools";
   propagatedBuildInputs = [ qtbase ];
-  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
-  ];
+  # When cross building, qtshadertools depends on tools from the host version of itself
+  propagatedNativeBuildInputs = lib.optional (
+    !stdenv.buildPlatform.canExecute stdenv.hostPlatform
+  ) qtshadertools;
   meta.mainProgram = "qsb";
 }
diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
index 4fb69db29359..08a002323c4b 100644
--- a/pkgs/development/libraries/qt-6/modules/qttools/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
@@ -1,5 +1,5 @@
 {
-  pkgsBuildBuild,
+  pkgsBuildHost,
   qtModule,
   stdenv,
   lib,
@@ -42,14 +42,15 @@ qtModule {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ cups ];
 
-  cmakeFlags =
-    lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-      "-DQt6LinguistTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6LinguistTools"
-      "-DQt6ToolsTools_DIR=${pkgsBuildBuild.qt6.qttools}/lib/cmake/Qt6ToolsTools"
-    ]
-    ++ lib.optionals withClang [
-      "-DFEATURE_clang=ON"
-    ];
+  # When cross building, qttools depends on tools from the host version of itself.
+  # The override requires we access it through pkgsBuildHost.
+  propagatedNativeBuildInputs = lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
+    pkgsBuildHost.qt6.qttools.override { inherit withClang; }
+  );
+
+  cmakeFlags = lib.optionals withClang [
+    "-DFEATURE_clang=ON"
+  ];
 
   postInstall = ''
     mkdir -p "$dev"
diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index ae34492453c5..bfdc0740e675 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -1,10 +1,10 @@
 {
-  pkgsBuildBuild,
   stdenv,
   lib,
   qtModule,
   qtbase,
   qtdeclarative,
+  qtwayland,
   wayland,
   wayland-scanner,
   pkg-config,
@@ -26,14 +26,12 @@ qtModule {
   propagatedNativeBuildInputs = [
     wayland
     wayland-scanner
-  ];
+  ]
+  # When cross building, qtwayland depends on tools from the host version of itself
+  ++ lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) qtwayland;
   buildInputs = [ libdrm ];
   nativeBuildInputs = [ pkg-config ];
 
-  cmakeFlags = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-DQt6WaylandScannerTools_DIR=${pkgsBuildBuild.qt6.qtwayland}/lib/cmake/Qt6WaylandScannerTools"
-  ];
-
   meta = {
     platforms = lib.platforms.unix;
     badPlatforms = lib.platforms.darwin;
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index ac37bfd4f96e..2f3d5fb48557 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -41,6 +41,12 @@ stdenv.mkDerivation (
       # don't leak OS version into the final output
       # https://bugreports.qt.io/browse/QTBUG-136060
       [ "-DCMAKE_SYSTEM_VERSION=" ]
+      # Qt disables tools such as qmlls when cross compiling by default,
+      # presumably with the assumption of having an embedded target.
+      ++ lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+        "-DQT_FORCE_BUILD_TOOLS=ON"
+        "-DQT_BUILD_TOOLS_BY_DEFAULT=ON"
+      ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         "-DQT_NO_XCODE_MIN_VERSION_CHECK=ON"
         # This is only used for the min version check, which we disabled above.
