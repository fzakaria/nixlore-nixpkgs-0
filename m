From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paraview: add headless EGL render test
Date: Sun, 25 Oct 2026 15:44:25 +0000
Message-ID: <578856.patch.d1aab5af2867@nixpkgs.nixlore.dev>
In-Reply-To: <578856@nixpkgs.nixlore.dev>
References: <578856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578856/commits/d1aab5af28671299f8bfbf7e3c855c4f74bfb90a
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run pvpython --force-offscreen-rendering on Mesa's software EGL with no
display and assert that the render window class is vtkEGLRenderWindow
and the rendered image is not uniform.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/paraview/package.nix        | 16 +++++++++++++++
 pkgs/by-name/pa/paraview/test-egl-render.py | 22 +++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pa/paraview/test-egl-render.py

diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
index 6046db5170e9..2aa7f3cd4ff8 100644
--- a/pkgs/by-name/pa/paraview/package.nix
+++ b/pkgs/by-name/pa/paraview/package.nix
@@ -8,6 +8,8 @@
   protobuf,
   vtk-full,
   testers,
+  runCommand,
+  mesa,
 }:
 let
   paraviewFilesUrl = "https://www.paraview.org/files";
@@ -118,6 +120,20 @@ stdenv.mkDerivation (finalAttrs: {
         qt6Packages.wrapQtAppsHook
       ];
     };
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    # Render offscreen through EGL with Mesa's software rasterizer: no GPU, no X.
+    egl-render =
+      runCommand "paraview-test-egl-render"
+        {
+          nativeBuildInputs = [ mesa.llvmpipeHook ];
+          env.EGL_PLATFORM = "surfaceless";
+        }
+        ''
+          # Automatic window selection (no DISPLAY) must reach EGL.
+          mkdir $out
+          ${finalAttrs.finalPackage}/bin/pvpython --force-offscreen-rendering ${./test-egl-render.py} $out/render.png
+        '';
   };
 
   meta = {
diff --git a/pkgs/by-name/pa/paraview/test-egl-render.py b/pkgs/by-name/pa/paraview/test-egl-render.py
new file mode 100644
index 000000000000..eb08e4c58295
--- /dev/null
+++ b/pkgs/by-name/pa/paraview/test-egl-render.py
@@ -0,0 +1,22 @@
+import sys
+
+from paraview.simple import GetActiveViewOrCreate, Render, SaveScreenshot, Show, Sphere
+from vtkmodules.vtkIOImage import vtkPNGReader
+
+out = sys.argv[1]
+
+Show(Sphere())
+view = GetActiveViewOrCreate("RenderView")
+Render(view)
+
+window = view.GetRenderWindow()
+
+# Guard against a silent fallback to another window class (X11, OSMesa).
+assert window.GetClassName() == "vtkEGLRenderWindow", window.GetClassName()
+
+assert SaveScreenshot(out, view, ImageResolution=[64, 64])
+reader = vtkPNGReader()
+reader.SetFileName(out)
+reader.Update()
+low, high = reader.GetOutput().GetPointData().GetScalars().GetRange()
+assert high > low, "rendered image is uniform"
