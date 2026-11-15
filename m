From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] orca-slicer: 2.4.2 -> 2.5.3
Date: Sun, 15 Nov 2026 09:22:48 +0000
Message-ID: <588520.patch.a7f43f4eae58@nixpkgs.nixlore.dev>
In-Reply-To: <588520@nixpkgs.nixlore.dev>
References: <588520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588520/commits/a7f43f4eae58c461b1c8b5929d7c155904952a6e
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- [2.5.3](https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v2.5.3)
- [2.5.2](https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v2.5.2)
- [2.5.1](https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v2.5.1)
- [2.5.0](https://github.com/OrcaSlicer/OrcaSlicer/releases/tag/v2.5.0)

- Build against opencascade-occt_8 and wxinspector (rebuilt against
  orca's own wxWidgets); build the new SolveSpace (slvs) dependency as
  passthru.slvs from the commit upstream pins.
- Add new dependencies: assimp, libdatachannel, openssl, libjpeg, zlib;
  cgal_5 -> cgal (6.2 required); drop glew (no longer used).
- Use nixpkgs python312 as the embedded Python plugin runtime instead of
  the bundled 3.12.13, and nixpkgs uv instead of downloading it at
  configure time.
- Don't copy/install upstream's bundled FFmpeg shared libraries.
- Disable upstream's -Werror via SLIC3R_WARNINGS=OFF instead of
  patching CMakeLists.txt.
- Rebase https://github.com/OrcaSlicer/OrcaSlicer/pull/7650 (update
  check option) onto 2.5.0; the PR head no longer applies (one conflict
  in GUI_App::post_init).
- Replace the wxWidgets 3.3.4 OnComboCloseUp substitution with the
  upstream commit from https://github.com/OrcaSlicer/OrcaSlicer/pull/16370.
- Drop the webkit2gtk link patch (upstream now links it) and the
  PR 15873/16109 patches (included in 2.5.0); refresh the opencv patch.
- Workaround wxWidgets: reused modal dialogs stop appearing after their first use.
  Reported upstream in 3.3.5, but also observed with wxWidgets 3.3.4
  Refer to: https://github.com/wxWidgets/wxWidgets/issues/27215

Co-Authored-By: Alexander Korobkov <32861293+bear-dev@users.noreply.github.com>
Co-Authored-By: haylin <gh@haylinmoore.com>
---
 pkgs/by-name/or/orca-slicer/package.nix       | 148 ++++++++++++------
 ...-CMakeLists-Link-against-webkit2gtk-.patch |  16 --
 .../patches/configurable-update-check.patch   | 119 ++++++++++++++
 .../patches/dont-link-opencv-world-orca.patch |   6 +-
 .../patches/wxwidgets-dialog-returncode.patch |  10 ++
 5 files changed, 236 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
 create mode 100644 pkgs/by-name/or/orca-slicer/patches/configurable-update-check.patch
 create mode 100644 pkgs/by-name/or/orca-slicer/patches/wxwidgets-dialog-returncode.patch

diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index 44a3ceb94b70..e62f930b0f05 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -7,16 +7,16 @@
   cmake,
   pkg-config,
   wrapGAppsHook3,
+  assimp,
   boost186,
   cereal,
-  cgal_5,
+  cgal,
   curl,
   dbus,
   draco,
   eigen_5,
   expat,
   ffmpeg,
-  glew,
   glfw,
   glib,
   glib-networking,
@@ -25,19 +25,26 @@
   gtest,
   gtk3,
   hicolor-icon-theme,
+  libdatachannel,
+  libjpeg,
   libsecret,
   libpng,
   mpfr,
   nlopt,
-  opencascade-occt_7_6,
+  opencascade-occt_8,
+  openssl,
   openvdb,
   opencv,
+  python312,
   systemdLibs,
   onetbb,
+  uv,
   webkitgtk_4_1,
   wxwidgets_3_3,
+  wxinspector,
   libx11,
   libnoise,
+  zlib,
   withSystemd ? clangStdenv.hostPlatform.isLinux,
   withNvidiaGLWorkaround ? false,
 }:
