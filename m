From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] treewide: tbb_2022 -> onetbb
Date: Sun, 14 Sep 2025 19:06:13 +0000
Message-ID: <442977.patch.42bd6a126f26@nixpkgs.nixlore.dev>
In-Reply-To: <442977@nixpkgs.nixlore.dev>
References: <442977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442977/commits/42bd6a126f26dc242bb5fb1c904d657a2c875584
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix      |  7 +++----
 pkgs/by-name/au/autotier/package.nix                 |  4 ++--
 pkgs/by-name/ba/bambu-studio/package.nix             |  4 ++--
 pkgs/by-name/ba/basalt-monado/package.nix            |  4 ++--
 pkgs/by-name/bl/blender/package.nix                  | 12 +++++-------
 pkgs/by-name/ca/cabinpkg/package.nix                 |  4 ++--
 pkgs/by-name/ka/kaminpar/package.nix                 |  4 ++--
 pkgs/by-name/li/libblake3/package.nix                |  4 ++--
 pkgs/by-name/li/libloot/package.nix                  |  4 ++--
 pkgs/by-name/ma/manifold/package.nix                 |  5 ++---
 pkgs/by-name/mo/mold/package.nix                     |  4 ++--
 pkgs/by-name/na/naja/package.nix                     |  4 ++--
 pkgs/by-name/op/openscad-unstable/package.nix        |  4 ++--
 pkgs/by-name/op/openvino/package.nix                 |  4 ++--
 pkgs/by-name/or/orca-slicer/package.nix              |  4 ++--
 pkgs/by-name/os/osrm-backend/package.nix             |  7 ++-----
 pkgs/by-name/pa/papilo/package.nix                   |  6 +++---
 pkgs/by-name/pd/pdf4qt/package.nix                   |  4 ++--
 pkgs/by-name/ro/root/package.nix                     |  4 ++--
 pkgs/by-name/sa/salmon/package.nix                   |  4 ++--
 pkgs/by-name/sc/scipopt-papilo/package.nix           |  4 ++--
 pkgs/by-name/sc/scipopt-scip/package.nix             |  4 ++--
 pkgs/by-name/su/supercell-wx/package.nix             |  4 ++--
 pkgs/by-name/ti/tiledb/package.nix                   |  7 +++----
 pkgs/by-name/to/todds/package.nix                    |  4 ++--
 pkgs/by-name/ue/ueberzugpp/package.nix               |  4 ++--
 pkgs/development/libraries/cctag/default.nix         |  4 ++--
 pkgs/development/python-modules/freud/default.nix    |  4 ++--
 .../python-modules/manifold3d/default.nix            |  4 ++--
 pkgs/development/python-modules/scipp/default.nix    |  4 ++--
 pkgs/top-level/all-packages.nix                      |  4 +---
 pkgs/top-level/python-packages.nix                   |  4 +---
 32 files changed, 68 insertions(+), 80 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index dd149014ae99..50909800875a 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -27,7 +27,7 @@
   opencascade-occt_7_6_1,
   openvdb,
   qhull,
-  tbb_2022,
+  onetbb,
   wxGTK32,
   xorg,
   libbgcode,
@@ -54,7 +54,6 @@ let
       hash = "sha256-WNdAYu66ggpSYJ8Kt57yEA4mSTv+Rvzj9Rm1q765HpY=";
     };
   });
-  openvdb_tbb_2022 = openvdb.override { tbb = tbb_2022; };
   wxGTK-override' = if wxGTK-override == null then wxGTK32 else wxGTK-override;
   opencascade-override' =
     if opencascade-override == null then opencascade-occt_7_6_1 else opencascade-override;
