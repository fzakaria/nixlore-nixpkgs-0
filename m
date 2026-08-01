From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brlcad: 7.42.2 -> 7.44.0
Date: Sat, 01 Aug 2026 19:34:51 +0000
Message-ID: <548177.patch.9116f6ac9e53@nixpkgs.nixlore.dev>
In-Reply-To: <548177@nixpkgs.nixlore.dev>
References: <548177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548177/commits/9116f6ac9e5305eb0865428cdec86f23d78f88c0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BRL-CAD/brlcad/compare/rel-7-42-2...rel-7-44-0

Changelog: https://github.com/BRL-CAD/brlcad/releases/tag/rel-7-44-0
---
 .../brlcad/disable-rpath-manipulation.patch   | 15 +--
 .../br/brlcad/fix-perm-test-cmake.patch       | 15 ---
 pkgs/by-name/br/brlcad/package.nix            | 99 +++++++++++--------
 .../restore-find-package-reset-guard.patch    | 13 +++
 4 files changed, 71 insertions(+), 71 deletions(-)
 delete mode 100644 pkgs/by-name/br/brlcad/fix-perm-test-cmake.patch
 create mode 100644 pkgs/by-name/br/brlcad/restore-find-package-reset-guard.patch

diff --git a/pkgs/by-name/br/brlcad/disable-rpath-manipulation.patch b/pkgs/by-name/br/brlcad/disable-rpath-manipulation.patch
index ba22d56c9489..eb102e86c52f 100644
--- a/pkgs/by-name/br/brlcad/disable-rpath-manipulation.patch
+++ b/pkgs/by-name/br/brlcad/disable-rpath-manipulation.patch
@@ -1,5 +1,4 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 7526f05b70..18871afb75 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -356,20 +356,6 @@ set(CMAKE_BUILD_WITH_INSTALL_RPATH FALSE)
@@ -24,10 +23,9 @@ index 7526f05b70..18871afb75 100644
  # For certain platforms (in particular Visual C++) we want to keep some pre-defined
  # flags that are commonly used in the build logic.
 diff --git a/misc/CMake/BRLCAD_ExternalDeps.cmake b/misc/CMake/BRLCAD_ExternalDeps.cmake
-index fdce1dc0c0..1375de50d1 100644
 --- a/misc/CMake/BRLCAD_ExternalDeps.cmake
 +++ b/misc/CMake/BRLCAD_ExternalDeps.cmake
-@@ -752,15 +752,6 @@ function(brlcad_bext_process)
+@@ -905,15 +905,6 @@ endfunction()
    string(REPLACE ";" "\n" TP_B "${ALL_BINARY_FILES}")
    file(WRITE "${TP_INVENTORY_BINARIES}" "${TP_B}")
  
@@ -43,19 +41,10 @@ index fdce1dc0c0..1375de50d1 100644
    if(NNOEXEC_FILES)
      message("Scrubbing paths from new 3rd party data files...")
      foreach(tf ${NNOEXEC_FILES})
-@@ -864,6 +855,7 @@ function(brlcad_bext_process)
-   # to define an RPATH that will allow the binary files to work when
-   # the install directory is relocated.
-   foreach(bf ${ALL_BINARY_FILES})
-+    continue()
-     if(IS_SYMLINK ${bf})
-       continue()
-     endif(IS_SYMLINK ${bf})
 diff --git a/misc/CMake/BRLCAD_Util.cmake b/misc/CMake/BRLCAD_Util.cmake
-index 631909f499..43a536d21d 100644
 --- a/misc/CMake/BRLCAD_Util.cmake
 +++ b/misc/CMake/BRLCAD_Util.cmake
-@@ -154,17 +154,6 @@ function(PLUGIN_SETUP plugin_targets subdir)
+@@ -220,17 +220,6 @@ function(PLUGIN_SETUP plugin_targets subdir)
        LIBRARY DESTINATION ${LIBEXEC_DIR}/${subdir}
        ARCHIVE DESTINATION ${LIBEXEC_DIR}/${subdir}
      )