@@ -49,6 +56,12 @@ let
       withEGL = true;
     }).overrideAttrs
       (old: {
+        # Workaround wxWidgets #27215: reused modal dialogs stop appearing after their
+        # first use. Reported upstream in 3.3.5, but also observed with wxWidgets 3.3.4
+        # https://github.com/wxWidgets/wxWidgets/issues/27215
+        patches = (old.patches or [ ]) ++ [
+          ./patches/wxwidgets-dialog-returncode.patch
+        ];
         buildInputs = old.buildInputs ++ [ libsecret ];
         configureFlags = old.configureFlags ++ [
           # Disable noisy debug dialogs
@@ -56,19 +69,23 @@ let
           "--enable-secretstore"
         ];
       });
+
+  # The plugin system embeds CPython 3.12 (the version is hardcoded in
+  # src/slic3r/plugin/PythonInterpreter.cpp).
+  python = python312;
 in
 # Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
 # on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
 # with --cores 32 on clang).
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "orca-slicer";
-  version = "2.4.2";
+  version = "2.5.3";
 
   src = fetchFromGitHub {
     owner = "OrcaSlicer";
     repo = "OrcaSlicer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gUwLC0XkeohEdL0EScdOrA8MWXGuR8kUfezoQsk9i/A=";
+    hash = "sha256-zI/j86qAYeDpw/6RW1DQCXKstuJcDFWjvg29J1bHTUA=";
   };
 
   __structuredAttrs = true;