@@ -122,9 +121,9 @@ stdenv.mkDerivation (finalAttrs: {
     nanosvg-fltk
     nlopt
     opencascade-override'
-    openvdb_tbb_2022
+    openvdb
     qhull
-    tbb_2022
+    onetbb
     wxGTK-override'
     xorg.libX11
     libbgcode
diff --git a/pkgs/by-name/au/autotier/package.nix b/pkgs/by-name/au/autotier/package.nix
index ffd7a0679cd9..9da9946f4271 100644
--- a/pkgs/by-name/au/autotier/package.nix
+++ b/pkgs/by-name/au/autotier/package.nix
@@ -8,7 +8,7 @@
   boost,
   fuse3,
   lib45d,
-  tbb_2022,
+  onetbb,
   liburing,
   installShellFiles,
 }:
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     fuse3
     lib45d
-    tbb_2022
+    onetbb
     liburing
   ];
 
diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index 4efb631789db..d0fc44e3c8d8 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -34,7 +34,7 @@
   opencv,
   pcre,
   systemd,
-  tbb_2022,
+  onetbb,
   webkitgtk_4_1,
   wxGTK31,
   xorg,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     opencascade-occt_7_6
     openvdb
     pcre
-    tbb_2022
+    onetbb
     webkitgtk_4_1
     wxGTK'
     xorg.libX11
diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
index 3a1acbf76abc..7abb156858fa 100644
--- a/pkgs/by-name/ba/basalt-monado/package.nix
+++ b/pkgs/by-name/ba/basalt-monado/package.nix
@@ -20,7 +20,7 @@
   opencv,
   pkg-config,
   stdenv,
-  tbb,
+  onetbb,
   xorg,
   cudaPackages,
   enableCuda ? config.cudaSupport,
@@ -58,7 +58,7 @@ stdenv.mkDerivation {
     lz4
     magic-enum
     opencv.cxxdev
-    tbb
+    onetbb
     xorg.libX11
   ]
   ++ lib.optionals enableCuda [
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index bc02d8848575..dc4f903ade7f 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -74,7 +74,7 @@
   spaceNavSupport ? stdenv.hostPlatform.isLinux,
   sse2neon,
   stdenv,
-  tbb_2022,
+  onetbb,
   vulkan-headers,
   vulkan-loader,
   wayland,
@@ -112,8 +112,6 @@ let
     tag = "v8.0.0";
     hash = "sha256-SXkXZHzQH8JOkXypjjxNvT/lUlWZkCuhh6hNCHE7FkY=";
   };
-
-  tbb = tbb_2022;
 in
 
 stdenv'.mkDerivation (finalAttrs: {
@@ -262,20 +260,20 @@ stdenv'.mkDerivation (finalAttrs: {
     openexr
     openimageio
     openjpeg
-    (openpgl.override { inherit tbb; })
+    openpgl
     (opensubdiv.override { inherit cudaSupport; })
-    (openvdb.override { inherit tbb; })
+    openvdb
     potrace
     pugixml
     python3
     python3Packages.materialx
-    tbb
+    onetbb
     zlib
     zstd
   ]
   ++ lib.optional embreeSupport embree
   ++ lib.optional hipSupport rocmPackages.clr
