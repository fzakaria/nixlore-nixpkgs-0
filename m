From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] freecad: avoid duplicate wrapping
Date: Sat, 16 Aug 2025 22:02:20 +0000
Message-ID: <434327.patch.ec3180da1b56@nixpkgs.nixlore.dev>
In-Reply-To: <434327@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327/commits/ec3180da1b5647538a6c617f5d1b590d4032191e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d72cbf576f98d6756d08565166f9803ba28f0d59)
---
 pkgs/by-name/fr/freecad/package.nix | 98 +++++++++++++----------------
 1 file changed, 44 insertions(+), 54 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index ee90db03fcf2..3e515e987574 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -40,26 +40,35 @@
   nix-update-script,
 }:
 let
-  inherit (python3Packages)
-    boost
-    gitpython
-    ifcopenshell
-    matplotlib
-    opencamlib
-    pivy
-    ply
-    py-slvs
-    pybind11
-    pycollada
-    pyside2
-    pyside2-tools
-    pyside6
-    python
-    pyyaml
-    scipy
-    shiboken2
-    shiboken6
-    ;
+  pythonDeps =
+    with python3Packages;
+    [
+      boost
+      gitpython # for addon manager
+      matplotlib
+      opencamlib
+      pivy
+      ply # for openSCAD file support
+      py-slvs
+      pybind11
+      pycollada
+      python
+      pyyaml # (at least for) PyrateWorkbench
+      scipy
+    ]
+    ++ lib.optionals ifcSupport [
+      ifcopenshell
+    ]
+    ++ lib.optionals (qtVersion == 5) [
+      pyside2
+      pyside2-tools
+      shiboken2
+    ]
+    ++ lib.optionals (qtVersion == 6) [
+      pyside6
+      shiboken6
+    ];
+
   freecad-utils = callPackage ./freecad-utils.nix { };
 in
 freecad-utils.makeCustomizable (
@@ -85,34 +94,22 @@ freecad-utils.makeCustomizable (
       wrapGAppsHook3
     ]
     ++ lib.optionals (qtVersion == 5) [
-      pyside2-tools
+      python3Packages.pyside2-tools
       qt5.wrapQtAppsHook
     ]
     ++ lib.optionals (qtVersion == 6) [ qt6.wrapQtAppsHook ];
 
     buildInputs = [
-      boost
       coin3d
       eigen
       fmt
-      gitpython # for addon manager
       gts
       hdf5
       libGLU
       libXmu
-      matplotlib
       medfile
       mpi
       ode
-      opencamlib
-      pivy
-      ply # for openSCAD file support
-      py-slvs
-      pybind11
-      pycollada
-      python
-      pyyaml # (at least for) PyrateWorkbench
-      scipy
       vtk
       xercesc
       yaml-cpp
@@ -121,9 +118,6 @@ freecad-utils.makeCustomizable (
     ++ lib.optionals (qtVersion == 5) [
       libsForQt5.soqt
       opencascade-occt_7_6
-      pyside2
-      pyside2-tools
-      shiboken2
       qt5.qtbase
       qt5.qttools
       qt5.qtwayland
@@ -132,17 +126,13 @@ freecad-utils.makeCustomizable (
     ]
     ++ lib.optionals (qtVersion == 6) [
       opencascade-occt
-      pyside6
-      shiboken6
       qt6.qtbase
       qt6.qtsvg
       qt6.qttools
       qt6.qtwayland
       qt6.qtwebengine
     ]
-    ++ lib.optionals ifcSupport [
-      ifcopenshell
-    ]
+    ++ pythonDeps
     ++ lib.optionals spaceNavSupport (
       [ libspnav ] ++ lib.optionals (qtVersion == 5) [ libsForQt5.qtx11extras ]
     );
@@ -169,26 +159,26 @@ freecad-utils.makeCustomizable (
     ]
     ++ lib.optionals (qtVersion == 5) [
       "-DBUILD_QT5=ON"
-      "-DSHIBOKEN_INCLUDE_DIR=${shiboken2}/include"
+      "-DSHIBOKEN_INCLUDE_DIR=${python3Packages.shiboken2}/include"
       "-DSHIBOKEN_LIBRARY=Shiboken2::libshiboken"
       (
-        "-DPYSIDE_INCLUDE_DIR=${pyside2}/include"
-        + ";${pyside2}/include/PySide2/QtCore"
-        + ";${pyside2}/include/PySide2/QtWidgets"
-        + ";${pyside2}/include/PySide2/QtGui"
+        "-DPYSIDE_INCLUDE_DIR=${python3Packages.pyside2}/include"
+        + ";${python3Packages.pyside2}/include/PySide2/QtCore"
+        + ";${python3Packages.pyside2}/include/PySide2/QtWidgets"
+        + ";${python3Packages.pyside2}/include/PySide2/QtGui"
       )
       "-DPYSIDE_LIBRARY=PySide2::pyside2"
     ]
     ++ lib.optionals (qtVersion == 6) [
       "-DBUILD_QT5=OFF"
       "-DBUILD_QT6=ON"
-      "-DSHIBOKEN_INCLUDE_DIR=${shiboken6}/include"
+      "-DSHIBOKEN_INCLUDE_DIR=${python3Packages.shiboken6}/include"
       "-DSHIBOKEN_LIBRARY=Shiboken6::libshiboken"
       (
-        "-DPYSIDE_INCLUDE_DIR=${pyside6}/include"
-        + ";${pyside6}/include/PySide6/QtCore"
-        + ";${pyside6}/include/PySide6/QtWidgets"
-        + ";${pyside6}/include/PySide6/QtGui"
+        "-DPYSIDE_INCLUDE_DIR=${python3Packages.pyside6}/include"
+        + ";${python3Packages.pyside6}/include/PySide6/QtCore"
+        + ";${python3Packages.pyside6}/include/PySide6/QtWidgets"
+        + ";${python3Packages.pyside6}/include/PySide6/QtGui"
       )
       "-DPYSIDE_LIBRARY=PySide6::pyside6"
     ];
@@ -198,13 +188,13 @@ freecad-utils.makeCustomizable (
       export NIX_LDFLAGS="-L${gfortran.cc.lib}/lib64 -L${gfortran.cc.lib}/lib $NIX_LDFLAGS";
     '';
 
-    preConfigure = ''
-      qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
-    '';
+    dontWrapGApps = true;
 
     qtWrapperArgs = [
       "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
       "--prefix PATH : ${libredwg}/bin"
+      "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
+      "\${gappsWrapperArgs[@]}"
     ]
     ++ lib.optionals (!withWayland) [ "--set QT_QPA_PLATFORM xcb" ];
 