@@ -82,6 +99,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    assimp
     binutils
     (boost186.override {
       enableShared = true;
@@ -94,14 +112,13 @@ clangStdenv.mkDerivation (finalAttrs: {
     })
     boost186.dev
     cereal
-    cgal_5
+    cgal
     curl
     dbus
     draco
     eigen_5
     expat
     ffmpeg
-    glew
     glfw
     glib
     glib-networking
@@ -112,49 +129,47 @@ clangStdenv.mkDerivation (finalAttrs: {
     (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
     gtk3
     hicolor-icon-theme
+    libdatachannel
+    libjpeg
     libsecret
     libpng
     mpfr
     nlopt
-    opencascade-occt_7_6
+    opencascade-occt_8
+    openssl
     openvdb
     onetbb
+    python
+    finalAttrs.passthru.slvs
     webkitgtk_4_1
     wxGTK'
+    # Must be built against the same wxWidgets as orca-slicer itself
+    (wxinspector.override { wxwidgets_3_3 = wxGTK'; })
     libx11
     opencv.cxxdev
     libnoise
+    zlib
   ]
   ++ lib.optionals withSystemd [ systemdLibs ]
   ++ finalAttrs.checkInputs;
 
   patches = [
-    # Fix for webkitgtk linking
-    ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
     # Link opencv_core and opencv_imgproc instead of opencv_world
     ./patches/dont-link-opencv-world-orca.patch
-    # The changeset from https://github.com/OrcaSlicer/OrcaSlicer/pull/7650, can be removed when that PR gets merged
-    # Allows disabling the update nag screen
-    (fetchpatch {
-      name = "pr-7650-configurable-update-check.patch";
-      url = "https://github.com/OrcaSlicer/OrcaSlicer/commit/300df7c99b0a2173f645c8bf40e8758eb5f2c486.patch";
-      hash = "sha256-hgQeagPhS3aNQoFSq0S+Ch60ygm81uHMIvGopw/AZT8=";
-    })
-
-    # some patches are required for linux kernel 7.2.9 / Mesa 26.2.4 or else some GL stuff crashes
-    (fetchpatch {
-      name = "pr-15873-fix-slice-crash.patch";
-      url = "https://github.com/OrcaSlicer/OrcaSlicer/commit/42009cf385381216d86b724c2c8532a497463b61.patch";
-      hash = "sha256-9GpG8S6PgaAylW/sI3mriRdZ+2sck381pVewN6xVNmE=";
-    })
-    (fetchpatch {
-      name = "pr-16109-fix-toolpath-freeze.patch";
-      url = "https://github.com/OrcaSlicer/OrcaSlicer/commit/36fb9905e5f99fc2bb1a1beef51c1acb9866c7dc.patch";
-      hash = "sha256-zijJ47O1H8x37uz0oxSqvPwvpIKFjAPb3kjEtW0wp/Y=";
-    })
+    # https://github.com/OrcaSlicer/OrcaSlicer/pull/7650 (rebased), can be removed when that
+    # PR gets merged. Allows disabling the update nag screen.
+    ./patches/configurable-update-check.patch
 
     # Pick https://github.com/prusa3d/PrusaSlicer/pull/14207 to remove unused and insecure ilmbase dependency
     ./patches/no-ilmbase.patch
+
+    # Fix build with wxWidgets 3.3.4
+    # https://github.com/OrcaSlicer/OrcaSlicer/pull/16370
+    (fetchpatch {
+      name = "wxwidgets-3.3.4-DismissEditor.patch";
+      url = "https://github.com/OrcaSlicer/OrcaSlicer/commit/2c9734381174a34b15850576ad6bc627dc1e7ce7.patch";
+      hash = "sha256-Hbc5RxVV3oCqr4e8WGmVgnM7SnDZR/6ajj3SU/srjog=";
+    })
   ];
 
   doCheck = true;
@@ -192,16 +207,22 @@ clangStdenv.mkDerivation (finalAttrs: {
     ];
   };
 
-  prePatch = ''
-    sed -i 's|nlopt_cxx|nlopt|g' cmake/modules/FindNLopt.cmake
-    sed -i 's|"libnoise/noise.h"|"noise/noise.h"|' src/libslic3r/PerimeterGenerator.cpp
-    sed -i 's|"libnoise/noise.h"|"noise/noise.h"|' src/libslic3r/Feature/FuzzySkin/FuzzySkin.cpp
-  ''
-  # Fix build with wxWidgets 3.3.4
-  # https://github.com/OrcaSlicer/OrcaSlicer/pull/16370
-  + ''
-    substituteInPlace src/slic3r/GUI/GUI_ObjectTable.cpp \
-      --replace-fail "wxGridCellChoiceEditor::OnComboCloseUp(evt)" "wxGridCellChoiceEditor::DismissEditor()"
+  postPatch = ''
+    # nixpkgs' libnoise installs its headers under include/noise
+    substituteInPlace src/libslic3r/Feature/FuzzySkin/FuzzySkin.cpp \
+      --replace-fail '<libnoise/module/modulebase.h>' '<noise/module/modulebase.h>' \
+      --replace-fail '"libnoise/noise.h"' '"noise/noise.h"'
+
+    # Upstream expects the Python 3.12.13 runtime and FFmpeg libraries from its own deps
+    # prefix, and copies/installs them next to the binary; use nixpkgs' Python and FFmpeg
+    # instead. The Python root is also baked into the binary as the plugin runtime.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(_bundled_python_version "3.12.13")' 'set(_bundled_python_version "${python.version}")' \
+      --replace-fail 'set(_bundled_python_root "''${CMAKE_PREFIX_PATH}/libpython")' 'set(_bundled_python_root "${python}")' \
+      --replace-fail 'install(FILES ''${LIBRARY_FILES} DESTINATION "''${CMAKE_INSTALL_PREFIX}/bin")' ""
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail 'COMMAND ''${CMAKE_COMMAND} -E copy_directory "''${CMAKE_PREFIX_PATH}/libpython" "''${BIN_DIR}/python"' "" \
+      --replace-fail 'orcaslicer_copy_sos(OrcaSlicerSosCopy "Release" "" output_sos_Release)' ""
   '';
 
   cmakeFlags = [
@@ -214,8 +235,17 @@ clangStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-DGL_SILENCE_DEPRECATION")
     (lib.cmakeFeature "CMAKE_EXE_LINKER_FLAGS" "-Wl,--no-as-needed")
     (lib.cmakeBool "ORCA_VERSION_CHECK_DEFAULT" false)
+    # Upstream builds its own sources with -Werror, which breaks with any compiler newer than upstream CI's
+    (lib.cmakeBool "SLIC3R_WARNINGS" false)
+    # Only needed to generate Python type stubs for plugin developers
+    (lib.cmakeBool "ORCA_BUILD_PYTHON_STUBGEN_MODULE" false)
+    # Used by the plugin system to install plugin dependencies; otherwise downloaded at configure time
+    (lib.cmakeFeature "ORCA_BUNDLED_UV_EXECUTABLE" (lib.getExe uv))
     (lib.cmakeFeature "LIBNOISE_INCLUDE_DIR" "${libnoise}/include")
     (lib.cmakeFeature "LIBNOISE_LIBRARY_RELEASE" "${libnoise}/lib/libnoise-static.a")
+    (lib.cmakeFeature "wxWidgets_CONFIG_EXECUTABLE" (lib.getExe' wxGTK' "wx-config"))
+    (lib.cmakeOptionType "PATH" "EXPAT_INCLUDE_DIR" "${lib.getDev expat}/include")
+    (lib.cmakeOptionType "FILEPATH" "EXPAT_LIBRARY" "${lib.getLib expat}/lib/libexpat.so")
     "-Wno-dev"
   ];
 
@@ -224,11 +254,6 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   preFixup = ''
     gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "$out/lib:${
-        lib.makeLibraryPath [
-          glew
-        ]
-      }"
       --set WEBKIT_DISABLE_COMPOSITING_MODE 1
       ${lib.optionalString withNvidiaGLWorkaround ''
         --set __GLX_VENDOR_LIBRARY_NAME mesa
@@ -242,8 +267,43 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   postInstall = ''
     rm $out/LICENSE.txt
+
+    # Headers and CMake files installed by the vendored stb_dxt library
+    rm -r $out/include $out/lib
+
+    # The configured uv path is used at runtime; avoid shipping a second copy.
+    ln -sf ${lib.getExe uv} $out/share/OrcaSlicer/tools/uv/uv
   '';
 
+  passthru = {
+    # SolveSpace constraint solver used by the Design tab, built the way upstream's
+    # deps/SLVS does (upstream's own CMakeLists builds only a demo and installs nothing).
+    slvs = clangStdenv.mkDerivation {
+      pname = "orca-slicer-slvs";
+      version = "0-unstable-2018-10-16";
+
+      src = fetchFromGitHub {
+        owner = "JacobStoren";
+        repo = "SolveSpaceLib";
+        rev = "4d8704523e4bf212fadf5189f92484244f670fea";
+        hash = "sha256-xe6J+cnOUWLo5561CskQlR+3Co8FriCupc8l1lhhocA=";
+      };
+
+      postPatch = ''
+        cp ${finalAttrs.src}/deps/SLVS/CMakeLists.txt.in CMakeLists.txt
+      '';
+
+      nativeBuildInputs = [ cmake ];
+
+      meta = {
+        description = "SolveSpace geometric constraint solver library, as used by OrcaSlicer";
+        homepage = "https://github.com/JacobStoren/SolveSpaceLib";
+        license = lib.licenses.gpl3Plus;
+        platforms = lib.platforms.linux;
+      };
+    };
+  };
+
   meta = {
     description = "G-code generator for 3D printers (Bambu, Prusa, Voron, VzBot, RatRig, Creality, etc.)";
     homepage = "https://github.com/OrcaSlicer/OrcaSlicer";
diff --git a/pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch b/pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
deleted file mode 100644
index 797f2e13fe33..000000000000
--- a/pkgs/by-name/or/orca-slicer/patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index 33cf83734..03bc82235 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -179,6 +179,11 @@ if (WIN32)
-     target_link_libraries(OrcaSlicer_app_gui PRIVATE boost_headeronly)
- endif ()
- 
-+# We link against webkit2gtk symbols in src/slic3r/GUI/Widgets/WebView.cpp
-+if (CMAKE_SYSTEM_NAME STREQUAL "Linux")
-+    target_link_libraries(libslic3r_gui "-lwebkit2gtk-4.1")
-+endif ()
-+
- # Link the resources dir to where Slic3r GUI expects it
- set(output_dlls_Release "")
- set(output_dlls_Debug "")
diff --git a/pkgs/by-name/or/orca-slicer/patches/configurable-update-check.patch b/pkgs/by-name/or/orca-slicer/patches/configurable-update-check.patch
new file mode 100644
index 000000000000..aa314960d72e
--- /dev/null
+++ b/pkgs/by-name/or/orca-slicer/patches/configurable-update-check.patch
@@ -0,0 +1,119 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Shelvacu <git@shelvacu.com>
+Date: Sat, 30 Nov 2024 15:02:01 -0800
+Subject: [PATCH] Add runtime and compiletime option to disable version checks
+ in gui (#7291)
+
+This only partially addresses #7291. There is still no option in the gui for this.
+---
+ CMakeLists.txt                     |  7 +++++++
+ README.md                          |  4 ++++
+ src/libslic3r/AppConfig.cpp        |  6 ++++++
+ src/slic3r/GUI/GUI_App.cpp         | 12 +++++++-----
+ src/slic3r/Utils/PresetUpdater.cpp |  2 +-
+ 5 files changed, 25 insertions(+), 6 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6a3405b01..5234983d5 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -319,6 +319,13 @@ endif ()
+ option(SLIC3R_BUILD_SANDBOXES   "Build development sandboxes" OFF)
+ option(BUILD_TESTS       "Build unit tests" OFF)
+ option(ORCA_TOOLS       "Build Orca tools" OFF)
++option(ORCA_VERSION_CHECK_DEFAULT "Whether to check for new versions on startup by default" ON)
++
++if (ORCA_VERSION_CHECK_DEFAULT)
++  add_definitions(-DORCA_VERSION_CHECK_DEFAULT=true)
++else ()
++  add_definitions(-DORCA_VERSION_CHECK_DEFAULT=false)
++endif ()
+ 
+ if (FLATPAK)
+     set(SLIC3R_FHS ON CACHE BOOL "" FORCE)
+diff --git a/README.md b/README.md
+index c14ff19a7..7c8f69ff9 100644
+--- a/README.md
++++ b/README.md
+@@ -204,6 +204,10 @@ If you're running Klipper, it's recommended to add the following configuration t
+ resolution: 0.1
+ ```
+ 
++# Note if building for a package manager
++
++If you're building this as a package for a package manager (`apt`, `brew`, `pacman`, `nix`, `chocolatey`, etc.) where the user is not going to be manually updating the software, you should disable the version check with `-DORCA_VERSION_CHECK_DEFAULT=OFF` flag to cmake
++
+ # Supports
+ 
+ **OrcaSlicer** is an open-source project, and we're deeply grateful to all our sponsors and backers.  
+diff --git a/src/libslic3r/AppConfig.cpp b/src/libslic3r/AppConfig.cpp
+index e7041eb52..7c45850ef 100644
+--- a/src/libslic3r/AppConfig.cpp
++++ b/src/libslic3r/AppConfig.cpp
+@@ -687,6 +687,12 @@ void AppConfig::set_defaults()
+     if (get("print", "timelapse").empty()) {
+         set_str("print", "timelapse", "1");
+     }
++    if (get("do_version_check").empty()) {
++#ifndef ORCA_VERSION_CHECK_DEFAULT
++#define ORCA_VERSION_CHECK_DEFAULT true
++#endif
++      set_bool("do_version_check", ORCA_VERSION_CHECK_DEFAULT);
++    }
+ 
+     if (get("enable_step_mesh_setting").empty()) {
+         set_bool("enable_step_mesh_setting", true);
+diff --git a/src/slic3r/GUI/GUI_App.cpp b/src/slic3r/GUI/GUI_App.cpp
+index 819e06adf..125e09385 100644
+--- a/src/slic3r/GUI/GUI_App.cpp
++++ b/src/slic3r/GUI/GUI_App.cpp
+@@ -1140,7 +1140,9 @@ void GUI_App::post_init()
+                 this->preset_updater->sync(http_url, language, network_ver, sys_preset ? preset_bundle : nullptr);
+             }
+ 
+-            this->check_new_version_sf();
++            if (this->preset_updater->version_check_enabled()) {
++                this->check_new_version_sf();
++            }
+             if (!cw_showed)
+                 this->check_legacy_user_filament_presets(false);
+             const auto cloud_provider = get_printer_cloud_provider();
+@@ -2814,14 +2816,14 @@ void GUI_App::init_app_config()
+     BOOST_LOG_TRIVIAL(info) << boost::format("gui mode, Current OrcaSlicer Version %1% build %2%") % SoftFever_VERSION % build_commit_label;
+ 
+     //BBS: remove GCodeViewer as seperate APP logic
+-	if (!app_config)
++    if (!app_config)
+         app_config = new AppConfig();
+         //app_config = new AppConfig(is_editor() ? AppConfig::EAppMode::Editor : AppConfig::EAppMode::GCodeViewer);
+ 
+     m_config_corrupted = false;
+-	// load settings
+-	m_app_conf_exists = app_config->exists();
+-	if (m_app_conf_exists) {
++    // load settings
++    m_app_conf_exists = app_config->exists();
++    if (m_app_conf_exists) {
+         std::string error = app_config->load();
+         if (!error.empty()) {
+             // Orca: if the config file is corrupted, we will show a error dialog and create a default config file.
+diff --git a/src/slic3r/Utils/PresetUpdater.cpp b/src/slic3r/Utils/PresetUpdater.cpp
+index c1af3b4ba..63e50f45e 100644
+--- a/src/slic3r/Utils/PresetUpdater.cpp
++++ b/src/slic3r/Utils/PresetUpdater.cpp
+@@ -288,7 +288,6 @@ PresetUpdater::priv::priv()
+ 	, cancel(false)
+ {
+ 	//BBS: refine preset updater logic
+-	enabled_version_check = true;
+ 	set_download_prefs(GUI::wxGetApp().app_config);
+ 	// Install indicies from resources. Only installs those that are either missing or older than in resources.
+ 	check_installed_vendor_profiles();
+@@ -301,6 +300,7 @@ PresetUpdater::priv::priv()
+ void PresetUpdater::priv::set_download_prefs(AppConfig *app_config)
+ {
+ 	version_check_url = app_config->version_check_url();
++	enabled_version_check = app_config->get_bool("do_version_check");
+ 
+ 	auto profile_update_url = app_config->profile_update_url();
+ 	// Dev builds keep the profiles from their own source tree; an over-the-air bundle would replace them.
diff --git a/pkgs/by-name/or/orca-slicer/patches/dont-link-opencv-world-orca.patch b/pkgs/by-name/or/orca-slicer/patches/dont-link-opencv-world-orca.patch
index b2bd76f98225..43f936d693e4 100644
--- a/pkgs/by-name/or/orca-slicer/patches/dont-link-opencv-world-orca.patch
+++ b/pkgs/by-name/or/orca-slicer/patches/dont-link-opencv-world-orca.patch
@@ -1,8 +1,8 @@
 diff --git a/src/libslic3r/CMakeLists.txt b/src/libslic3r/CMakeLists.txt
-index 5f959145..95d250a7 100644
+index 034f8b577..329c8c950 100644
 --- a/src/libslic3r/CMakeLists.txt
 +++ b/src/libslic3r/CMakeLists.txt
-@@ -579,7 +579,9 @@ target_link_libraries(libslic3r
+@@ -763,7 +763,9 @@ target_link_libraries(libslic3r
          libigl
          libnest2d
          miniz
@@ -10,6 +10,6 @@ index 5f959145..95d250a7 100644
 +        opencv_core
 +        opencv_imgproc
 +        opencv_imgcodecs
+         assimp::assimp
      PRIVATE
          ${CMAKE_DL_LIBS}
-         ${EXPAT_LIBRARIES}
diff --git a/pkgs/by-name/or/orca-slicer/patches/wxwidgets-dialog-returncode.patch b/pkgs/by-name/or/orca-slicer/patches/wxwidgets-dialog-returncode.patch
new file mode 100644
index 000000000000..7494a2ecccae
--- /dev/null
+++ b/pkgs/by-name/or/orca-slicer/patches/wxwidgets-dialog-returncode.patch
@@ -0,0 +1,10 @@
+--- a/src/gtk/dialog.cpp
++++ b/src/gtk/dialog.cpp
+@@ -159,6 +159,7 @@
+
+     m_modalShowing = true;
+
++    SetReturnCode(0);
+     Show( true );
+
+     // Prevent the widget from being destroyed if the user closes the window.