-  ++ lib.optional openImageDenoiseSupport (openimagedenoise.override { inherit cudaSupport tbb; })
+  ++ lib.optional openImageDenoiseSupport (openimagedenoise.override { inherit cudaSupport; })
   ++ (
     if (!stdenv.hostPlatform.isDarwin) then
       [
diff --git a/pkgs/by-name/ca/cabinpkg/package.nix b/pkgs/by-name/ca/cabinpkg/package.nix
index d8144db6aa42..2672addf2fff 100644
--- a/pkgs/by-name/ca/cabinpkg/package.nix
+++ b/pkgs/by-name/ca/cabinpkg/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  tbb_2022,
+  onetbb,
   libgit2,
   curl,
   fmt,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libgit2
     fmt
-    tbb_2022
+    onetbb
     nlohmann_json
     curl
   ];
diff --git a/pkgs/by-name/ka/kaminpar/package.nix b/pkgs/by-name/ka/kaminpar/package.nix
index 9b9cfac2a474..b93eea19c8db 100644
--- a/pkgs/by-name/ka/kaminpar/package.nix
+++ b/pkgs/by-name/ka/kaminpar/package.nix
@@ -7,7 +7,7 @@
   numactl,
   mpi,
   sparsehash,
-  tbb_2022,
+  onetbb,
   gtest,
   mpiCheckPhaseHook,
 }:
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [
     mpi
     sparsehash
-    tbb_2022
+    onetbb
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
index ada016a4383e..e9aa97718628 100644
--- a/pkgs/by-name/li/libblake3/package.nix
+++ b/pkgs/by-name/li/libblake3/package.nix
@@ -4,7 +4,7 @@
   cmake,
   fetchFromGitHub,
   fetchpatch,
-  tbb_2022,
+  onetbb,
 
   useTBB ? true,
 }:
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
 
   propagatedBuildInputs = lib.optionals useTBB [
-    tbb_2022
+    onetbb
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/li/libloot/package.nix b/pkgs/by-name/li/libloot/package.nix
index 75d6d2a2a974..8b3f32765824 100644
--- a/pkgs/by-name/li/libloot/package.nix
+++ b/pkgs/by-name/li/libloot/package.nix
@@ -18,7 +18,7 @@
   gtest,
   icu,
   spdlog,
-  tbb_2022,
+  onetbb,
   yaml-cpp,
 }:
 
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtest
     icu
     spdlog
-    tbb_2022
+    onetbb
 
     finalAttrs.passthru.yaml-cpp # has merge-key support
     finalAttrs.passthru.libloadorder
diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index 10a3dd62ae49..78a0e727b881 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -6,7 +6,7 @@
   clipper2,
   gtest,
   glm,
-  tbb_2022,
+  onetbb,
   python3Packages,
 }:
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtest
     glm
-    tbb_2022
+    onetbb
   ];
 
   propagatedBuildInputs = [ clipper2 ];
@@ -48,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tbb = tbb_2022;
     tests = {
       python = python3Packages.manifold3d;
     };
diff --git a/pkgs/by-name/mo/mold/package.nix b/pkgs/by-name/mo/mold/package.nix
index ebba33550537..19d73b4ac2f2 100644
--- a/pkgs/by-name/mo/mold/package.nix
+++ b/pkgs/by-name/mo/mold/package.nix
@@ -7,7 +7,7 @@
   cmake,
   mimalloc,
   ninja,
-  tbb_2022,
+  onetbb,
   zlib,
   zstd,
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    tbb_2022
+    onetbb
     zlib
     zstd
   ]
diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
index 9dcf95e28752..b804f38bec7f 100644
--- a/pkgs/by-name/na/naja/package.nix
+++ b/pkgs/by-name/na/naja/package.nix
@@ -11,7 +11,7 @@
   pkg-config,
   python3,
   sphinx,
-  tbb_2022,
+  onetbb,
   buildPackages,
   nix-update-script,
 }:
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     capnproto # cmake modules
     flex # include dir
-    tbb_2022
+    onetbb
     python3
   ];
 
diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 95a5bdc79609..b5d73abc4b0e 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -34,7 +34,7 @@
   mesa,
   mpfr,
   python3,
-  tbb_2022,
+  onetbb,
   wayland,
   wayland-protocols,
   wrapGAppsHook3,
