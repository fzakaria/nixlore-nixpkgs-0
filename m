From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vtk: fix vtkOpenFOAMReader.h with libc++ 22
Date: Wed, 25 Nov 2026 14:35:19 +0000
Message-ID: <593101.patch.93f3355cdfd7@nixpkgs.nixlore.dev>
In-Reply-To: <593101@nixpkgs.nixlore.dev>
References: <593101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593101/commits/93f3355cdfd76005b0402ac04894057e011757c4
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/libraries/vtk/generic.nix | 31 +++++++++++++++-------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 6266a60126d1..9b0b108a9590 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -128,16 +128,27 @@ stdenv.mkDerivation (finalAttrs: {
   # The vendored pegtl module creates a `pegtl` CMake target, which clashes with the `pegtl` target
   # exported by openusd >= 26.05 when VTK::IOUSD calls find_package(pxr).
   # Rename the module VTK::pegtl -> VTK::vtkpegtl so that its target becomes `vtkpegtl`.
-  postPatch = lib.optionalString (lib.versionAtLeast version "9.6") ''
-    substituteInPlace ThirdParty/pegtl/vtk.module Common/DataModel/vtk.module IO/MotionFX/vtk.module \
-      --replace-fail \
-        "VTK::pegtl" \
-        "VTK::vtkpegtl"
-    substituteInPlace ThirdParty/pegtl/vtkpegtl/CMakeLists.txt \
-      --replace-fail \
-        "target_compile_features(pegtl" \
-        "target_compile_features(vtkpegtl"
-  '';
+  postPatch =
+    lib.optionalString (lib.versionAtLeast version "9.6") ''
+      substituteInPlace ThirdParty/pegtl/vtk.module Common/DataModel/vtk.module IO/MotionFX/vtk.module \
+        --replace-fail \
+          "VTK::pegtl" \
+          "VTK::vtkpegtl"
+      substituteInPlace ThirdParty/pegtl/vtkpegtl/CMakeLists.txt \
+        --replace-fail \
+          "target_compile_features(pegtl" \
+          "target_compile_features(vtkpegtl"
+    ''
+    # The installed header uses std::vector<vtkSmartPointer<...>> with only a
+    # forward declaration of vtkSmartPointer, which libc++ 22 rejects in
+    # consumers such as paraview
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace IO/Geometry/vtkOpenFOAMReader.h \
+        --replace-fail \
+          "#include <mutex> // For std::mutex" \
+          "#include <mutex> // For std::mutex
+      #include \"vtkSmartPointer.h\" // For std::vector<vtkSmartPointer<...>>"
+    '';
 
   src = fetchurl {
     url = "https://www.vtk.org/files/release/${lib.versions.majorMinor finalAttrs.version}/VTK-${finalAttrs.version}.tar.gz";
