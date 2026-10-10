From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk: apply the pegtl module rename to 9.6, not 9.5
Date: Sat, 10 Oct 2026 00:34:50 +0000
Message-ID: <572295.patch.00718d489985@nixpkgs.nixlore.dev>
In-Reply-To: <572295@nixpkgs.nixlore.dev>
References: <572295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572295/commits/00718d489985932edf9e3deadfadb7e9eedcb6ec
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a1a2b117f5a7 (#571724) gated the VTK::pegtl -> VTK::vtkpegtl rename on
`versionOlder version "9.6"`, while the matching
VTK_MODULE_USE_EXTERNAL_VTK_<name> flag selects `vtkpegtl` only for
9.6. Both 9.5.2 and 9.6.2 ship the module as VTK::pegtl, so on 9.5 the
module was renamed but the flag still named `pegtl`; with
VTK_USE_EXTERNAL=ON, VTK then looked for a system PEGTL and failed to
configure:

  Could not find the PEGTL external dependency.

The rename exists to avoid a clash with the `pegtl` target exported by
openusd, which only 9.6 uses, so gate it on `versionAtLeast`.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/libraries/vtk/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 5d72d413dbe5..6266a60126d1 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -128,7 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
   # The vendored pegtl module creates a `pegtl` CMake target, which clashes with the `pegtl` target
   # exported by openusd >= 26.05 when VTK::IOUSD calls find_package(pxr).
   # Rename the module VTK::pegtl -> VTK::vtkpegtl so that its target becomes `vtkpegtl`.
-  postPatch = lib.optionalString (lib.versionOlder version "9.6") ''
+  postPatch = lib.optionalString (lib.versionAtLeast version "9.6") ''
     substituteInPlace ThirdParty/pegtl/vtk.module Common/DataModel/vtk.module IO/MotionFX/vtk.module \
       --replace-fail \
         "VTK::pegtl" \
