From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] super-slicer: migrate to by-name
Date: Fri, 30 Jan 2026 22:14:22 +0000
Message-ID: <485485.patch.1522cd9e1132@nixpkgs.nixlore.dev>
In-Reply-To: <485485@nixpkgs.nixlore.dev>
References: <485485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485485/commits/1522cd9e1132aba154a754980c9d4f014d5dab08
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../super-slicer-allow-wayland.patch          |  47 ------
 .../super-slicer-fix-cereal-1.3.1.patch       |  80 ---------
 .../super-slicer-use-boost186.patch           |  60 -------
 .../misc/prusa-slicer/super-slicer.nix        | 152 ------------------
 ...-fix-assertion-using-hide-in-destroy.patch |  43 +++++
 pkgs/by-name/su/super-slicer/package.nix      | 152 ++++++++++++++++++
 .../super-slicer-allow-wayland.patch          |  47 ++++++
 .../super-slicer-fix-cereal-1.3.1.patch       |  80 +++++++++
 .../super-slicer-use-boost186.patch           |  60 +++++++
 pkgs/top-level/all-packages.nix               |   2 -
 10 files changed, 382 insertions(+), 341 deletions(-)
 delete mode 100644 pkgs/applications/misc/prusa-slicer/super-slicer-allow-wayland.patch
 delete mode 100644 pkgs/applications/misc/prusa-slicer/super-slicer-fix-cereal-1.3.1.patch
 delete mode 100644 pkgs/applications/misc/prusa-slicer/super-slicer-use-boost186.patch
 delete mode 100644 pkgs/applications/misc/prusa-slicer/super-slicer.nix
 create mode 100644 pkgs/by-name/su/super-slicer/0001-fix-assertion-using-hide-in-destroy.patch
 create mode 100644 pkgs/by-name/su/super-slicer/package.nix
 create mode 100644 pkgs/by-name/su/super-slicer/super-slicer-allow-wayland.patch
 create mode 100644 pkgs/by-name/su/super-slicer/super-slicer-fix-cereal-1.3.1.patch
 create mode 100644 pkgs/by-name/su/super-slicer/super-slicer-use-boost186.patch

diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer-allow-wayland.patch b/pkgs/applications/misc/prusa-slicer/super-slicer-allow-wayland.patch
deleted file mode 100644
index bb945f7c477b..000000000000
--- a/pkgs/applications/misc/prusa-slicer/super-slicer-allow-wayland.patch
+++ /dev/null
@@ -1,47 +0,0 @@
-From e60fc934dd48613d2fa2128e962fdc4955c91cad Mon Sep 17 00:00:00 2001
-From: Nathan Regner <nathanregner@gmail.com>
-Date: Wed, 21 May 2025 08:12:55 -0600
-Subject: [PATCH] Remove forced GDK_BACKEND to x11
-
-Fixes black platter preview with NVIDIA hardware on Wayland
-
-Original patch: https://gitlab.archlinux.org/schiele/prusa-slicer/-/blob/d839bb84345c0f3ab3eb151a5777f0ca85b5f318/allow_wayland.patch
-Discussion: https://gitlab.archlinux.org/archlinux/packaging/packages/prusa-slicer/-/issues/3
----
- src/PrusaSlicer.cpp | 13 +++----------
- 1 file changed, 3 insertions(+), 10 deletions(-)
-
-diff --git a/src/PrusaSlicer.cpp b/src/PrusaSlicer.cpp
-index 2111308..ccb1a34 100644
---- a/src/PrusaSlicer.cpp
-+++ b/src/PrusaSlicer.cpp
-@@ -80,13 +80,6 @@ int CLI::run(int argc, char **argv)
-     //init random generator
-     std::srand((unsigned int)std::time(nullptr));
- 
--#ifdef __WXGTK__
--    // On Linux, wxGTK has no support for Wayland, and the app crashes on
--    // startup if gtk3 is used. This env var has to be set explicitly to
--    // instruct the window manager to fall back to X server mode.
--    ::setenv("GDK_BACKEND", "x11", /* replace */ true);
--#endif
--
- 	// Switch boost::filesystem to utf8.
-     try {
-         boost::nowide::nowide_filesystem();
-@@ -710,9 +703,9 @@ int CLI::run(int argc, char **argv)
-     #if !defined(_WIN32) && !defined(__APPLE__)
-         // likely some linux / unix system
-         const char *display = boost::nowide::getenv("DISPLAY");
--        // const char *wayland_display = boost::nowide::getenv("WAYLAND_DISPLAY");
--        //if (! ((display && *display) || (wayland_display && *wayland_display))) {
--        if (! (display && *display)) {
-+        const char *wayland_display = boost::nowide::getenv("WAYLAND_DISPLAY");
-+        if (! ((display && *display) || (wayland_display && *wayland_display))) {
-+        // if (! (display && *display)) {
-             // DISPLAY not set.
-             boost::nowide::cerr << "DISPLAY not set, GUI mode not available." << std::endl << std::endl;
-             this->print_help(false);
--- 
-2.49.0
-
diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer-fix-cereal-1.3.1.patch b/pkgs/applications/misc/prusa-slicer/super-slicer-fix-cereal-1.3.1.patch
deleted file mode 100644
index ce719360cce5..000000000000
--- a/pkgs/applications/misc/prusa-slicer/super-slicer-fix-cereal-1.3.1.patch
+++ /dev/null
@@ -1,80 +0,0 @@
-From cbb17366904c97bb5db40644c277be41219261da Mon Sep 17 00:00:00 2001
-From: Emily <hello@emily.moe>
-Date: Tue, 9 Sep 2025 20:42:11 +0100
-Subject: [PATCH] =?UTF-8?q?Fix=20the=20build=20with=20cereal=20=E2=89=A5?=
- =?UTF-8?q?=201.3.1?=
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Based on <https://github.com/prusa3d/PrusaSlicer/pull/7809>.
-
-Co-authored-by: Yuri D'Elia <wavexx@thregr.org>
-Co-authored-by: tamasmeszaros <meszaros.q@gmail.com>
----
- CMakeLists.txt               | 6 ++++++
- src/CMakeLists.txt           | 3 +--
- src/libslic3r/CMakeLists.txt | 2 +-
- src/slic3r/CMakeLists.txt    | 2 +-
- 4 files changed, 9 insertions(+), 4 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index a112949bba..81b0a4244f 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -469,6 +469,12 @@ endif ()
- 
- # Find the Cereal serialization library
- find_package(cereal REQUIRED)
-+add_library(libcereal INTERFACE)
-+if (NOT TARGET cereal::cereal)
-+    target_link_libraries(libcereal INTERFACE cereal)
-+else()
-+    target_link_libraries(libcereal INTERFACE cereal::cereal)
-+endif()
- 
- # l10n
- set(L10N_DIR "${SLIC3R_RESOURCES_DIR}/localization")
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index bf721a7635..71a62a9024 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -144,8 +144,7 @@ if (NOT WIN32)
-     set_target_properties(Slic3r PROPERTIES OUTPUT_NAME "${SLIC3R_APP_CMD}")
- endif ()
- 
--target_link_libraries(Slic3r libslic3r cereal)
--
-+target_link_libraries(Slic3r libslic3r libcereal)
- if (APPLE)
- #    add_compile_options(-stdlib=libc++)
- #    add_definitions(-DBOOST_THREAD_DONT_USE_CHRONO -DBOOST_NO_CXX11_RVALUE_REFERENCES -DBOOST_THREAD_USES_MOVE)
-diff --git a/src/libslic3r/CMakeLists.txt b/src/libslic3r/CMakeLists.txt
-index 84be9c12e5..4940549134 100644
---- a/src/libslic3r/CMakeLists.txt
-+++ b/src/libslic3r/CMakeLists.txt
-@@ -420,7 +420,7 @@ find_package(JPEG REQUIRED)
- target_link_libraries(libslic3r
-     libnest2d
-     admesh
--    cereal
-+    libcereal
-     libigl
-     miniz
-     boost_libs
-diff --git a/src/slic3r/CMakeLists.txt b/src/slic3r/CMakeLists.txt
-index c11f860c59..c1eb966de1 100644
---- a/src/slic3r/CMakeLists.txt
-+++ b/src/slic3r/CMakeLists.txt
-@@ -302,7 +302,7 @@ target_compile_definitions(libslic3r_gui PRIVATE $<$<BOOL:${SLIC3R_ALPHA}>:SLIC3
- 
- encoding_check(libslic3r_gui)
- 
--target_link_libraries(libslic3r_gui libslic3r avrdude cereal imgui GLEW::GLEW OpenGL::GL hidapi exif angelscript libcurl ${wxWidgets_LIBRARIES})
-+target_link_libraries(libslic3r_gui libslic3r avrdude libcereal imgui GLEW::GLEW OpenGL::GL hidapi exif angelscript libcurl ${wxWidgets_LIBRARIES})
- 
- if (MSVC)
-     target_link_libraries(libslic3r_gui Setupapi.lib)
--- 
-2.50.1
-
diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer-use-boost186.patch b/pkgs/applications/misc/prusa-slicer/super-slicer-use-boost186.patch
deleted file mode 100644
index 9a8c84e141cf..000000000000
--- a/pkgs/applications/misc/prusa-slicer/super-slicer-use-boost186.patch
+++ /dev/null
@@ -1,60 +0,0 @@
-diff --git a/src/hints/HintsToPot.cpp b/src/hints/HintsToPot.cpp
-index 7c8029cdeb..4791f0612f 100644
---- a/src/hints/HintsToPot.cpp
-+++ b/src/hints/HintsToPot.cpp
-@@ -9,7 +9,7 @@
- 
- bool write_to_pot(boost::filesystem::path path, const std::vector<std::pair<std::string, std::string>>& data)
- {
--	boost::filesystem::ofstream file(std::move(path), std::ios_base::app);
-+	boost::nowide::ofstream file(path.string(), std::ios_base::app);
- 	for (const auto& element : data)
- 	{
- 		//Example of .pot element 
-diff --git a/src/slic3r/GUI/RemovableDriveManager.cpp b/src/slic3r/GUI/RemovableDriveManager.cpp
-index 2f8ac96a1a..f0f95c9459 100644
---- a/src/slic3r/GUI/RemovableDriveManager.cpp
-+++ b/src/slic3r/GUI/RemovableDriveManager.cpp
-@@ -22,7 +22,8 @@
- #include <pwd.h>
- #include <boost/filesystem.hpp>
- #include <boost/system/error_code.hpp>
--#include <boost/filesystem/convenience.hpp>
-+#include <boost/filesystem/path.hpp>
-+#include <boost/filesystem/operations.hpp>
- #include <boost/process.hpp>
- #endif
- 
-diff --git a/src/slic3r/GUI/ScriptExecutor.cpp b/src/slic3r/GUI/ScriptExecutor.cpp
-index 3e10680e46..374915ee34 100644
---- a/src/slic3r/GUI/ScriptExecutor.cpp
-+++ b/src/slic3r/GUI/ScriptExecutor.cpp
-@@ -825,6 +825,19 @@ void as_back_custom_initial_value(int preset_type, std::string& key) {
-     set_custom_option(preset_type, serialized_vars);
- }
- 
-+inline void load_string_file(boost::filesystem::path const& p, std::string& str)
-+{
-+    boost::filesystem::ifstream file;
-+    file.exceptions(std::ios_base::failbit | std::ios_base::badbit);
-+    file.open(p, std::ios_base::binary);
-+    const boost::uintmax_t sz = boost::filesystem::file_size(p);
-+    if (BOOST_UNLIKELY(sz > static_cast< boost::uintmax_t >((std::numeric_limits< std::streamsize >::max)())))
-+        BOOST_FILESYSTEM_THROW(std::length_error("File size exceeds max read size"));
-+    str.resize(static_cast< std::size_t >(sz), '\0');
-+    if (sz > 0u)
-+        file.read(&str[0], static_cast< std::streamsize >(sz));
-+}
-+
- /////// main script fucntions //////
- 
- //TODO: add "unset" function, that revert to last value (befoer a scripted set) if a set has been made since last not-scripted change.
-@@ -960,7 +973,7 @@ void ScriptContainer::init(const std::string& tab_key, Tab* tab)
-         //res = builder.AddSectionFromFile(ui_script_file.string().c_str()); //seems to be problematic on cyrillic locale
-         {
-             std::string all_file;
--            boost::filesystem::load_string_file(ui_script_file, all_file);
-+            load_string_file(ui_script_file, all_file);
-             res = builder.AddSectionFromMemory(ui_script_file.string().c_str(), all_file.c_str(), (unsigned int)(all_file.length()), 0);
-         }
-         if (res < 0) throw CompileErrorException("Error, can't build the script for tab " + tab_key);
diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
deleted file mode 100644
index 092803f44dbe..000000000000
--- a/pkgs/applications/misc/prusa-slicer/super-slicer.nix
+++ /dev/null
@@ -1,152 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  makeDesktopItem,
-  wxGTK31,
-  prusa-slicer,
-  libspnav,
-  opencascade-occt_7_6,
-}:
-let
-  appname = "SuperSlicer";
-  pname = "super-slicer";
-  description = "PrusaSlicer fork with more features and faster development cycle";
-
-  patches = [
-    # Drop if this fix gets merged upstream
-    (fetchpatch {
-      url = "https://github.com/supermerill/SuperSlicer/commit/fa7c545efa5d1880cf24af32083094fc872d3692.patch";
-      hash = "sha256-fh31qrqjQiRQL03pQl4KJAEtbKMwG8/nJroqIDOIePw=";
-    })
-    ./super-slicer-use-boost186.patch
-    ./super-slicer-fix-cereal-1.3.1.patch
-  ];
-
-  wxGTK31-prusa = wxGTK31.overrideAttrs (old: {
-    pname = "wxwidgets-prusa3d-patched";
-    version = "3.1.4";
-    src = fetchFromGitHub {
-      owner = "prusa3d";
-      repo = "wxWidgets";
-      rev = "489f6118256853cf5b299d595868641938566cdb";
-      hash = "sha256-xGL5I2+bPjmZGSTYe1L7VAmvLHbwd934o/cxg9baEvQ=";
-      fetchSubmodules = true;
-    };
-    patches = [
-      ../../../by-name/wx/wxGTK31/0001-fix-assertion-using-hide-in-destroy.patch
-    ];
-  });
-
-  versions = {
-    stable = {
-      version = "2.5.59.13";
-      hash = "sha256-FkoGcgVoBeHSZC3W5y30TBPmPrWnZSlO66TgwskgqAU=";
-      inherit patches;
-      overrides = {
-        wxGTK-override = wxGTK31-prusa;
-      };
-    };
-    latest = {
-      version = "2.5.59.13";
-      hash = "sha256-FkoGcgVoBeHSZC3W5y30TBPmPrWnZSlO66TgwskgqAU=";
-      inherit patches;
-      overrides = {
-        wxGTK-override = wxGTK31-prusa;
-      };
-    };
-    beta = {
-      version = "2.7.61.6";
-      hash = "sha256-j9er2/z4jl04HI6aOMJ6YCXwhZ6qEhgMJjW117cLnz0=";
-      # this can be removed once prusa-slicer natively supports WayLand
-      # https://github.com/prusa3d/PrusaSlicer/issues/8284
-      # https://github.com/prusa3d/PrusaSlicer/pull/13307
-      # https://gitlab.archlinux.org/schiele/prusa-slicer/-/blob/d839bb84345c0f3ab3eb151a5777f0ca85b5f318/allow_wayland.patch
-      # https://gitlab.archlinux.org/archlinux/packaging/packages/prusa-slicer/-/issues/3
-      patches = [ ./super-slicer-allow-wayland.patch ];
-    };
-  };
-
-  override =
-    {
-      version,
-      hash,
-      patches ? [ ],
-      ...
-    }:
-    super: {
-      inherit version pname patches;
-
-      src = fetchFromGitHub {
-        owner = "supermerill";
-        repo = "SuperSlicer";
-        inherit hash;
-        rev = version;
-        fetchSubmodules = true;
-      };
-
-      # - wxScintilla is not used on macOS
-      # - Partially applied upstream changes cause a bug when trying to link against a nonexistent libexpat
-      postPatch = (super.postPatch or "") + ''
-        substituteInPlace src/CMakeLists.txt \
-          --replace "scintilla" "" \
-          --replace "list(APPEND wxWidgets_LIBRARIES libexpat)" "list(APPEND wxWidgets_LIBRARIES EXPAT::EXPAT)"
-
-        substituteInPlace src/libslic3r/CMakeLists.txt \
-          --replace "libexpat" "EXPAT::EXPAT"
-
-        # fixes GCC 14 error
-        substituteInPlace src/libslic3r/MeshBoolean.cpp \
-          --replace-fail 'auto &face' 'auto face' \
-          --replace-fail 'auto &vi' 'auto vi'
-      '';
-
-      # We don't need PS overrides anymore, and gcode-viewer is embedded in the binary
-      # but we do still need to move OCCTWrapper.so to the lib directory
-      postInstall = ''
-        if [[ -f $out/bin/OCCTWrapper.so ]]; then
-          mkdir -p "$out/lib"
-          mv -v $out/bin/*.* $out/lib/
-        fi
-      '';
-      separateDebugInfo = true;
-
-      buildInputs = super.buildInputs ++ [
-        libspnav
-      ];
-
-      desktopItems = [
-        (makeDesktopItem {
-          name = "superslicer";
-          exec = "superslicer";
-          icon = appname;
-          comment = description;
-          desktopName = appname;
-          genericName = "3D printer tool";
-          categories = [ "Development" ];
-        })
-      ];
-
-      meta = {
-        inherit description;
-        homepage = "https://github.com/supermerill/SuperSlicer";
-        license = lib.licenses.agpl3Plus;
-        maintainers = with lib.maintainers; [
-          cab404
-          tmarkus
-        ];
-        mainProgram = "superslicer";
-      };
-
-      passthru = allVersions;
-
-    };
-  prusa-slicer-deps-override = prusa-slicer.override {
-    opencascade-override = opencascade-occt_7_6;
-  };
-  allVersions = builtins.mapAttrs (
-    _name: version:
-    (prusa-slicer-deps-override.override (version.overrides or { })).overrideAttrs (override version)
-  ) versions;
-in
-allVersions.stable
diff --git a/pkgs/by-name/su/super-slicer/0001-fix-assertion-using-hide-in-destroy.patch b/pkgs/by-name/su/super-slicer/0001-fix-assertion-using-hide-in-destroy.patch
new file mode 100644
index 000000000000..ca9eb8bf612a
--- /dev/null
+++ b/pkgs/by-name/su/super-slicer/0001-fix-assertion-using-hide-in-destroy.patch
@@ -0,0 +1,43 @@
+commit 56a60ee50122613d3a356ce74b4bd77b5e7be235
+Author: Tim Kosse <tim.kosse@filezilla-project.org>
+Date:   Sat Aug 26 15:37:30 2017 +0200
+
+    If a wxTopLevelWindow has been instanced, but Create has not been called, calling Destroy on the window results in an assertion in Show(false), at least under wxGTK. Fix this by only hiding a top level window during destruction if it is actually shown.
+
+diff --git a/src/common/toplvcmn.cpp b/src/common/toplvcmn.cpp
+index ef693690c5..8d07812031 100644
+--- a/src/common/toplvcmn.cpp
++++ b/src/common/toplvcmn.cpp
+@@ -122,19 +122,21 @@ bool wxTopLevelWindowBase::Destroy()
+     // any more as no events will be sent to the hidden window and without idle
+     // events we won't prune wxPendingDelete list and the application won't
+     // terminate
+-    for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
+-                                     end = wxTopLevelWindows.end();
+-          i != end;
+-          ++i )
+-    {
+-        wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
+-        if ( win != this && win->IsShown() )
++    if ( IsShown() ) {
++        for ( wxWindowList::const_iterator i = wxTopLevelWindows.begin(),
++                                         end = wxTopLevelWindows.end();
++              i != end;
++              ++i )
+         {
+-            // there remains at least one other visible TLW, we can hide this
+-            // one
+-            Hide();
++            wxTopLevelWindow * const win = static_cast<wxTopLevelWindow *>(*i);
++            if ( win != this && win->IsShown() )
++            {
++                // there remains at least one other visible TLW, we can hide this
++                // one
++                Hide();
+ 
+-            break;
++                break;
++            }
+         }
+     }
+ 
diff --git a/pkgs/by-name/su/super-slicer/package.nix b/pkgs/by-name/su/super-slicer/package.nix
new file mode 100644
index 000000000000..d5207b2cfe36
--- /dev/null
+++ b/pkgs/by-name/su/super-slicer/package.nix
@@ -0,0 +1,152 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  makeDesktopItem,
+  wxGTK31,
+  prusa-slicer,
+  libspnav,
+  opencascade-occt_7_6,
+}:
+let
+  appname = "SuperSlicer";
+  pname = "super-slicer";
+  description = "PrusaSlicer fork with more features and faster development cycle";
+
+  patches = [
+    # Drop if this fix gets merged upstream
+    (fetchpatch {
+      url = "https://github.com/supermerill/SuperSlicer/commit/fa7c545efa5d1880cf24af32083094fc872d3692.patch";
+      hash = "sha256-fh31qrqjQiRQL03pQl4KJAEtbKMwG8/nJroqIDOIePw=";
+    })
+    ./super-slicer-use-boost186.patch
+    ./super-slicer-fix-cereal-1.3.1.patch
+  ];
+
+  wxGTK31-prusa = wxGTK31.overrideAttrs (old: {
+    pname = "wxwidgets-prusa3d-patched";
+    version = "3.1.4";
+    src = fetchFromGitHub {
+      owner = "prusa3d";
+      repo = "wxWidgets";
+      rev = "489f6118256853cf5b299d595868641938566cdb";
+      hash = "sha256-xGL5I2+bPjmZGSTYe1L7VAmvLHbwd934o/cxg9baEvQ=";
+      fetchSubmodules = true;
+    };
+    patches = [
+      ./0001-fix-assertion-using-hide-in-destroy.patch
+    ];
+  });
+
+  versions = {
+    stable = {
+      version = "2.5.59.13";
+      hash = "sha256-FkoGcgVoBeHSZC3W5y30TBPmPrWnZSlO66TgwskgqAU=";
+      inherit patches;
+      overrides = {
+        wxGTK-override = wxGTK31-prusa;
+      };
+    };
+    latest = {
+      version = "2.5.59.13";
+      hash = "sha256-FkoGcgVoBeHSZC3W5y30TBPmPrWnZSlO66TgwskgqAU=";
+      inherit patches;
+      overrides = {
+        wxGTK-override = wxGTK31-prusa;
+      };
+    };
+    beta = {
+      version = "2.7.61.6";
+      hash = "sha256-j9er2/z4jl04HI6aOMJ6YCXwhZ6qEhgMJjW117cLnz0=";
+      # this can be removed once prusa-slicer natively supports WayLand
+      # https://github.com/prusa3d/PrusaSlicer/issues/8284
+      # https://github.com/prusa3d/PrusaSlicer/pull/13307
+      # https://gitlab.archlinux.org/schiele/prusa-slicer/-/blob/d839bb84345c0f3ab3eb151a5777f0ca85b5f318/allow_wayland.patch
+      # https://gitlab.archlinux.org/archlinux/packaging/packages/prusa-slicer/-/issues/3
+      patches = [ ./super-slicer-allow-wayland.patch ];
+    };
+  };
+
+  override =
+    {
+      version,
+      hash,
+      patches ? [ ],
+      ...
+    }:
+    super: {
+      inherit version pname patches;
+
+      src = fetchFromGitHub {
+        owner = "supermerill";
+        repo = "SuperSlicer";
+        inherit hash;
+        rev = version;
+        fetchSubmodules = true;
+      };
+
+      # - wxScintilla is not used on macOS
+      # - Partially applied upstream changes cause a bug when trying to link against a nonexistent libexpat
+      postPatch = (super.postPatch or "") + ''
+        substituteInPlace src/CMakeLists.txt \
+          --replace "scintilla" "" \
+          --replace "list(APPEND wxWidgets_LIBRARIES libexpat)" "list(APPEND wxWidgets_LIBRARIES EXPAT::EXPAT)"
+
+        substituteInPlace src/libslic3r/CMakeLists.txt \
+          --replace "libexpat" "EXPAT::EXPAT"
+
+        # fixes GCC 14 error
+        substituteInPlace src/libslic3r/MeshBoolean.cpp \
+          --replace-fail 'auto &face' 'auto face' \
+          --replace-fail 'auto &vi' 'auto vi'
+      '';
+
+      # We don't need PS overrides anymore, and gcode-viewer is embedded in the binary
+      # but we do still need to move OCCTWrapper.so to the lib directory
+      postInstall = ''
+        if [[ -f $out/bin/OCCTWrapper.so ]]; then
+          mkdir -p "$out/lib"
+          mv -v $out/bin/*.* $out/lib/
+        fi
+      '';
+      separateDebugInfo = true;
+
+      buildInputs = super.buildInputs ++ [
+        libspnav
+      ];
+
+      desktopItems = [
+        (makeDesktopItem {
+          name = "superslicer";
+          exec = "superslicer";
+          icon = appname;
+          comment = description;
+          desktopName = appname;
+          genericName = "3D printer tool";
+          categories = [ "Development" ];
+        })
+      ];
+
+      meta = {
+        inherit description;
+        homepage = "https://github.com/supermerill/SuperSlicer";
+        license = lib.licenses.agpl3Plus;
+        maintainers = with lib.maintainers; [
+          cab404
+          tmarkus
+        ];
+        mainProgram = "superslicer";
+      };
+
+      passthru = allVersions;
+
+    };
+  prusa-slicer-deps-override = prusa-slicer.override {
+    opencascade-override = opencascade-occt_7_6;
+  };
+  allVersions = builtins.mapAttrs (
+    _name: version:
+    (prusa-slicer-deps-override.override (version.overrides or { })).overrideAttrs (override version)
+  ) versions;
+in
+allVersions.stable
diff --git a/pkgs/by-name/su/super-slicer/super-slicer-allow-wayland.patch b/pkgs/by-name/su/super-slicer/super-slicer-allow-wayland.patch
new file mode 100644
index 000000000000..bb945f7c477b
--- /dev/null
+++ b/pkgs/by-name/su/super-slicer/super-slicer-allow-wayland.patch
@@ -0,0 +1,47 @@
+From e60fc934dd48613d2fa2128e962fdc4955c91cad Mon Sep 17 00:00:00 2001
+From: Nathan Regner <nathanregner@gmail.com>
+Date: Wed, 21 May 2025 08:12:55 -0600
+Subject: [PATCH] Remove forced GDK_BACKEND to x11
+
+Fixes black platter preview with NVIDIA hardware on Wayland
+
+Original patch: https://gitlab.archlinux.org/schiele/prusa-slicer/-/blob/d839bb84345c0f3ab3eb151a5777f0ca85b5f318/allow_wayland.patch
+Discussion: https://gitlab.archlinux.org/archlinux/packaging/packages/prusa-slicer/-/issues/3
+---
+ src/PrusaSlicer.cpp | 13 +++----------
+ 1 file changed, 3 insertions(+), 10 deletions(-)
+
+diff --git a/src/PrusaSlicer.cpp b/src/PrusaSlicer.cpp
+index 2111308..ccb1a34 100644
+--- a/src/PrusaSlicer.cpp
++++ b/src/PrusaSlicer.cpp
+@@ -80,13 +80,6 @@ int CLI::run(int argc, char **argv)
+     //init random generator
+     std::srand((unsigned int)std::time(nullptr));
+ 
+-#ifdef __WXGTK__
+-    // On Linux, wxGTK has no support for Wayland, and the app crashes on
+-    // startup if gtk3 is used. This env var has to be set explicitly to
+-    // instruct the window manager to fall back to X server mode.
+-    ::setenv("GDK_BACKEND", "x11", /* replace */ true);
+-#endif
+-
+ 	// Switch boost::filesystem to utf8.
+     try {
+         boost::nowide::nowide_filesystem();
+@@ -710,9 +703,9 @@ int CLI::run(int argc, char **argv)
+     #if !defined(_WIN32) && !defined(__APPLE__)
+         // likely some linux / unix system
+         const char *display = boost::nowide::getenv("DISPLAY");
+-        // const char *wayland_display = boost::nowide::getenv("WAYLAND_DISPLAY");
+-        //if (! ((display && *display) || (wayland_display && *wayland_display))) {
+-        if (! (display && *display)) {
++        const char *wayland_display = boost::nowide::getenv("WAYLAND_DISPLAY");
++        if (! ((display && *display) || (wayland_display && *wayland_display))) {
++        // if (! (display && *display)) {
+             // DISPLAY not set.
+             boost::nowide::cerr << "DISPLAY not set, GUI mode not available." << std::endl << std::endl;
+             this->print_help(false);
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/su/super-slicer/super-slicer-fix-cereal-1.3.1.patch b/pkgs/by-name/su/super-slicer/super-slicer-fix-cereal-1.3.1.patch
new file mode 100644
index 000000000000..ce719360cce5
--- /dev/null
+++ b/pkgs/by-name/su/super-slicer/super-slicer-fix-cereal-1.3.1.patch
@@ -0,0 +1,80 @@
+From cbb17366904c97bb5db40644c277be41219261da Mon Sep 17 00:00:00 2001
+From: Emily <hello@emily.moe>
+Date: Tue, 9 Sep 2025 20:42:11 +0100
+Subject: [PATCH] =?UTF-8?q?Fix=20the=20build=20with=20cereal=20=E2=89=A5?=
+ =?UTF-8?q?=201.3.1?=
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Based on <https://github.com/prusa3d/PrusaSlicer/pull/7809>.
+
+Co-authored-by: Yuri D'Elia <wavexx@thregr.org>
+Co-authored-by: tamasmeszaros <meszaros.q@gmail.com>
+---
+ CMakeLists.txt               | 6 ++++++
+ src/CMakeLists.txt           | 3 +--
+ src/libslic3r/CMakeLists.txt | 2 +-
+ src/slic3r/CMakeLists.txt    | 2 +-
+ 4 files changed, 9 insertions(+), 4 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index a112949bba..81b0a4244f 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -469,6 +469,12 @@ endif ()
+ 
+ # Find the Cereal serialization library
+ find_package(cereal REQUIRED)
++add_library(libcereal INTERFACE)
++if (NOT TARGET cereal::cereal)
++    target_link_libraries(libcereal INTERFACE cereal)
++else()
++    target_link_libraries(libcereal INTERFACE cereal::cereal)
++endif()
+ 
+ # l10n
+ set(L10N_DIR "${SLIC3R_RESOURCES_DIR}/localization")
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index bf721a7635..71a62a9024 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -144,8 +144,7 @@ if (NOT WIN32)
+     set_target_properties(Slic3r PROPERTIES OUTPUT_NAME "${SLIC3R_APP_CMD}")
+ endif ()
+ 
+-target_link_libraries(Slic3r libslic3r cereal)
+-
++target_link_libraries(Slic3r libslic3r libcereal)
+ if (APPLE)
+ #    add_compile_options(-stdlib=libc++)
+ #    add_definitions(-DBOOST_THREAD_DONT_USE_CHRONO -DBOOST_NO_CXX11_RVALUE_REFERENCES -DBOOST_THREAD_USES_MOVE)
+diff --git a/src/libslic3r/CMakeLists.txt b/src/libslic3r/CMakeLists.txt
+index 84be9c12e5..4940549134 100644
+--- a/src/libslic3r/CMakeLists.txt
++++ b/src/libslic3r/CMakeLists.txt
+@@ -420,7 +420,7 @@ find_package(JPEG REQUIRED)
+ target_link_libraries(libslic3r
+     libnest2d
+     admesh
+-    cereal
++    libcereal
+     libigl
+     miniz
+     boost_libs
+diff --git a/src/slic3r/CMakeLists.txt b/src/slic3r/CMakeLists.txt
+index c11f860c59..c1eb966de1 100644
+--- a/src/slic3r/CMakeLists.txt
++++ b/src/slic3r/CMakeLists.txt
+@@ -302,7 +302,7 @@ target_compile_definitions(libslic3r_gui PRIVATE $<$<BOOL:${SLIC3R_ALPHA}>:SLIC3
+ 
+ encoding_check(libslic3r_gui)
+ 
+-target_link_libraries(libslic3r_gui libslic3r avrdude cereal imgui GLEW::GLEW OpenGL::GL hidapi exif angelscript libcurl ${wxWidgets_LIBRARIES})
++target_link_libraries(libslic3r_gui libslic3r avrdude libcereal imgui GLEW::GLEW OpenGL::GL hidapi exif angelscript libcurl ${wxWidgets_LIBRARIES})
+ 
+ if (MSVC)
+     target_link_libraries(libslic3r_gui Setupapi.lib)
+-- 
+2.50.1
+
diff --git a/pkgs/by-name/su/super-slicer/super-slicer-use-boost186.patch b/pkgs/by-name/su/super-slicer/super-slicer-use-boost186.patch
new file mode 100644
index 000000000000..9a8c84e141cf
--- /dev/null
+++ b/pkgs/by-name/su/super-slicer/super-slicer-use-boost186.patch
@@ -0,0 +1,60 @@
+diff --git a/src/hints/HintsToPot.cpp b/src/hints/HintsToPot.cpp
+index 7c8029cdeb..4791f0612f 100644
+--- a/src/hints/HintsToPot.cpp
++++ b/src/hints/HintsToPot.cpp
+@@ -9,7 +9,7 @@
+ 
+ bool write_to_pot(boost::filesystem::path path, const std::vector<std::pair<std::string, std::string>>& data)
+ {
+-	boost::filesystem::ofstream file(std::move(path), std::ios_base::app);
++	boost::nowide::ofstream file(path.string(), std::ios_base::app);
+ 	for (const auto& element : data)
+ 	{
+ 		//Example of .pot element 
+diff --git a/src/slic3r/GUI/RemovableDriveManager.cpp b/src/slic3r/GUI/RemovableDriveManager.cpp
+index 2f8ac96a1a..f0f95c9459 100644
+--- a/src/slic3r/GUI/RemovableDriveManager.cpp
++++ b/src/slic3r/GUI/RemovableDriveManager.cpp
+@@ -22,7 +22,8 @@
+ #include <pwd.h>
+ #include <boost/filesystem.hpp>
+ #include <boost/system/error_code.hpp>
+-#include <boost/filesystem/convenience.hpp>
++#include <boost/filesystem/path.hpp>
++#include <boost/filesystem/operations.hpp>
+ #include <boost/process.hpp>
+ #endif
+ 
+diff --git a/src/slic3r/GUI/ScriptExecutor.cpp b/src/slic3r/GUI/ScriptExecutor.cpp
+index 3e10680e46..374915ee34 100644
+--- a/src/slic3r/GUI/ScriptExecutor.cpp
++++ b/src/slic3r/GUI/ScriptExecutor.cpp
+@@ -825,6 +825,19 @@ void as_back_custom_initial_value(int preset_type, std::string& key) {
+     set_custom_option(preset_type, serialized_vars);
+ }
+ 
++inline void load_string_file(boost::filesystem::path const& p, std::string& str)
++{
++    boost::filesystem::ifstream file;
++    file.exceptions(std::ios_base::failbit | std::ios_base::badbit);
++    file.open(p, std::ios_base::binary);
++    const boost::uintmax_t sz = boost::filesystem::file_size(p);
++    if (BOOST_UNLIKELY(sz > static_cast< boost::uintmax_t >((std::numeric_limits< std::streamsize >::max)())))
++        BOOST_FILESYSTEM_THROW(std::length_error("File size exceeds max read size"));
++    str.resize(static_cast< std::size_t >(sz), '\0');
++    if (sz > 0u)
++        file.read(&str[0], static_cast< std::streamsize >(sz));
++}
++
+ /////// main script fucntions //////
+ 
+ //TODO: add "unset" function, that revert to last value (befoer a scripted set) if a set has been made since last not-scripted change.
+@@ -960,7 +973,7 @@ void ScriptContainer::init(const std::string& tab_key, Tab* tab)
+         //res = builder.AddSectionFromFile(ui_script_file.string().c_str()); //seems to be problematic on cyrillic locale
+         {
+             std::string all_file;
+-            boost::filesystem::load_string_file(ui_script_file, all_file);
++            load_string_file(ui_script_file, all_file);
+             res = builder.AddSectionFromMemory(ui_script_file.string().c_str(), all_file.c_str(), (unsigned int)(all_file.length()), 0);
+         }
+         if (res < 0) throw CompileErrorException("Error, can't build the script for tab " + tab_key);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e48ec77acdb..d91d01daf643 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10985,8 +10985,6 @@ with pkgs;
     stdenv = clangStdenv;
   };
 
-  super-slicer = callPackage ../applications/misc/prusa-slicer/super-slicer.nix { };
-
   super-slicer-beta = super-slicer.beta;
 
   super-slicer-latest = super-slicer.latest;
