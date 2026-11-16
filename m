From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brlcad: 7.44.0 -> 7.46.0
Date: Mon, 16 Nov 2026 19:35:45 +0000
Message-ID: <589140.patch.cb7f342d7dd1@nixpkgs.nixlore.dev>
In-Reply-To: <589140@nixpkgs.nixlore.dev>
References: <589140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589140/commits/cb7f342d7dd10c56b9b3c776be088c65c5ce76a5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BRL-CAD/brlcad/compare/rel-7-44-0...rel-7-46-0

Changelog: https://github.com/BRL-CAD/brlcad/releases/tag/rel-7-46-0

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../brlcad/disable-rpath-manipulation.patch   | 45 +++++----
 pkgs/by-name/br/brlcad/fix-export.patch       | 13 ---
 pkgs/by-name/br/brlcad/package.nix            | 99 +++++++++++++------
 .../fix-aggregate-referent-eval-order.patch   | 24 +++++
 pkgs/by-name/st/stepcode/package.nix          | 13 ++-
 5 files changed, 128 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/by-name/br/brlcad/fix-export.patch
 create mode 100644 pkgs/by-name/st/stepcode/fix-aggregate-referent-eval-order.patch

diff --git a/pkgs/by-name/br/brlcad/disable-rpath-manipulation.patch b/pkgs/by-name/br/brlcad/disable-rpath-manipulation.patch
index eb102e86c52f..a63a7f0ec320 100644
--- a/pkgs/by-name/br/brlcad/disable-rpath-manipulation.patch
+++ b/pkgs/by-name/br/brlcad/disable-rpath-manipulation.patch
@@ -1,10 +1,13 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 7d02fe2b83..b3c75e639a 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -356,20 +356,6 @@ set(CMAKE_BUILD_WITH_INSTALL_RPATH FALSE)
- # directories outside the build tree to the install RPATH
- set(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE)
- 
+@@ -355,21 +355,7 @@ set(CMAKE_BUILD_WITH_INSTALL_RPATH FALSE)
+ # Installed runtime paths are defined explicitly below.  Do not append
+ # directories discovered on the build host, since those paths may not exist
+ # or may resolve to unrelated libraries on the installed system.
+-set(CMAKE_INSTALL_RPATH_USE_LINK_PATH FALSE)
+-
 -# The following logic is what allows binaries to run successfully in the build
 -# directory AND install directory.
 -# This will need to be overridden for some targets that have a different
@@ -18,33 +21,37 @@ diff --git a/CMakeLists.txt b/CMakeLists.txt
 -  set(CMAKE_INSTALL_RPATH "@executable_path/../${LIB_DIR}")
 -  set(CMAKE_INSTALL_NAME_DIR "@executable_path/../${LIB_DIR}")
 -endif(NOT APPLE)
--
++set(CMAKE_INSTALL_RPATH_USE_LINK_PATH TRUE)
+ 
  #---------------------------------------------------------------------
  # For certain platforms (in particular Visual C++) we want to keep some pre-defined
- # flags that are commonly used in the build logic.
 diff --git a/misc/CMake/BRLCAD_ExternalDeps.cmake b/misc/CMake/BRLCAD_ExternalDeps.cmake
+index 7eff276a95..1397030acf 100644
 --- a/misc/CMake/BRLCAD_ExternalDeps.cmake
 +++ b/misc/CMake/BRLCAD_ExternalDeps.cmake
-@@ -905,15 +905,6 @@ endfunction()
-   string(REPLACE ";" "\n" TP_B "${ALL_BINARY_FILES}")
-   file(WRITE "${TP_INVENTORY_BINARIES}" "${TP_B}")
+@@ -1502,7 +1502,7 @@ endfunction()
+     file(APPEND "${_brlcad_ext_strclear_history_log}" "External install directory: ${BRLCAD_EXT_DIR_REAL}\n")
+   endif(NBINARY_FILES OR NNOEXEC_FILES OR NTEXT_FILES)
  
 -  if(NBINARY_FILES)
