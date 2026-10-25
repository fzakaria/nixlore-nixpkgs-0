From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] paraview: add withQt and mpiSupport options
Date: Sun, 25 Oct 2026 16:30:52 +0000
Message-ID: <578880.patch.96d30eeedb10@nixpkgs.nixlore.dev>
In-Reply-To: <578880@nixpkgs.nixlore.dev>
References: <578880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578880/commits/96d30eeedb100e753acf3b0f2780b1e905a90130
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both default to true. The external VTK follows the same settings, so
disabling them drops Qt and MPI from the closure entirely. Without MPI,
VTK::FiltersParallelVerdict (part of VTK's MPI group but MPI-independent)
is enabled explicitly, since ParaView requires it.

Also enable strictDeps and __structuredAttrs. CMake's FindPython3 needs
the interpreter and FindMPI the mpicc wrapper on the build side; both
were previously only reachable through propagated inputs. This rebuilds
paraview.

Include vtkStdString.h in the VisItBridge OpenFOAM reader header, which
only forward-declares it and fails to compile against libc++ on Darwin.

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/pa/paraview/package.nix | 55 ++++++++++++++++++++++------
 1 file changed, 44 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
index 2aa7f3cd4ff8..2a8d710c493c 100644
--- a/pkgs/by-name/pa/paraview/package.nix
+++ b/pkgs/by-name/pa/paraview/package.nix
@@ -10,8 +10,28 @@
   testers,
   runCommand,
   mesa,
+  mpi,
+
+  withQt ? true,
+  mpiSupport ? true,
 }:
 let
+  vtkBase = vtk-full.override {
+    withQt6 = withQt;
+    inherit mpiSupport;
+  };
+  # ParaView requires VTK::FiltersParallelVerdict, which VTK only enables as part
+  # of its MPI group, although the module itself does not use MPI.
+  vtk =
+    if mpiSupport then
+      vtkBase
+    else
+      vtkBase.overrideAttrs (old: {
+        cmakeFlags = old.cmakeFlags ++ [
+          (lib.cmakeFeature "VTK_MODULE_ENABLE_VTK_FiltersParallelVerdict" "WANT")
+        ];
+      });
+  inherit (vtk-full.vtkPackages) python3Packages;
   paraviewFilesUrl = "https://www.paraview.org/files";
   doc = fetchurl {
     url = "${paraviewFilesUrl}/v6.0/ParaViewGettingStarted-6.0.1.pdf";
@@ -50,29 +70,42 @@ stdenv.mkDerivation (finalAttrs: {
     # https://gitlab.kitware.com/paraview/paraview/-/commit/930e016d
     substituteInPlace VTKExtensions/Core/vtkPVStringFormatter.cxx \
       --replace-fail "fmt::format(formattableString)" "fmt::format(fmt::runtime(formattableString))"
+
+    # libc++ rejects std::vector<vtkStdString>::size() on the forward declaration
+    substituteInPlace Utilities/VisItBridge/databases/readers/OpenFOAM/visit_vtkOpenFOAMReader.h \
+      --replace-fail "class vtkStdString;" "#include <vtkStdString.h>"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ninja
-    qt6Packages.wrapQtAppsHook
-    vtk-full.vtkPackages.python3Packages.pythonRecompileBytecodeHook
-  ];
+    # FindPython3 needs the interpreter on the build side under strictDeps
+    python3Packages.python
+    python3Packages.pythonRecompileBytecodeHook
+  ]
+  # FindMPI needs the mpicc wrapper on PATH
+  ++ lib.optionals mpiSupport [ mpi ]
+  ++ lib.optionals withQt [ qt6Packages.wrapQtAppsHook ];
 
   # propagation required by paraview-config.cmake
   propagatedBuildInputs = [
+    protobuf
+    vtk
+  ]
+  ++ lib.optionals withQt [
     qt6Packages.qttools
     qt6Packages.qt5compat
-    protobuf
-    vtk-full
   ];
 
   cmakeFlags = [
     (lib.cmakeBool "PARAVIEW_VERSIONED_INSTALL" false)
     (lib.cmakeBool "PARAVIEW_BUILD_WITH_EXTERNAL" true)
     (lib.cmakeBool "PARAVIEW_USE_EXTERNAL_VTK" true)
-    (lib.cmakeBool "PARAVIEW_USE_QT" true)
-    (lib.cmakeBool "PARAVIEW_USE_MPI" true)
+    (lib.cmakeBool "PARAVIEW_USE_QT" withQt)
+    (lib.cmakeBool "PARAVIEW_USE_MPI" mpiSupport)
     (lib.cmakeBool "PARAVIEW_USE_PYTHON" true)
     (lib.cmakeBool "PARAVIEW_ENABLE_WEB" true)
     (lib.cmakeBool "PARAVIEW_ENABLE_CATALYST" true)
@@ -103,10 +136,10 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/share/paraview/examples
     tar --strip-components=1 -xzf ${examples} -C $out/share/paraview/examples
   ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
+  + lib.optionalString (withQt && stdenv.hostPlatform.isLinux) ''
     install -Dm644 ../Qt/Components/Resources/Icons/pvIcon.svg $out/share/icons/hicolor/scalable/apps/paraview.svg
   ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+  + lib.optionalString (withQt && stdenv.hostPlatform.isDarwin) ''
     ln -s ../Applications/paraview.app/Contents/MacOS/paraview $out/bin/paraview
   '';
 
@@ -116,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       package = finalAttrs.finalPackage;
 
-      nativeBuildInputs = [
+      nativeBuildInputs = lib.optionals withQt [
         qt6Packages.wrapQtAppsHook
       ];
     };
@@ -140,7 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "3D Data analysis and visualization application";
     homepage = "https://www.paraview.org";
     changelog = "https://www.kitware.com/paraview-${lib.concatStringsSep "-" (lib.versions.splitVersion finalAttrs.version)}-release-notes";
-    mainProgram = "paraview";
+    mainProgram = if withQt then "paraview" else "pvpython";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
