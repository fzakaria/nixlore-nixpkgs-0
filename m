From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] freecad: 1.0.2 -> 1.1.0
Date: Thu, 26 Mar 2026 03:04:08 +0000
Message-ID: <503577.patch.389a4006b26c@nixpkgs.nixlore.dev>
In-Reply-To: <503577@nixpkgs.nixlore.dev>
References: <503577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503577/commits/389a4006b26ce9fd2acc3b6b2f846393d6f44f17
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samuel Rounce <srounce@users.noreply.github.com>
---
 .../0002-FreeCad-OndselSolver-pkgconfig.patch |  7 ----
 .../0003-FreeCad-fix-font-load-crash.patch    | 26 ---------------
 .../0004-FreeCad-fix-boost-189-build.patch    | 13 --------
 pkgs/by-name/fr/freecad/package.nix           | 32 ++++---------------
 4 files changed, 6 insertions(+), 72 deletions(-)
 delete mode 100644 pkgs/by-name/fr/freecad/0002-FreeCad-OndselSolver-pkgconfig.patch
 delete mode 100644 pkgs/by-name/fr/freecad/0003-FreeCad-fix-font-load-crash.patch
 delete mode 100644 pkgs/by-name/fr/freecad/0004-FreeCad-fix-boost-189-build.patch

