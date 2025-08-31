From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: rewrite and cleanup
Date: Sun, 31 Aug 2025 10:30:05 +0000
Message-ID: <438851.patch.dd78e1cc6783@nixpkgs.nixlore.dev>
In-Reply-To: <438851@nixpkgs.nixlore.dev>
References: <438851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438851/commits/dd78e1cc6783fab256cfeecba826f722525b3a24
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-NIXOS-don-t-ignore-PYTHONPATH.patch  |  58 ------
 .../0002-FreeCad-OndselSolver-pkgconfig.patch |   7 -
 .../0003-FreeCad-fix-font-load-crash.patch    |  26 ---
 pkgs/by-name/fr/freecad/README.md             |   7 -
 pkgs/by-name/fr/freecad/freecad-utils.nix     |   8 +-
 pkgs/by-name/fr/freecad/package.nix           | 174 +++++++++---------
 pkgs/by-name/fr/freecad/tests/default.nix     |   7 -
 pkgs/by-name/fr/freecad/tests/python-path.nix |  18 --
 8 files changed, 88 insertions(+), 217 deletions(-)
 delete mode 100644 pkgs/by-name/fr/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
 delete mode 100644 pkgs/by-name/fr/freecad/0002-FreeCad-OndselSolver-pkgconfig.patch
 delete mode 100644 pkgs/by-name/fr/freecad/0003-FreeCad-fix-font-load-crash.patch
 delete mode 100644 pkgs/by-name/fr/freecad/README.md
 delete mode 100644 pkgs/by-name/fr/freecad/tests/default.nix
 delete mode 100644 pkgs/by-name/fr/freecad/tests/python-path.nix

