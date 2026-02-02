From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_opencascade-occt:_7.8.1=E2=86=92_7.9.3?=
Date: Mon, 02 Feb 2026 19:05:26 +0000
Message-ID: <486359.patch.ccdb233c3647@nixpkgs.nixlore.dev>
In-Reply-To: <486359@nixpkgs.nixlore.dev>
References: <486359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486359/commits/ccdb233c36475298203a948c36c0b660b36f1d24
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencascade-occt/package.nix  | 32 +++++++++----------
 .../vtk-draw-conditional-glx.patch            | 14 --------
 pkgs/top-level/all-packages.nix               |  7 ----
 3 files changed, 16 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/op/opencascade-occt/vtk-draw-conditional-glx.patch

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 72f84459a5f4..171ae1a81aca 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   fetchpatch,
   cmake,
   ninja,
@@ -15,34 +15,34 @@
   libXi,
   vtk,
   withVtk ? false,
-
-  # used in passthru.tests
   opencascade-occt,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opencascade-occt";
-  version = "7.8.1";
-  commit = "V${builtins.replaceStrings [ "." ] [ "_" ] version}";
+  version = "7.9.3";
 
-  src = fetchurl {
-    name = "occt-${commit}.tar.gz";
-    url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
-    hash = "sha256-AGMZqTLLjXbzJFW/RSTsohAGV8sMxlUmdU/Y2oOzkk8=";
+  src = fetchFromGitHub {
+    owner = "Open-Cascade-SAS";
+    repo = "OCCT";
+    tag = "V${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-Zp4m+f1wrzynoCrzIwvYELUXsY/NQIBY+HFk5UteufI=";
   };
 
-  patches = [
+  patches = lib.optionals (lib.versionOlder finalAttrs.version "7.9") [
     # fix compilation on darwin against latest version of freetype
     # https://gitlab.freedesktop.org/freetype/freetype/-/merge_requests/330
     (fetchpatch {
       url = "https://github.com/Open-Cascade-SAS/OCCT/commit/7236e83dcc1e7284e66dc61e612154617ef715d6.diff";
       hash = "sha256-NoC2mE3DG78Y0c9UWonx1vmXoU4g5XxFUT3eVXqLU60=";
     })
-
-    # patch does not apply against 7.9+, it was submitted upstream for future
-    # inclusion: https://github.com/Open-Cascade-SAS/OCCT/pull/683
-    ./vtk-draw-conditional-glx.patch
   ];
 
+  # Exclude TKIVtkDraw toolkits cause VTK has no glx support on darwin
+  postPatch = lib.optionalString (withVtk && stdenv.hostPlatform.isDarwin) ''
+    substituteInPlace adm/MODULES \
+      --replace-fail "TKIVtkDraw" ""
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -89,4 +89,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ amiloradovsky ];
     platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/op/opencascade-occt/vtk-draw-conditional-glx.patch b/pkgs/by-name/op/opencascade-occt/vtk-draw-conditional-glx.patch
deleted file mode 100644
index 76993ae6046f..000000000000
--- a/pkgs/by-name/op/opencascade-occt/vtk-draw-conditional-glx.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 86905287dc..19214e8f2d 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -623,5 +623,9 @@ if (USE_VTK)
-   add_definitions (-DHAVE_VTK)
-   set (OCCT_VTK_USED_TARGETS "" CACHE INTERNAL "" FORCE)
-   OCCT_INCLUDE_CMAKE_FILE ("adm/cmake/vtk")
-+  if (DEFINED VTK_USE_X AND NOT VTK_USE_X)
-+      message (STATUS "Info: TKIVtkDraw toolkits excluded due to VTK has no glx support")
-+      list (REMOVE_ITEM BUILD_TOOLKITS TKIVtkDraw)
-+  endif()
- else()
-   OCCT_CHECK_AND_UNSET_GROUP ("3RDPARTY_VTK")
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5abbf6f9f11e..35de7d236e13 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7309,13 +7309,6 @@ with pkgs;
       url = "https://git.dev.opencascade.org/gitweb/?p=occt.git;a=snapshot;h=${commit};sf=tgz";
       hash = "sha256-n3KFrN/mN1SVXfuhEUAQ1fJzrCvhiclxfEIouyj9Z18=";
     };
-    patches = [
-      # Backport GCC 14 build fix
-      (fetchpatch {
-        url = "https://github.com/Open-Cascade-SAS/OCCT/commit/7236e83dcc1e7284e66dc61e612154617ef715d6.patch";
-        hash = "sha256-NoC2mE3DG78Y0c9UWonx1vmXoU4g5XxFUT3eVXqLU60=";
-      })
-    ];
   };
 
   opencascade-occt_7_6_1 = opencascade-occt.overrideAttrs {