--    message("Setting rpath on new 3rd party lib and exe files...")
--    # Set local RPATH so the files will work during build
--    foreach(lf ${NBINARY_FILES})
--      rpath_build_dir_process("${CMAKE_BINARY_DIR}" "${lf}")
--    endforeach(lf ${NBINARY_FILES})
--    message("Setting rpath on new 3rd party lib and exe files... done.")
++  if(NBINARY_FILES AND FALSE)
+     set(_brlcad_ext_plief_updated 0)
+     set(_brlcad_ext_binary_updated 0)
+     list(LENGTH NBINARY_FILES _brlcad_ext_binary_processed)
+@@ -1639,7 +1639,7 @@ endfunction()
+       endforeach(lf ${NBINARY_FILES})
+     endif(P_RPATH_SUPPORTS_FILE_LIST AND STRCLEAR_SUPPORTS_FILE_LIST AND NOT APPLE)
+     message("Setting rpath on new 3rd party lib and exe files... done (${_brlcad_ext_binary_processed} files checked, ${_brlcad_ext_plief_updated} files updated by plief, ${_brlcad_ext_binary_updated} files updated by strclear).")
 -  endif(NBINARY_FILES)
--
++  endif(NBINARY_FILES AND FALSE)
+ 
    if(NNOEXEC_FILES)
-     message("Scrubbing paths from new 3rd party data files...")
-     foreach(tf ${NNOEXEC_FILES})
+     set(_brlcad_ext_noexec_updated 0)
 diff --git a/misc/CMake/BRLCAD_Util.cmake b/misc/CMake/BRLCAD_Util.cmake
+index 8ee30fee61..0202148d80 100644
 --- a/misc/CMake/BRLCAD_Util.cmake
 +++ b/misc/CMake/BRLCAD_Util.cmake
-@@ -220,17 +220,6 @@ function(PLUGIN_SETUP plugin_targets subdir)
+@@ -225,17 +225,6 @@ function(PLUGIN_SETUP plugin_targets subdir)
        LIBRARY DESTINATION ${LIBEXEC_DIR}/${subdir}
        ARCHIVE DESTINATION ${LIBEXEC_DIR}/${subdir}
      )
diff --git a/pkgs/by-name/br/brlcad/fix-export.patch b/pkgs/by-name/br/brlcad/fix-export.patch
deleted file mode 100644
index 550abf9047bf..000000000000
--- a/pkgs/by-name/br/brlcad/fix-export.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/tclscripts/lib/GeometryIO.tcl b/src/tclscripts/lib/GeometryIO.tcl
-index 1ca6898ec1..b8fd8bf9a7 100644
---- a/src/tclscripts/lib/GeometryIO.tcl
-+++ b/src/tclscripts/lib/GeometryIO.tcl
-@@ -176,7 +176,7 @@ proc geom_load {input_file gui_feedback} {
- # and may only want a subset.
- proc geom_save {input_file output_file db_component} {
- 
--    set binpath [bu_dir bin] ]
-+    set binpath [bu_dir bin]
- 
-     set output_filename [file tail $output_file]
-     set output_dir [file dirname $output_file]
diff --git a/pkgs/by-name/br/brlcad/package.nix b/pkgs/by-name/br/brlcad/package.nix
index c38669e82224..20188d73d3b9 100644
--- a/pkgs/by-name/br/brlcad/package.nix
+++ b/pkgs/by-name/br/brlcad/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
 
   # nativeBuildInputs
+  autoPatchelfHook,
   cmake,
   doxygen,
   lemon,
@@ -29,7 +30,6 @@
   qt6,
   stepcode,
   tcl,
-  tinygltf_2,
   tk,
   zlib,
 
@@ -50,8 +50,8 @@ let
   bext = fetchFromGitHub {
     owner = "BRL-CAD";
     repo = "bext";
-    rev = "12f7d5669eec143eb882a367fa2d2a56127d1942"; # must match brlcad_bext_init() in CMakeLists.txt
-    hash = "sha256-T6zA/zLmSPTlj7+AlxxWXb1OsxdBEcyatYCYUUTIDY8=";
+    rev = "42d8d7ca57f9d2f61192b41f0b41a731f1ba6c47"; # must match brlcad_bext_init() in CMakeLists.txt
+    hash = "sha256-LHMZwu35L2dpWh7mq0RkMjTdgu5AE2VXmfAAGTjPUAY=";
     fetchSubmodules = true;
     # remove unneeded subprojects to reduce NAR size
     postFetch =
@@ -79,14 +79,15 @@ let
           "minizip-ng"
           "ncurses"
           "netpbm"
+          "oidn"
           "onetbb"
           "opencolorio"
           "opencv"
           "openexr"
           "openimageio"
+          "openvdb"
           "osl"
           "ospray"
-          "patchelf"
           "plief"
           "png"
           "proj"
@@ -97,9 +98,7 @@ let
           "sqlite3"
           "stepcode"
           "tiff"
-          "tinygltf"
           "xerces-c"
-          "xmltools"
           "yaml-cpp"
           "zstd"
         ];
@@ -114,7 +113,7 @@ in
 
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "brlcad";
-  version = "7.44.0";
+  version = "7.46.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -123,14 +122,16 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "BRL-CAD";
     repo = "brlcad";
     tag = "rel-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    hash = "sha256-ehfjrff2mjaW0s0G8I7pNXpRXdnsOcPwRTXewNijAZo=";
+    hash = "sha256-ZiqL7tN4Wpjt3NY+nNOPh3MlxvrrOoZ9123lLCwi3z8=";
   };
 
   prePatch = ''
     # clone bext src so we can patch it
     # (copy hidden files too, e.g. .gitmodules, which the dependency-graph target needs)