diff --git a/pkgs/by-name/fr/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch b/pkgs/by-name/fr/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
deleted file mode 100644
index 185d6effa25e..000000000000
--- a/pkgs/by-name/fr/freecad/0001-NIXOS-don-t-ignore-PYTHONPATH.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-commit c534a831c2f7186ebabe4e17f1e1df6d11ebff89
-Author: Samuel Rounce <me@samuelrounce.co.uk>
-Date:   Thu Sep 5 22:17:21 2024 +0100
-
-    [PATCH] NIXOS: don't ignore PYTHONPATH
-    
-    On NixOS or rather within nixpkgs we provide the runtime Python
-    packages via the PYTHONPATH environment variable. FreeCAD tries its
-    best to ignore Python environment variables that are being inherited
-    from the environment. For Python versions >=3.11 it also tries to
-    initialize the interpreter config without any environmental data. We
-    have to initialize the configuration *with* the information from the
-    environment for our packaging to work.
-    
-    Upstream has purposely isolated the environments AFAIK and thus
-    shouldn't accept this patch (as is). What they might accept (once
-    support for older Python versions has been dropped) is removing the
-    PYTHONPATH specific putenv calls.
----
- src/Base/Interpreter.cpp | 1 +
- src/Main/MainGui.cpp     | 3 ---
- 2 files changed, 1 insertion(+), 3 deletions(-)
-
-diff --git a/src/Base/Interpreter.cpp b/src/Base/Interpreter.cpp
-index 2bdc54ccff..ee4f7fc070 100644
---- a/src/Base/Interpreter.cpp
-+++ b/src/Base/Interpreter.cpp
-@@ -593,6 +593,7 @@ void initInterpreter(int argc, char* argv[])
-     PyConfig config;
-     PyConfig_InitIsolatedConfig(&config);
-     config.isolated = 0;
-+    config.use_environment = 1;
-     config.user_site_directory = 1;
- 
-     status = PyConfig_SetBytesArgv(&config, argc, argv);
-diff --git a/src/Main/MainGui.cpp b/src/Main/MainGui.cpp
-index 36087cffd6..89d49d2cc6 100644
---- a/src/Main/MainGui.cpp
-+++ b/src/Main/MainGui.cpp
-@@ -114,10 +114,8 @@ int main(int argc, char** argv)
-     // See https://forum.freecad.org/viewtopic.php?f=18&t=20600
-     // See Gui::Application::runApplication()
-     putenv("LC_NUMERIC=C");
--    putenv("PYTHONPATH=");
- #elif defined(FC_OS_MACOSX)
-     (void)QLocale::system();
--    putenv("PYTHONPATH=");
- #elif defined(__MINGW32__)
-     const char* mingw_prefix = getenv("MINGW_PREFIX");
-     const char* py_home = getenv("PYTHONHOME");
-@@ -125,7 +123,6 @@ int main(int argc, char** argv)
-         _putenv_s("PYTHONHOME", mingw_prefix);
-     }
- #else
--    _putenv("PYTHONPATH=");
-     // https://forum.freecad.org/viewtopic.php?f=4&t=18288
-     // https://forum.freecad.org/viewtopic.php?f=3&t=20515
-     const char* fc_py_home = getenv("FC_PYTHONHOME");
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
diff --git a/pkgs/by-name/fr/freecad/README.md b/pkgs/by-name/fr/freecad/README.md
deleted file mode 100644
index f3fdae03e150..000000000000
--- a/pkgs/by-name/fr/freecad/README.md
+++ /dev/null
@@ -1,7 +0,0 @@
-This package supports the following parameters:
-
-- withWayland (default: true): when false, set QT_QPA_PLATFORM to xcb
-- spaceNavSupport (enabled by default on Linux): whether to enable
-  [spacenavd support](https://spacenav.sourceforge.net/)
-- ifcSupport (default: false): whether to enable ifc support through
-  ifcopenshell
diff --git a/pkgs/by-name/fr/freecad/freecad-utils.nix b/pkgs/by-name/fr/freecad/freecad-utils.nix
index 3fb384705a06..ce3ee004ed4a 100644
--- a/pkgs/by-name/fr/freecad/freecad-utils.nix
+++ b/pkgs/by-name/fr/freecad/freecad-utils.nix
@@ -1,9 +1,9 @@
 {
-  runCommand,
+  lib,
+  python,
   buildEnv,
+  runCommand,
   makeWrapper,
-  lib,
-  python311,
   writeShellScript,
 }:
 let
@@ -36,7 +36,7 @@ let
     if builtins.isString pyt then
       pyt
     else if builtins.isFunction pyt then
-      "${(python311.withPackages pyt)}/lib/python3.11/site-packages"
+      "${(python.withPackages pyt)}/${python.sitePackages}"
     else
       throw "Expected string or function as python paths for freecad"
   );
diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 49fa3eb7c0d6..e29b5a2f7bf9 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -1,59 +1,65 @@
 {
   lib,
-  callPackage,
+  stdenv,
+  fetchpatch,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
   cmake,
-  coin3d,
+  ninja,
+  pkg-config,
+  swig,
   doxygen,
-  eigen,
-  fetchFromGitHub,
-  fetchpatch,
+
+  # buildInputs
   fmt,
-  gfortran,
   gts,
-  hdf5,
+  zlib,
+  eigen,
+  xercesc,
+  yaml-cpp,
+  coin3d,
   libGLU,
-  libredwg,
-  libspnav,
   libXmu,
-  medfile,
-  ninja,
+  libspnav,
   ode,
+  hdf5,
+  medfile,
   opencascade-occt,
-  pkg-config,
-  python3Packages,
-  spaceNavSupport ? stdenv.hostPlatform.isLinux,
-  stdenv,
-  swig,
-  vtk,
-  wrapGAppsHook3,
-  xercesc,
-  yaml-cpp,
-  zlib,
+  microsoft-gsl,
   qt6,
-  nix-update-script,
-  gmsh,
+  python3Packages,
+
+  # extra command-line utilities in PATH
   which,
+  gmsh,
+  libredwg,
+
+  # passthru attr
+  callPackage,
+  nix-update-script,
 }:
 let