diff --git a/pkgs/by-name/br/brlcad/fix-perm-test-cmake.patch b/pkgs/by-name/br/brlcad/fix-perm-test-cmake.patch
deleted file mode 100644
index 567e14343d90..000000000000
--- a/pkgs/by-name/br/brlcad/fix-perm-test-cmake.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/tclscripts/CMakeLists.txt b/src/tclscripts/CMakeLists.txt
-index 364d529ff0..7626e26e68 100644
---- a/src/tclscripts/CMakeLists.txt
-+++ b/src/tclscripts/CMakeLists.txt
-@@ -139,7 +139,9 @@ if(TARGET btclsh)
-   )
-   add_custom_target(TclIndexBld ALL DEPENDS ${CMAKE_CURRENT_BINARY_DIR}/tclindexbld.sentinel)
-   distclean(${CMAKE_CURRENT_BINARY_DIR}/tclindexbld.sentinel)
--  set_target_properties(perm_test PROPERTIES FOLDER "Compilation Utilities")
-+  if(BUILD_TESTING)
-+    set_target_properties(perm_test PROPERTIES FOLDER "Compilation Utilities")
-+  endif()
- 
-   foreach(ifile ${index_install_files})
-     # Install logic for index file.
diff --git a/pkgs/by-name/br/brlcad/package.nix b/pkgs/by-name/br/brlcad/package.nix
index fde53331be81..dbdaee6b2afb 100644
--- a/pkgs/by-name/br/brlcad/package.nix
+++ b/pkgs/by-name/br/brlcad/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
 
   # nativeBuildInputs
   cmake,
@@ -37,6 +36,7 @@
   # nativeCheckInputs
   gzip,
   which,
+  writableTmpDirAsHomeHook,
 
   # build options
   enableQt ? false,
@@ -45,8 +45,8 @@ let
   bext = fetchFromGitHub {
     owner = "BRL-CAD";
     repo = "bext";
-    rev = "f9074f84c87605f89d912069cee1b1e710ead635"; # must match brlcad_bext_init() in CMakeLists.txt
-    hash = "sha256-wOzrHiEA+IVUnchSRRUAzIwKkGWtyvnrInnADi3KgiI=";
+    rev = "12f7d5669eec143eb882a367fa2d2a56127d1942"; # must match brlcad_bext_init() in CMakeLists.txt
+    hash = "sha256-T6zA/zLmSPTlj7+AlxxWXb1OsxdBEcyatYCYUUTIDY8=";
     fetchSubmodules = true;
     # remove unneeded subprojects to reduce NAR size
     postFetch =
@@ -55,7 +55,7 @@ let
           "appleseed"
           "astyle"
           "boost"
-          "clipper2"
+          "bullet"
           "deflate"
           "eigen"
           "embree"
@@ -63,7 +63,6 @@ let
           "flexbison"
           "fmt"
           "gdal"
-          "geogram"
           "gte"
           "icu"
           "ispc"
@@ -73,7 +72,6 @@ let
           "lmdb"
           "lz4"
           "minizip-ng"
-          "mmesh"
           "ncurses"
           "netpbm"
           "onetbb"
@@ -81,13 +79,11 @@ let
           "opencv"
           "openexr"
           "openimageio"
-          "openmesh"
           "osl"
           "ospray"
           "patchelf"
           "plief"
           "png"
-          "poissonrecon"
           "proj"
           "pugixml"
           "pystring"
@@ -113,7 +109,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "brlcad";
-  version = "7.42.2";
+  version = "7.44.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -122,70 +118,82 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "BRL-CAD";
     repo = "brlcad";
     tag = "rel-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    hash = "sha256-smsCbUWlAfO9xyT8Bz/vLRkTJuehF9xANrP8bT//t18=";
+    hash = "sha256-ehfjrff2mjaW0s0G8I7pNXpRXdnsOcPwRTXewNijAZo=";
   };
 
   prePatch = ''
     # clone bext src so we can patch it