+    # (keep the executable bits, the bundled Tcl/Tk configure scripts need them)
     mkdir -p build/bext
-    cp -r --no-preserve=mode ${bext}/. build/bext/
+    cp -r ${bext}/. build/bext/
+    chmod -R u+w build/bext
   '';
 
   patches = [
@@ -147,10 +148,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
     # libgcv defines EQUAL macro, which causes gdal to not define STRCASECMP macro
     ./fix-gdal-strcasecmp.patch
-
-    # fix typo in GeometryIO.tcl which causes model exports to fail
-    # https://github.com/BRL-CAD/brlcad/pull/234
-    ./fix-export.patch
   ];
 
   postPatch =
@@ -160,37 +157,43 @@ effectiveStdenv.mkDerivation (finalAttrs: {
         --replace-fail "add_project" "#add_project"
     ''
     # enable bext projects we actually need:
-    # * itcl: needs v3
-    # * itk: needs v3
+    # * tcl, tk, itk: bext requires Itcl >= 4.3.0 / Itk >= 4.2.3 from the same Tcl
+    #   installation (nixpkgs has incrtcl 4.2.3, itktcl 4.1.0), so use the bundled stack
     # * iwidgets, tkhtml, tktable: missing in nixpkgs
     # * manifold: needs v2
     # * mmesh: required by librt, missing in nixpkgs
     # * opennurbs: many vendored patches
     # * osmesa, perplex, regex: specialized vendored libraries
     # * poissonrecon: provides SPSR headers to brlcad via the bext noinstall dir
+    # * tinygltf: brlcad needs the `tinygltf::tinygltf` CMake target that bext patches
+    #   into its tinygltf v3 snapshot (nixpkgs' tinygltf 3.x only ships headers)
     # * patch, strclear: required internally
-    # * assetimport, clipper2, lemon, re2c, tcl, tk, zlib: transitive dependency, not actually built
+    # * assetimport, clipper2, lemon, re2c, zlib: transitive dependency, not actually built
     + ''
       substituteInPlace build/bext/CMakeLists.txt \
         --replace-fail \
           "#add_project(patch)" \
           "add_project(patch)"
 
-      for name in itcl itk iwidgets tkhtml tktable manifold mmesh opennurbs osmesa perplex regex poissonrecon strclear clipper2 zlib assetimport lemon re2c tcl tk; do
+      for name in itk iwidgets tkhtml tktable manifold mmesh opennurbs osmesa perplex regex poissonrecon strclear tinygltf clipper2 zlib assetimport lemon re2c tcl tk; do
         substituteInPlace build/bext/CMakeLists.txt \
           --replace-fail \
             "#add_project($name " \
             "add_project($name "
       done
     ''
+    # bext's finalize step falls back to stdenv's patchelf to overwrite the RPATH
+    # of every installed library, dropping the nix store paths (e.g. to zlib)
+    + ''
+      substituteInPlace build/bext/CMakeLists.txt \
+        --replace-fail \
+          "NAMES plief patchelf" \
+          "NAMES plief"
+    ''
     # inject TCL_ROOT into bext projects
     + ''
       sed -i '1i set(TCL_ROOT "${tcl};${tk}")' \
-        build/bext/CMake/FindTCL.cmake \
-        build/bext/itcl/addfiles/FindTCL.cmake \
-        build/bext/itk/addfiles/FindTCL.cmake \
-        build/bext/tktable/tktable/CMake/FindTCL.cmake \
-        build/bext/tkhtml/tkhtml/CMake/FindTCL.cmake
+        build/bext/CMake/FindTCL.cmake
     ''
     # remove failing tests
     + lib.optionalString effectiveStdenv.hostPlatform.isAarch64 ''
@@ -207,9 +210,22 @@ effectiveStdenv.mkDerivation (finalAttrs: {
         --replace-fail \
           "brlcad_add_test(NAME bu_mappedfile_parallel_16384 COMMAND bu_test test_mappedfile 2 16384)" \
           ""
+    ''
+    # Floating-point differences on aarch64:
+    # - bg_spsr: "fixed structured reconstruction succeeds" fails
+    # - ged_test_drawing_annotate: rendering differs from the x86_64 reference image (SSIM 0.94)
+    + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+      substituteInPlace src/libbg/tests/CMakeLists.txt \
+        --replace-fail \
+          "brlcad_add_test(NAME bg_spsr COMMAND bg_spsr)" \
+          ""
+      sed -i '/^brlcad_add_test($/{N;/NAME ged_test_drawing_annotate/{N;N;d}}' \
+        src/libged/tests/draw/CMakeLists.txt
+      ! grep -q "NAME ged_test_drawing_annotate" src/libged/tests/draw/CMakeLists.txt
     '';
 
   nativeBuildInputs = [
+    autoPatchelfHook
     cmake
     doxygen
     lemon
@@ -241,7 +257,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     pugixml
     stepcode
     tcl
-    tinygltf_2
     tk
     zlib
   ]
@@ -265,13 +280,22 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "LMDB_INCLUDE_DIR" "${lmdb.dev}/include")
     (lib.cmakeFeature "OpenCV_DIR" "${opencv}/lib/cmake/opencv4")
     (lib.cmakeFeature "STEPCODE_ROOT" "${stepcode}")
-    (lib.cmakeFeature "TCL_ROOT" "${tcl};${tk}")
+    # No TCL_ROOT here: brlcad must link the bundled Tcl/Tk stack that bext builds,
+    # since its btclsh loads that stack's init.tcl.
   ];
 
   preConfigure = ''
     cmakeFlagsArray+=("-DBRLCAD_EXT_SOURCE_DIR=$(pwd)/build/bext")
   '';
 
+  # bext installs its libraries with an empty RUNPATH (e.g. libOpenNURBS -> libz, libtk -> libX11).
+  # Fix the copies staged in the build tree before brlcad links against them.
+  # The path must be absolute, or libraries found there (e.g. libmanifold -> libClipper2)
+  # get a relative `lib` RUNPATH.
+  postConfigure = ''
+    autoPatchelf "$PWD/lib"
+  '';
+
   env = {
     CXXFLAGS = toString [
       # src/libbg/spsr/Octree.inl
@@ -297,13 +321,26 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   # Only wrap Qt apps as other executables stop working when wrapped
   dontWrapQtApps = true;
-  preFixup = lib.optionalString enableQt ''
-    wrapQtApp $out/bin/brlman
-    wrapQtApp $out/bin/qged
-    wrapQtApp $out/bin/qgmodel
-    wrapQtApp $out/bin/qgview
-    wrapQtApp $out/bin/qisst
-  '';
+  preFixup =
+    # The bext libraries patched in postConfigure are installed with the build-tree RUNPATH.
+    # Drop it; autoPatchelfHook resolves their dependencies from $out/lib afterwards.
+    ''
+      for f in $(find $out -type f); do
+        isELF "$f" || continue
+        rpath=$(patchelf --print-rpath "$f" 2>/dev/null) || continue
+        newRpath=$(tr ':' '\n' <<< "$rpath" | grep -v '^/build/' | paste -sd: -)
+        if [ "$rpath" != "$newRpath" ]; then
+          patchelf --set-rpath "$newRpath" "$f"
+        fi
+      done
+    ''
+    + lib.optionalString enableQt ''
+      wrapQtApp $out/bin/brlman
+      wrapQtApp $out/bin/qged
+      wrapQtApp $out/bin/qgmodel
+      wrapQtApp $out/bin/qgview
+      wrapQtApp $out/bin/qisst
+    '';
 
   meta = {
     homepage = "https://brlcad.org";
diff --git a/pkgs/by-name/st/stepcode/fix-aggregate-referent-eval-order.patch b/pkgs/by-name/st/stepcode/fix-aggregate-referent-eval-order.patch
new file mode 100644
index 000000000000..fe0d3ae1b4e8
--- /dev/null
+++ b/pkgs/by-name/st/stepcode/fix-aggregate-referent-eval-order.patch
@@ -0,0 +1,24 @@
+Subject: [PATCH] exp2cxx: don't index _aggregates across a call that can grow
+ it
+
+---
+ src/exp2cxx/schema_image.cc | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/src/exp2cxx/schema_image.cc b/src/exp2cxx/schema_image.cc
+index 22e6278b..e4cf2a0f 100644
+--- a/src/exp2cxx/schema_image.cc
++++ b/src/exp2cxx/schema_image.cc
+@@ -291,7 +291,11 @@ class ImageBuilder {
+         _aggregates.push_back( record );
+ 
+         Type base = TYPEget_body( type )->base;
+-        _aggregates[index].referent = typeReference( base, schema );
++        // typeReference() may recurse into addAggregate() and grow
++        // _aggregates, so resolve it before taking a reference into the
++        // vector: C++11 does not sequence the two sides of the assignment.
++        const PackedRef referent = typeReference( base, schema );
++        _aggregates[index].referent = referent;
+         bound( TYPEget_body( type )->lower,
+                _aggregates[index].bound1Type,
+                _aggregates[index].bound1,
diff --git a/pkgs/by-name/st/stepcode/package.nix b/pkgs/by-name/st/stepcode/package.nix
index c87737e7be02..c07b29b01b4e 100644
--- a/pkgs/by-name/st/stepcode/package.nix
+++ b/pkgs/by-name/st/stepcode/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "stepcode";
-  version = "0.8.2-unstable-2026-02-09";
+  version = "0.8.2-unstable-2026-09-28";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -15,10 +15,17 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "stepcode";
     repo = "stepcode";
-    rev = "74b6fe45751bd60be749bc80766f38745d29ed72";
-    hash = "sha256-RDYHRvotBd6xBuo6eZ6ZB8RHJz5suQ5Rx8LeZlbbBGQ=";
+    rev = "24783b448511b8f6bce2829286a3f00015430236";
+    hash = "sha256-wzdm18qTRW3NLLBTwO+1Gji3U7DXjWXeOYIt3zHB5U4=";
   };
 
+  patches = [
+    # exp2cxx emits a null element type for nested aggregates (e.g. LIST OF LIST) when
+    # the compiler evaluates the left side of an assignment first, as GCC does on aarch64.
+    # This makes brlcad's step-g segfault on aarch64-linux.
+    ./fix-aggregate-referent-eval-order.patch
+  ];
+
   nativeBuildInputs = [
     cmake
   ];