@@ -79,7 +79,7 @@ clangStdenv.mkDerivation rec {
     [
       clipper2
       glm
-      tbb_2022
+      onetbb
       mimalloc
       boost
       cairo
diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index f8225cec2b56..d19e3d72c4aa 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -28,7 +28,7 @@
   protobuf,
   pugixml,
   snappy,
-  tbb_2022,
+  onetbb,
   cudaPackages,
 }:
 
@@ -156,7 +156,7 @@ stdenv.mkDerivation rec {
     opencv
     pugixml
     snappy
-    tbb_2022
+    onetbb
   ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_cudart
diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
index b8c2e79c6b3e..6c6a7d80af1f 100644
--- a/pkgs/by-name/or/orca-slicer/package.nix
+++ b/pkgs/by-name/or/orca-slicer/package.nix
@@ -34,7 +34,7 @@
   opencv,
   pcre,
   systemd,
-  tbb_2022,
+  onetbb,
   webkitgtk_4_1,
   wxGTK31,
   xorg,
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     opencascade-occt_7_6
     openvdb
     pcre
-    tbb_2022
+    onetbb
     webkitgtk_4_1
     wxGTK'
     xorg.libX11
diff --git a/pkgs/by-name/os/osrm-backend/package.nix b/pkgs/by-name/os/osrm-backend/package.nix
index db8e0cba01d8..f3b57201f121 100644
--- a/pkgs/by-name/os/osrm-backend/package.nix
+++ b/pkgs/by-name/os/osrm-backend/package.nix
@@ -10,14 +10,11 @@
   boost,
   lua,
   luabind,
-  tbb_2022,
+  onetbb,
   expat,
   nixosTests,
 }:
 
-let
-  tbb = tbb_2022;
-in
 stdenv.mkDerivation rec {
   pname = "osrm-backend";
   version = "6.0.0";
@@ -41,7 +38,7 @@ stdenv.mkDerivation rec {
     boost
     lua
     luabind
-    tbb
+    onetbb
     expat
   ];
 
diff --git a/pkgs/by-name/pa/papilo/package.nix b/pkgs/by-name/pa/papilo/package.nix
index 1bb3efa814f7..0aac8f0dade3 100644
--- a/pkgs/by-name/pa/papilo/package.nix
+++ b/pkgs/by-name/pa/papilo/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   boost,
-  tbb_2022,
+  onetbb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,10 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     cmake
-    tbb_2022
+    onetbb
   ];
 
-  propagatedBuildInputs = [ tbb_2022 ];
+  propagatedBuildInputs = [ onetbb ];
 
   strictDeps = true;
 
diff --git a/pkgs/by-name/pd/pdf4qt/package.nix b/pkgs/by-name/pd/pdf4qt/package.nix
index 94b114e535bf..62408e84b2c8 100644
--- a/pkgs/by-name/pd/pdf4qt/package.nix
+++ b/pkgs/by-name/pd/pdf4qt/package.nix
@@ -8,7 +8,7 @@
   qt6,
   wrapGAppsHook3,
   openjpeg,
-  tbb_2022,
+  onetbb,
   blend2d,
 }:
 
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtspeech
     lcms
     openjpeg
-    tbb_2022
+    onetbb
     blend2d
   ];
 
diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index ff21f8608b7a..c432784847e3 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -46,7 +46,7 @@
   patchRcPathCsh,
   patchRcPathFish,
   patchRcPathPosix,
-  tbb_2022,
+  onetbb,
   xrootd,
 }:
 
@@ -106,7 +106,7 @@ stdenv.mkDerivation rec {
     patchRcPathPosix
     pcre2
     python3
-    tbb_2022
+    onetbb
     xrootd
     xxHash
     xz
diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
index 8cc252a4ba82..dd728d3d1e10 100644
--- a/pkgs/by-name/sa/salmon/package.nix
+++ b/pkgs/by-name/sa/salmon/package.nix
@@ -13,7 +13,7 @@
   libiconv,
   libstaden-read,
   pkg-config,
-  tbb_2022,
+  onetbb,
   xz,
   zlib,
 }:
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     jemalloc
     libgff
     libstaden-read
-    tbb_2022
+    onetbb
     xz
     zlib
   ]
diff --git a/pkgs/by-name/sc/scipopt-papilo/package.nix b/pkgs/by-name/sc/scipopt-papilo/package.nix
index 71c1daf2189a..ef557c5904e8 100644
--- a/pkgs/by-name/sc/scipopt-papilo/package.nix
+++ b/pkgs/by-name/sc/scipopt-papilo/package.nix
@@ -6,7 +6,7 @@
   boost,
   blas,
   gmp,
