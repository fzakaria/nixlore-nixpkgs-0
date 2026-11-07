From: "ShaddyDC" <piorr@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vtk_9_6: fix build
Date: Sat, 07 Nov 2026 12:07:56 +0000
Message-ID: <584455.patch.e5cf50ee4190@nixpkgs.nixlore.dev>
In-Reply-To: <584455@nixpkgs.nixlore.dev>
References: <584455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584455/commits/e5cf50ee4190e3d201ca898897b9fb0ffe2944c9
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vendored pegtl module creates a `pegtl` CMake target that clashes
with the `pegtl` target exported by openusd >= 26.05, which VTK::IOUSD
pulls in via find_package(pxr). Rename the module to VTK::vtkpegtl on
9.6.

Backport of a1a2b117f5a7 (#571724) and its follow-up 00718d489985
(#572295), squashed so that no intermediate commit breaks vtk 9.5.

Unlike on master, postPatch is set to null rather than "" for
vtk < 9.6. Before this change, vtk 9.5 had no postPatch attribute on
release-26.05, and an empty string would still change its derivation
and rebuild all reverse dependencies of the default vtk. With null,
vtk 9.5 stays unchanged and only vtk_9_6 is rebuilt.

(cherry picked from commit a1a2b117f5a73b815b89578114cf35ec2fcb16b2)
(cherry picked from commit 00718d489985932edf9e3deadfadb7e9eedcb6ec)

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/libraries/vtk/generic.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 2c55cb56a380..794942f1d705 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -125,6 +125,24 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "vtk";
   inherit version patches;
 
+  # The vendored pegtl module creates a `pegtl` CMake target, which clashes with the `pegtl` target
+  # exported by openusd >= 26.05 when VTK::IOUSD calls find_package(pxr).
+  # Rename the module VTK::pegtl -> VTK::vtkpegtl so that its target becomes `vtkpegtl`.
+  postPatch =
+    if lib.versionOlder version "9.6" then
+      null
+    else
+      ''
+        substituteInPlace ThirdParty/pegtl/vtk.module Common/DataModel/vtk.module IO/MotionFX/vtk.module \
+          --replace-fail \
+            "VTK::pegtl" \
+            "VTK::vtkpegtl"
+        substituteInPlace ThirdParty/pegtl/vtkpegtl/CMakeLists.txt \
+          --replace-fail \
+            "target_compile_features(pegtl" \
+            "target_compile_features(vtkpegtl"
+      '';
+
   src = fetchurl {
     url = "https://www.vtk.org/files/release/${lib.versions.majorMinor finalAttrs.version}/VTK-${finalAttrs.version}.tar.gz";
     hash = sourceSha256;
@@ -257,7 +275,8 @@ stdenv.mkDerivation (finalAttrs: {
     # use system packages if possible
     (lib.cmakeBool "VTK_USE_EXTERNAL" true)
     (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_fast_float" false) # required version incompatible
-    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_pegtl" false) # required version incompatible
+    # required version incompatible
+    (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_${if lib.versionAtLeast version "9.6" then "vtkpegtl" else "pegtl"}" false)
     (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_ioss" false) # missing in nixpkgs
     (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_token" false) # missing in nixpkgs
     (lib.cmakeBool "VTK_MODULE_USE_EXTERNAL_VTK_fmt" false) # prefer vendored fmt