diff --git a/pkgs/by-name/fr/freecad/0002-FreeCad-OndselSolver-pkgconfig.patch b/pkgs/by-name/fr/freecad/0002-FreeCad-OndselSolver-pkgconfig.patch
deleted file mode 100644
index 194220ec6e14..000000000000
--- a/pkgs/by-name/fr/freecad/0002-FreeCad-OndselSolver-pkgconfig.patch
+++ /dev/null
@@ -1,7 +0,0 @@
---- a/src/3rdParty/OndselSolver/OndselSolver.pc.in
-+++ b/src/3rdParty/OndselSolver/OndselSolver.pc.in
-@@ -3,2 +3,2 @@
--libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
--includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
-+libdir=@CMAKE_INSTALL_LIBDIR@
-+includedir=@CMAKE_INSTALL_INCLUDEDIR@
diff --git a/pkgs/by-name/fr/freecad/0003-FreeCad-fix-font-load-crash.patch b/pkgs/by-name/fr/freecad/0003-FreeCad-fix-font-load-crash.patch
deleted file mode 100644
index aedb74361fd4..000000000000
--- a/pkgs/by-name/fr/freecad/0003-FreeCad-fix-font-load-crash.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src/Gui/PreferencePages/DlgSettingsEditor.cpp b/src/Gui/PreferencePages/DlgSettingsEditor.cpp
-index 0dda987..01568f1 100755
---- a/src/Gui/PreferencePages/DlgSettingsEditor.cpp
-+++ b/src/Gui/PreferencePages/DlgSettingsEditor.cpp
-@@ -288,7 +288,9 @@ void DlgSettingsEditor::loadSettings()
-     QStringList fixedFamilyNames;
-     for (const auto& name : familyNames) {
-         if (QFontDatabase().isFixedPitch(name)) {
--            if (name.compare(QLatin1String("8514oem"), Qt::CaseInsensitive) != 0) {
-+            if (name.compare(QLatin1String("8514oem"), Qt::CaseInsensitive) != 0
-+                && name.compare(QLatin1String("cursor.pcf"), Qt::CaseInsensitive) != 0)
-+              {
-                 fixedFamilyNames.append(name);
-             }
-         }
-@@ -298,7 +300,9 @@ void DlgSettingsEditor::loadSettings()
-     QStringList fixedFamilyNames;
-     for (const auto& name : familyNames) {
-         if (QFontDatabase::isFixedPitch(name)) {
--            if (name.compare(QLatin1String("8514oem"), Qt::CaseInsensitive) != 0) {
-+            if (name.compare(QLatin1String("8514oem"), Qt::CaseInsensitive) != 0
-+                && name.compare(QLatin1String("cursor.pcf"), Qt::CaseInsensitive) != 0)
-+              {
-                 fixedFamilyNames.append(name);
-             }
-         }
diff --git a/pkgs/by-name/fr/freecad/0004-FreeCad-fix-boost-189-build.patch b/pkgs/by-name/fr/freecad/0004-FreeCad-fix-boost-189-build.patch
deleted file mode 100644
index 074933ce0fa7..000000000000
--- a/pkgs/by-name/fr/freecad/0004-FreeCad-fix-boost-189-build.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/cMake/FreeCAD_Helpers/SetupBoost.cmake b/cMake/FreeCAD_Helpers/SetupBoost.cmake
-index 0bb1343..1a389bf 100644
---- a/cMake/FreeCAD_Helpers/SetupBoost.cmake
-+++ b/cMake/FreeCAD_Helpers/SetupBoost.cmake
-@@ -3,7 +3,7 @@ macro(SetupBoost)
- 
-     set(_boost_TEST_VERSIONS ${Boost_ADDITIONAL_VERSIONS})
- 
--    set (BOOST_COMPONENTS filesystem program_options regex system thread date_time)
-+    set (BOOST_COMPONENTS filesystem program_options regex thread date_time)
-     find_package(Boost ${BOOST_MIN_VERSION}
-         COMPONENTS ${BOOST_COMPONENTS} REQUIRED)
- 
diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 6acc386738f0..6c7d484c1940 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -6,7 +6,6 @@
   doxygen,
   eigen,
   fetchFromGitHub,
-  fetchpatch,
   fmt,
   gts,
   hdf5,
@@ -15,6 +14,7 @@
   libspnav,
   libxmu,
   medfile,
+  mpi,
   ninja,
   ode,
   opencascade-occt,
@@ -55,13 +55,13 @@ in
 freecad-utils.makeCustomizable (
   stdenv.mkDerivation (finalAttrs: {
     pname = "freecad";
-    version = "1.0.2";
+    version = "1.1.0";
 
     src = fetchFromGitHub {
       owner = "FreeCAD";
       repo = "FreeCAD";
       tag = finalAttrs.version;
-      hash = "sha256-J//O/ABMFa3TFYwR0wc8d1UTA5iSFnEP2thOjuCN+uE=";
+      hash = "sha256-knyc4Ts9dd12i0SsVDeoCs37jrMxekc07KBf3wJvNgk=";
       fetchSubmodules = true;
     };
 
@@ -84,6 +84,7 @@ freecad-utils.makeCustomizable (
       libxmu
       libspnav
       medfile
+      mpi
       ode
       xercesc
       yaml-cpp
@@ -98,32 +99,11 @@ freecad-utils.makeCustomizable (
     ]
     ++ pythonDeps;
 
-    patches = [
-      ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
-      ./0002-FreeCad-OndselSolver-pkgconfig.patch
-
-      # https://github.com/FreeCAD/FreeCAD/pull/21710
-      ./0003-FreeCad-fix-font-load-crash.patch
-
-      # Fix build for boost 1.89 or later, remove once FreeCad 1.1 is released
-      # based on https://github.com/FreeCAD/FreeCAD/commit/0f6d00d2a547df0f5c2ba5ef0f79044a49b0a2d
-      ./0004-FreeCad-fix-boost-189-build.patch
-
-      (fetchpatch {
-        url = "https://github.com/FreeCAD/FreeCAD/commit/8e04c0a3dd9435df0c2dec813b17d02f7b723b19.patch?full_index=1";
-        hash = "sha256-H6WbJFTY5/IqEdoi5N+7D4A6pVAmZR4D+SqDglwS18c=";
-      })
-      # Inform Coin to use EGL when on Wayland
-      # https://github.com/FreeCAD/FreeCAD/pull/21917
-      (fetchpatch {
-        url = "https://github.com/FreeCAD/FreeCAD/commit/60aa5ff3730d77037ffad0c77ba96b99ef0c7df3.patch?full_index=1";
-        hash = "sha256-K6PWQ1U+/fsjDuir7MiAKq71CAIHar3nKkO6TKYl32k=";
-      })
-    ];
+    patches = [ ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch ];
 
     postPatch = ''
       substituteInPlace src/Mod/Fem/femmesh/gmshtools.py \
-        --replace-fail 'self.gmsh_bin = "gmsh"' 'self.gmsh_bin = "${lib.getExe gmsh}"'
+        --replace-fail 'self.gmsh_bin = ""' 'self.gmsh_bin = "${lib.getExe gmsh}"'
     '';
 
     cmakeFlags = [