-  tbb_2022,
+  onetbb,
   gfortran,
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     gmp
     gfortran
     boost
-    tbb_2022
+    onetbb
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/sc/scipopt-scip/package.nix b/pkgs/by-name/sc/scipopt-scip/package.nix
index 0665343dd089..dd09c6713d75 100644
--- a/pkgs/by-name/sc/scipopt-scip/package.nix
+++ b/pkgs/by-name/sc/scipopt-scip/package.nix
@@ -11,7 +11,7 @@
   scipopt-papilo,
   scipopt-zimpl,
   ipopt,
-  tbb_2022,
+  onetbb,
   boost,
   gfortran,
   criterion,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     gmp
     readline
     zlib
-    tbb_2022
+    onetbb
     boost
     gfortran
     criterion
diff --git a/pkgs/by-name/su/supercell-wx/package.nix b/pkgs/by-name/su/supercell-wx/package.nix
index 2a6c1aa148f6..8bddcb3a20b1 100644
--- a/pkgs/by-name/su/supercell-wx/package.nix
+++ b/pkgs/by-name/su/supercell-wx/package.nix
@@ -24,7 +24,7 @@
   gtest,
   glm,
   qt6,
-  tbb_2022,
+  onetbb,
   tracy,
   replaceVars,
   python3,
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     aws-sdk-cpp
     howard-hinnant-date
     boost
-    tbb_2022
+    onetbb
     glew
     geos
     spdlog
diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
index 84acdafc39b7..1286d54fb83a 100644
--- a/pkgs/by-name/ti/tiledb/package.nix
+++ b/pkgs/by-name/ti/tiledb/package.nix
@@ -9,7 +9,7 @@
   bzip2,
   zstd,
   spdlog,
-  tbb_2022,
+  onetbb,
   openssl,
   boost,
   libpqxx,
