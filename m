From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vtk_9_6: fix build
Date: Thu, 08 Oct 2026 13:16:20 +0000
Message-ID: <571724.patch.a1a2b117f5a7@nixpkgs.nixlore.dev>
In-Reply-To: <571724@nixpkgs.nixlore.dev>
References: <571724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571724/commits/a1a2b117f5a73b815b89578114cf35ec2fcb16b2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/generic.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 86db4fdc726b..5d72d413dbe5 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -125,6 +125,20 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "vtk";
   inherit version patches;
 
+  # The vendored pegtl module creates a `pegtl` CMake target, which clashes with the `pegtl` target
+  # exported by openusd >= 26.05 when VTK::IOUSD calls find_package(pxr).
+  # Rename the module VTK::pegtl -> VTK::vtkpegtl so that its target becomes `vtkpegtl`.
+  postPatch = lib.optionalString (lib.versionOlder version "9.6") ''
+    substituteInPlace ThirdParty/pegtl/vtk.module Common/DataModel/vtk.module IO/MotionFX/vtk.module \
+      --replace-fail \
+        "VTK::pegtl" \
+        "VTK::vtkpegtl"
+    substituteInPlace ThirdParty/pegtl/vtkpegtl/CMakeLists.txt \
+      --replace-fail \
+        "target_compile_features(pegtl" \
+        "target_compile_features(vtkpegtl"
+  '';
+
   src = fetchurl {
     url = "https://www.vtk.org/files/release/${lib.versions.majorMinor finalAttrs.version}/VTK-${finalAttrs.version}.tar.gz";
     hash = sourceSha256;
@@ -259,7 +273,8 @@ stdenv.mkDerivation (finalAttrs: {
     # use system packages if possible
     (lib.cmakeBool "VTK_USE_EXTERNAL" true)
     (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_fast_float" false) # required version incompatible
-    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_pegtl" false) # required version incompatible
+    # required version incompatible
+    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_${if lib.versionAtLeast version "9.6" then "vtkpegtl" else "pegtl"}" false)
     (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_ioss" false) # missing in nixpkgs
     (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_token" false) # missing in nixpkgs
     (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_fmt" false) # prefer vendored fmt
