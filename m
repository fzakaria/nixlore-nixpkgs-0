From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vtk: add headless EGL render test
Date: Sun, 25 Oct 2026 15:44:24 +0000
Message-ID: <578856.patch.6675a89e8be0@nixpkgs.nixlore.dev>
In-Reply-To: <578856@nixpkgs.nixlore.dev>
References: <578856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578856/commits/6675a89e8be030d03ba5baa2dc73727b9df426a5
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Render offscreen through vtkEGLRenderWindow with Mesa's software
rasterizer (mesa.llvmpipeHook) inside the build sandbox, asserting the
window class to catch a silent fallback to X11 or OSMesa.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/libraries/vtk/generic.nix    | 22 +++++++++++++
 .../libraries/vtk/test-egl-render.py          | 32 +++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/libraries/vtk/test-egl-render.py

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 6266a60126d1..bf0e9fcef239 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -94,6 +94,8 @@
 
   # passthru.tests
   testers,
+  runCommand,
+  mesa,
 }:
 let
   vtkPackages = lib.makeScope newScope (self: {
@@ -340,6 +342,26 @@ stdenv.mkDerivation (finalAttrs: {
           qt6.wrapQtAppsHook
         ];
       };
+    }
+    // lib.optionalAttrs (pythonSupport && stdenv.hostPlatform.isLinux) {
+      # Render offscreen through EGL with Mesa's software rasterizer: no GPU, no X.
+      egl-render =
+        runCommand "vtk-test-egl-render"
+          {
+            nativeBuildInputs = [
+              python3Packages.python
+              mesa.llvmpipeHook
+            ];
+            env = {
+              PYTHONPATH = "${finalAttrs.finalPackage}/${python3Packages.python.sitePackages}";
+              EGL_PLATFORM = "surfaceless";
+            };
+          }
+          ''
+            # Automatic window selection (no DISPLAY) must reach EGL.
+            mkdir $out
+            python3 ${./test-egl-render.py}
+          '';
     };
   };
 
diff --git a/pkgs/development/libraries/vtk/test-egl-render.py b/pkgs/development/libraries/vtk/test-egl-render.py
new file mode 100644
index 000000000000..c6079ab79268
--- /dev/null
+++ b/pkgs/development/libraries/vtk/test-egl-render.py
@@ -0,0 +1,32 @@
+import vtkmodules.vtkRenderingOpenGL2  # noqa: F401 (registers the OpenGL render window factory)
+from vtkmodules.vtkFiltersSources import vtkSphereSource
+from vtkmodules.vtkRenderingCore import (
+    vtkActor,
+    vtkPolyDataMapper,
+    vtkRenderer,
+    vtkRenderWindow,
+    vtkWindowToImageFilter,
+)
+
+sphere = vtkSphereSource()  # keep a reference: the output port does not own its source
+mapper = vtkPolyDataMapper()
+mapper.SetInputConnection(sphere.GetOutputPort())
+actor = vtkActor()
+actor.SetMapper(mapper)
+renderer = vtkRenderer()
+renderer.AddActor(actor)
+
+window = vtkRenderWindow()
+window.SetOffScreenRendering(True)
+window.SetSize(64, 64)
+window.AddRenderer(renderer)
+window.Render()
+
+# Guard against a silent fallback to another window class (X11, OSMesa).
+assert window.GetClassName() == "vtkEGLRenderWindow", window.GetClassName()
+
+image = vtkWindowToImageFilter()
+image.SetInput(window)
+image.Update()
+low, high = image.GetOutput().GetPointData().GetScalars().GetRange()
+assert high > low, "rendered image is uniform"