@@ -35,7 +35,6 @@ let
     cp -r ${rapidcheck.dev}/* $out
   '';
   catch2 = catch2_3;
-  tbb = tbb_2022;
 in
 stdenv.mkDerivation rec {
   pname = "tiledb";
@@ -100,7 +99,7 @@ stdenv.mkDerivation rec {
     bzip2
     zstd
     spdlog
-    tbb
+    onetbb
     openssl
     boost
     libpqxx
@@ -135,7 +134,7 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    install_name_tool -add_rpath ${tbb}/lib $out/lib/libtiledb.dylib
+    install_name_tool -add_rpath ${onetbb}/lib $out/lib/libtiledb.dylib
   '';
 
   meta = {
diff --git a/pkgs/by-name/to/todds/package.nix b/pkgs/by-name/to/todds/package.nix
index 9712ba56802e..e77fec6f4e25 100644
--- a/pkgs/by-name/to/todds/package.nix
+++ b/pkgs/by-name/to/todds/package.nix
@@ -9,7 +9,7 @@
   fmt,
   hyperscan,
   opencv,
-  tbb_2022,
+  onetbb,
   fetchFromGitHub,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
     hyperscan
     opencv
-    tbb_2022
+    onetbb
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/ue/ueberzugpp/package.nix b/pkgs/by-name/ue/ueberzugpp/package.nix
index 419f16eb7c4d..20e6377951ab 100644
--- a/pkgs/by-name/ue/ueberzugpp/package.nix
+++ b/pkgs/by-name/ue/ueberzugpp/package.nix
@@ -7,7 +7,7 @@
   openssl,
   zeromq,
   cppzmq,
-  tbb_2022,
+  onetbb,
   spdlog,
   libsodium,
   fmt,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     openssl
     zeromq
     cppzmq
-    tbb_2022
+    onetbb
     spdlog
     libsodium
     fmt
diff --git a/pkgs/development/libraries/cctag/default.nix b/pkgs/development/libraries/cctag/default.nix
index 28a8bb3c3dc9..ae88847878cf 100644
--- a/pkgs/development/libraries/cctag/default.nix
+++ b/pkgs/development/libraries/cctag/default.nix
@@ -7,7 +7,7 @@
   boost,
   eigen,
   opencv,
-  tbb,
+  onetbb,
 
   avx2Support ? stdenv.hostPlatform.avx2Support,
 }:
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   ];
 
   propagatedBuildInputs = [
-    tbb
+    onetbb
   ];
 
   buildInputs = [
diff --git a/pkgs/development/python-modules/freud/default.nix b/pkgs/development/python-modules/freud/default.nix
index 3735dab43ff8..c296049807e5 100644
--- a/pkgs/development/python-modules/freud/default.nix
+++ b/pkgs/development/python-modules/freud/default.nix
@@ -13,7 +13,7 @@
   ninja,
 
   # buildInputs
-  tbb_2022,
+  onetbb,
   nanobind,
 
   # dependencies
@@ -65,7 +65,7 @@ buildPythonPackage rec {
   ];
   dontUseCmakeConfigure = true;
   buildInputs = [
-    tbb_2022
+    onetbb
     nanobind
   ];
 
diff --git a/pkgs/development/python-modules/manifold3d/default.nix b/pkgs/development/python-modules/manifold3d/default.nix
index e4f95df9e637..b82afd353695 100644
--- a/pkgs/development/python-modules/manifold3d/default.nix
+++ b/pkgs/development/python-modules/manifold3d/default.nix
@@ -11,7 +11,7 @@
   pkg-config,
   numpy,
   clipper2,
-  tbb,
+  onetbb,
   pytestCheckHook,
   trimesh,
 }:
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [
-    tbb
+    onetbb
     clipper2
   ];
 
diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
index 6c8d28ea2a4f..d307007fd9f0 100644
--- a/pkgs/development/python-modules/scipp/default.nix
+++ b/pkgs/development/python-modules/scipp/default.nix
@@ -22,7 +22,7 @@
   eigen,
   gtest,
   pybind11,
-  tbb_2022,
+  onetbb,
 
   # tests
   pytestCheckHook,
@@ -75,7 +75,7 @@ buildPythonPackage rec {
     gtest
     pybind11
     units-llnl.passthru.top-level
-    tbb_2022
+    onetbb
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67d7e3751a4e..593d7ad77a08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -283,7 +283,6 @@ with pkgs;
   cve = with python3Packages; toPythonApplication cvelib;
 
   basalt-monado = callPackage ../by-name/ba/basalt-monado/package.nix {
-    tbb = tbb_2022;
     cereal = cereal_1_3_2;
     opencv = opencv.override { enableGtk3 = true; };
   };
@@ -5629,7 +5628,7 @@ with pkgs;
 
   swi-prolog-gui = swi-prolog.override { withGui = true; };
 
-  tbb = tbb_2022;
+  tbb = onetbb;
   tbb_2022 = onetbb;
 
   teyjus = callPackage ../development/compilers/teyjus {
@@ -7277,7 +7276,6 @@ with pkgs;
 
   cctag = callPackage ../development/libraries/cctag {
     stdenv = clangStdenv;
-    tbb = tbb_2022;
   };
 
   ceedling = callPackage ../development/tools/ceedling { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0731479650c8..4aed0974783c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8958,9 +8958,7 @@ self: super: with self; {
     callPackage ../development/python-modules/marionette-harness/manifestparser.nix
       { };
 
-  manifold3d = callPackage ../development/python-modules/manifold3d {
-    inherit (pkgs.manifold.passthru) tbb;
-  };
+  manifold3d = callPackage ../development/python-modules/manifold3d { };
 
   manim = callPackage ../development/python-modules/manim { };
 