+    # (copy hidden files too, e.g. .gitmodules, which the dependency-graph target needs)
     mkdir -p build/bext
-    cp -r --no-preserve=mode ${bext}/* build/bext/
+    cp -r --no-preserve=mode ${bext}/. build/bext/
   '';
 
   patches = [
-    # make libgcv work with modern lemon
-    (fetchpatch {
-      url = "https://github.com/BRL-CAD/brlcad/commit/0dbd82a10040edc45754242ab36ed130a0259fb8.patch";
-      hash = "sha256-N54FnF69PgeRUDZk/i9hoLHoBzb1neYN20KhDyMqvi4=";
-      excludes = [ "CMakeLists.txt" ];
-    })
     # disable internal RPATH manipulation which gets in our way
     ./disable-rpath-manipulation.patch
+
     # make <PACKAGE>_ROOT respect our cmakeFlags settings instead of being hardwired to CMAKE_BINARY_DIR
     ./fix-findpackage-root.patch
+
+    # only reset a dependency's cached find_package results when the third-party
+    # state actually changed, so externally-injected values (e.g. GTE_INCLUDE_DIR)
+    # survive configure instead of being unconditionally cleared
+    ./restore-find-package-reset-guard.patch
+
     # libgcv defines EQUAL macro, which causes gdal to not define STRCASECMP macro
     ./fix-gdal-strcasecmp.patch
-    # only call set_target_properties on perm-test when testing is enabled
-    # https://github.com/BRL-CAD/brlcad/pull/235
-    ./fix-perm-test-cmake.patch
+
     # fix typo in GeometryIO.tcl which causes model exports to fail
     # https://github.com/BRL-CAD/brlcad/pull/234
     ./fix-export.patch
   ];
 
-  postPatch = ''
+  postPatch =
     # disable all bext projects by default
-    substituteInPlace build/bext/CMakeLists.txt \
-      --replace-fail "add_project" "#add_project"
-
+    ''
+      substituteInPlace build/bext/CMakeLists.txt \
+        --replace-fail "add_project" "#add_project"
+    ''
     # enable bext projects we actually need:
     # * itcl: needs v3
     # * itk: needs v3
     # * iwidgets, tkhtml, tktable: missing in nixpkgs
     # * manifold: needs v2
+    # * mmesh: required by librt, missing in nixpkgs
     # * opennurbs: many vendored patches
-    # * osmesa, perplex, regex, utahrle: specialized vendored libraries
+    # * osmesa, perplex, regex: specialized vendored libraries
+    # * poissonrecon: provides SPSR headers to brlcad via the bext noinstall dir
     # * patch, strclear: required internally
-    # * assetimport, lemon, re2c, tcl, tk, zlib: transitive dependency, not actually built
-    substituteInPlace build/bext/CMakeLists.txt \
-      --replace-fail "#add_project(patch)" "add_project(patch)"
-    for name in itcl itk iwidgets tkhtml tktable manifold opennurbs osmesa perplex regex utahrle strclear zlib assetimport lemon re2c tcl tk; do
+    # * assetimport, clipper2, lemon, re2c, tcl, tk, zlib: transitive dependency, not actually built
+    + ''
       substituteInPlace build/bext/CMakeLists.txt \
-        --replace-fail "#add_project($name " "add_project($name "
-    done
+        --replace-fail \
+          "#add_project(patch)" \
+          "add_project(patch)"
 
+      for name in itcl itk iwidgets tkhtml tktable manifold mmesh opennurbs osmesa perplex regex poissonrecon strclear clipper2 zlib assetimport lemon re2c tcl tk; do
+        substituteInPlace build/bext/CMakeLists.txt \
+          --replace-fail \
+            "#add_project($name " \
+            "add_project($name "
+      done
+    ''
     # inject TCL_ROOT into bext projects
-    sed -i '1i set(TCL_ROOT "${tcl};${tk}")' \
-      build/bext/CMake/FindTCL.cmake \
-      build/bext/itcl/addfiles/FindTCL.cmake \
-      build/bext/itk/addfiles/FindTCL.cmake \
-      build/bext/tktable/tktable/CMake/FindTCL.cmake \
-      build/bext/tkhtml/tkhtml/CMake/FindTCL.cmake
-  ''
-  + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+    + ''
+      sed -i '1i set(TCL_ROOT "${tcl};${tk}")' \
+        build/bext/CMake/FindTCL.cmake \
+        build/bext/itcl/addfiles/FindTCL.cmake \
+        build/bext/itk/addfiles/FindTCL.cmake \
+        build/bext/tktable/tktable/CMake/FindTCL.cmake \
+        build/bext/tkhtml/tkhtml/CMake/FindTCL.cmake
+    ''
     # remove a failing test
-    substituteInPlace src/libbu/tests/CMakeLists.txt \
-      --replace-fail "brlcad_add_test(NAME bu_color_to_rgb_floats_1 COMMAND bu_test color 4 192,78,214)" ""
-  '';
+    + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+      substituteInPlace src/libbu/tests/CMakeLists.txt \
+        --replace-fail \
+          "brlcad_add_test(NAME bu_color_to_rgb_floats_1 COMMAND bu_test test_color 4 192,78,214)" \
+          ""
+    '';
 
   nativeBuildInputs = [
     cmake
@@ -229,6 +237,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BRLCAD_ENABLE_STRICT" false)
     (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
     (lib.cmakeBool "BRLCAD_ENABLE_QT" enableQt)
+    # static-library link-closure validation tests fail to link (libbn's static
+    # target does not pull in its libbu dependency); we only ship the shared libs
+    (lib.cmakeBool "BRLCAD_VALIDATE_STATIC_LINKS" false)
     (lib.cmakeFeature "GTE_INCLUDE_DIR" "${gtmathematics}/include/gtmathematics")
     (lib.cmakeFeature "LMDB_LIBRARY" "${lmdb.out}/lib/liblmdb${stdenv.hostPlatform.extensions.sharedLibrary}")
     (lib.cmakeFeature "LMDB_INCLUDE_DIR" "${lmdb.dev}/include")
@@ -249,7 +260,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-Wno-error=template-id-cdtor"
     ];
     CFLAGS = toString [
-      # itk, tkhtml, tktable, utahrle
+      # itk, tkhtml, tktable
       "-Wno-incompatible-pointer-types"
       "-std=gnu17"
     ];
@@ -258,6 +269,8 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     gzip
     which
+    # bu_dir test writes into HOME/cache/config, which must be writable
+    writableTmpDirAsHomeHook
   ];
 
   doCheck = true;
diff --git a/pkgs/by-name/br/brlcad/restore-find-package-reset-guard.patch b/pkgs/by-name/br/brlcad/restore-find-package-reset-guard.patch
new file mode 100644
index 000000000000..8e151dfeab8c
--- /dev/null
+++ b/pkgs/by-name/br/brlcad/restore-find-package-reset-guard.patch
@@ -0,0 +1,13 @@
+diff --git a/misc/CMake/BRLCAD_ExternalDeps.cmake b/misc/CMake/BRLCAD_ExternalDeps.cmake
+--- a/misc/CMake/BRLCAD_ExternalDeps.cmake
++++ b/misc/CMake/BRLCAD_ExternalDeps.cmake
+@@ -1069,6 +1069,9 @@ endfunction(brlcad_bext_process)
+ # Not all packages will define all of these, but it shouldn't matter -
+ # an unset of an unused variable shouldn't be harmful
+ function(find_package_reset pname trigger_var)
++  if(NOT ${trigger_var})
++    return()
++  endif(NOT ${trigger_var})
+   unset(${pname}_DIR CACHE)
+   unset(${pname}_CONFIG CACHE)
+   unset(${pname}_DEFINITIONS CACHE)