-  pythonDeps = with python3Packages; [
-    boost
-    gitpython # for addon manager
-    ifcopenshell
-    matplotlib
-    opencamlib
-    pivy
-    ply # for openSCAD file support
-    py-slvs
-    pybind11
-    pycollada
-    pyside6
-    python
-    pyyaml # (at least for) PyrateWorkbench
-    scipy
-    shiboken6
-  ];
-
-  freecad-utils = callPackage ./freecad-utils.nix { };
+  pythonDeps =
+    ps: with ps; [
+      boost
+      gitpython # for addon manager
+      ifcopenshell
+      matplotlib
+      opencamlib
+      pivy
+      ply # for openSCAD file support
+      py-slvs
+      pycollada
+      pyside6
+      pyyaml # (at least for) PyrateWorkbench
+      scipy
+      shiboken6
+      vtk
+      netgen-mesher
+    ];
+  pyenv = python3Packages.python.withPackages pythonDeps;
+  freecad-utils = python3Packages.callPackage ./freecad-utils.nix { };
 in
 freecad-utils.makeCustomizable (
   stdenv.mkDerivation (finalAttrs: {
@@ -72,43 +78,44 @@ freecad-utils.makeCustomizable (
       cmake
       ninja
       pkg-config
-      gfortran
       swig
       doxygen
-      wrapGAppsHook3
       qt6.wrapQtAppsHook
     ];
 
     buildInputs = [
-      coin3d
-      eigen
       fmt
       gts
-      hdf5
+      zlib
+      eigen
+      xercesc
+      yaml-cpp
+      coin3d
       libGLU
       libXmu
-      medfile
+      libspnav
       ode
-      vtk
-      xercesc
-      yaml-cpp
-      zlib
+      hdf5
+      medfile
       opencascade-occt
+      microsoft-gsl
       qt6.qtbase
       qt6.qtsvg
       qt6.qttools
       qt6.qtwayland
       qt6.qtwebengine
+      python3Packages.python
+      python3Packages.pybind11
     ]
-    ++ pythonDeps
-    ++ lib.optionals spaceNavSupport [ libspnav ];
+    ++ pythonDeps python3Packages;
 
     patches = [
-      ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
-      ./0002-FreeCad-OndselSolver-pkgconfig.patch
-
       # https://github.com/FreeCAD/FreeCAD/pull/21710
-      ./0003-FreeCad-fix-font-load-crash.patch
+      (fetchpatch {
+        url = "https://github.com/FreeCAD/FreeCAD/commit/f5db34501c2ab1ffe6dae34e928bed4bc249e1ac.patch?full_index=1";
+        hash = "sha256-BAoRFp0YXfYt+L89Fr7Ioy5cy4kREvdGODUW1MhWHM8=";
+      })
+      # https://github.com/FreeCAD/FreeCAD/pull/17660
       (fetchpatch {
         url = "https://github.com/FreeCAD/FreeCAD/commit/8e04c0a3dd9435df0c2dec813b17d02f7b723b19.patch?full_index=1";
         hash = "sha256-H6WbJFTY5/IqEdoi5N+7D4A6pVAmZR4D+SqDglwS18c=";
@@ -121,60 +128,47 @@ freecad-utils.makeCustomizable (
       })
     ];
 
+    # uncheck 'Legacy Netgen' as it is known broken on linux platform
+    # https://github.com/FreeCAD/FreeCAD/pull/23387
     postPatch = ''
-      substituteInPlace src/Mod/Fem/femmesh/gmshtools.py \
-        --replace-fail 'self.gmsh_bin = "gmsh"' 'self.gmsh_bin = "${lib.getExe gmsh}"'
+      substituteInPlace src/Mod/Fem/Gui/Resources/ui/DlgSettingsNetgen.ui \
+        --replace-fail "true" "false"
     '';
 
     cmakeFlags = [
-      "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
-      "-DBUILD_DRAWING=ON"
-      "-DBUILD_FLAT_MESH:BOOL=ON"
-      "-DINSTALL_TO_SITEPACKAGES=OFF"
-      "-DFREECAD_USE_PYBIND11=ON"
-      "-DBUILD_QT5=OFF"
-      "-DBUILD_QT6=ON"
-      "-DSHIBOKEN_INCLUDE_DIR=${python3Packages.shiboken6}/include"
-      "-DSHIBOKEN_LIBRARY=Shiboken6::libshiboken"
-      (
-        "-DPYSIDE_INCLUDE_DIR=${python3Packages.pyside6}/include"
-        + ";${python3Packages.pyside6}/include/PySide6/QtCore"
-        + ";${python3Packages.pyside6}/include/PySide6/QtWidgets"
-        + ";${python3Packages.pyside6}/include/PySide6/QtGui"
-      )
-      "-DPYSIDE_LIBRARY=PySide6::pyside6"
-    ];
+      (lib.cmakeBool "BUILD_DRAWING" true)
+      (lib.cmakeBool "INSTALL_TO_SITEPACKAGES" false)
 
-    # This should work on both x86_64, and i686 linux
-    preBuild = ''
-      export NIX_LDFLAGS="-L${gfortran.cc.lib}/lib64 -L${gfortran.cc.lib}/lib $NIX_LDFLAGS";
-    '';
-
-    dontWrapGApps = true;
+      # can be removed once sumodule OndselSolver support absolute cmake path
+      (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "bin")
+      (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+      (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
+    ];
 
     qtWrapperArgs =
       let
         binPath = lib.makeBinPath [
+          which
+          gmsh
           libredwg
-          which # for locating tools
         ];
       in
       [
-        "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
         "--prefix PATH : ${binPath}"
-        "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
-        "\${gappsWrapperArgs[@]}"
+        "--add-flags"
+        "--python-path=${pyenv}/${python3Packages.python.sitePackages}"
       ];
 
     postFixup = ''
-      mv $out/share/doc $out
-      ln -s $out/doc $out/share/doc
       ln -s $out/bin/FreeCAD $out/bin/freecad
       ln -s $out/bin/FreeCADCmd $out/bin/freecadcmd
     '';
 
     passthru = {
-      tests = callPackage ./tests { };
+      tests = lib.packagesFromDirectoryRecursive {
+        inherit callPackage;
+        directory = ./tests;
+      };
       updateScript = nix-update-script {
         extraArgs = [
           "--version-regex"
diff --git a/pkgs/by-name/fr/freecad/tests/default.nix b/pkgs/by-name/fr/freecad/tests/default.nix
deleted file mode 100644
index 26fa5db07640..000000000000
--- a/pkgs/by-name/fr/freecad/tests/default.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  callPackage,
-}:
-{
-  python-path = callPackage ./python-path.nix { };
-  modules = callPackage ./modules.nix { };
-}
diff --git a/pkgs/by-name/fr/freecad/tests/python-path.nix b/pkgs/by-name/fr/freecad/tests/python-path.nix
deleted file mode 100644
index c8e73e98076a..000000000000
--- a/pkgs/by-name/fr/freecad/tests/python-path.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  freecad,
-  runCommand,
-}:
-# Check that things such as argument parsing still work correctly with
-# the above PYTHONPATH patch. Previously the patch used above changed
-# the `PyConfig_InitIsolatedConfig` to `PyConfig_InitPythonConfig`,
-# which caused the built-in interpreter to attempt (and fail) to doubly
-# parse argv. This should catch if that ever regresses and also ensures
-# that PYTHONPATH is still respected enough for the FreeCAD console to
-# successfully run and check that it was included in `sys.path`.
-runCommand "freecad-test-console"
-  {
-    nativeBuildInputs = [ freecad ];
-  }
-  ''
-    HOME="$(mktemp -d)" PYTHONPATH="$(pwd)/test" FreeCADCmd --log-file $out -c "if not '$(pwd)/test' in sys.path: sys.exit(1)" </dev/null
-  ''
