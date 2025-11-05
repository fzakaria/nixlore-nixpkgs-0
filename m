From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] freecad: document what python deps are used for
Date: Wed, 05 Nov 2025 21:01:28 +0000
Message-ID: <458943.patch.6d3fdd4f352b@nixpkgs.nixlore.dev>
In-Reply-To: <458943@nixpkgs.nixlore.dev>
References: <458943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458943/commits/6d3fdd4f352bd3163801ed8f2d0031e3974074e9
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 29 +++++++++++++++--------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 1a8ac28944e7..6ba1b8b6530f 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -33,21 +33,22 @@
   orocos-kdl,
 }:
 let
-  pythonDeps = with python3Packages; [
+  pythonCoreDeps = with python3Packages; [
     boost
     gitpython # for addon manager
-    ifcopenshell
-    matplotlib
-    opencamlib
-    pivy
-    ply # for openSCAD file support
-    pybind11
-    pycollada
-    pyside6
+    ifcopenshell # BIM
+    matplotlib # detected by cmake, used for BIM
+    netgen-mesher # netgen FEM plugin for meshing
+    opencamlib # CAM
+    pivy # coin bindings
+    ply # openSCAD file format support
+    pybind11 # qt bindings
+    pycollada # collada file format support (BIM)
+    pyside6 # qt bindings
     python
-    pyyaml # (at least for) PyrateWorkbench
-    scipy
-    shiboken6
+    pyyaml # PyrateWorkbench, CAM
+    scipy # BIM
+    shiboken6 # qt bindings
     vtk
   ];
 
@@ -104,7 +105,7 @@ freecad-utils.makeCustomizable (
       qt6.qtwayland
       qt6.qtwebengine
     ]
-    ++ pythonDeps;
+    ++ pythonCoreDeps;
 
     patches = [
       ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
@@ -162,7 +163,7 @@ freecad-utils.makeCustomizable (
     qtWrapperArgs = [
       "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
       "--prefix PATH : ${lib.makeBinPath externalTools}"
-      "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
+      "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonCoreDeps}"
     ];
 
     postFixup = ''
