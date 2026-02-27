From: "Chase Dillard" <c.dillard@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ceph: add optional build flags
Date: Fri, 27 Feb 2026 17:56:00 +0000
Message-ID: <494887.patch.dfc3659173a3@nixpkgs.nixlore.dev>
In-Reply-To: <494887@nixpkgs.nixlore.dev>
References: <494887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494887/commits/dfc3659173a3e66705157ed0904546d2d0bff07d
X-GitHub-Login: Risa-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/boost-1.85.patch         | 69 ----------------
 .../by-name/ce/ceph/boost-1.86-PyModule.patch | 20 -----
 pkgs/by-name/ce/ceph/ndctl.patch              | 52 ++++++++++++
 pkgs/by-name/ce/ceph/package.nix              | 80 +++++++++++++------
 pkgs/by-name/li/libndctl/package.nix          |  5 --
 5 files changed, 109 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/ce/ceph/boost-1.85.patch
 delete mode 100644 pkgs/by-name/ce/ceph/boost-1.86-PyModule.patch
 create mode 100644 pkgs/by-name/ce/ceph/ndctl.patch

diff --git a/pkgs/by-name/ce/ceph/boost-1.85.patch b/pkgs/by-name/ce/ceph/boost-1.85.patch
deleted file mode 100644
index 575bc94acc5f..000000000000
--- a/pkgs/by-name/ce/ceph/boost-1.85.patch
+++ /dev/null
@@ -1,69 +0,0 @@
-Backported from <https://github.com/ceph/ceph/commit/857eedbe6c9ed80ed0625bd0aa27b1a1e85f8d59>.
-
-Original author: Adam Emerson <aemerson@redhat.com>
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index bbd63a6a006..bbd7c737feb 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -666,7 +666,7 @@ option(WITH_SYSTEM_BOOST "require and build with system Boost" OFF)
- # Boost::thread depends on Boost::atomic, so list it explicitly.
- set(BOOST_COMPONENTS
-   atomic chrono thread system regex random program_options date_time
--  iostreams context coroutine)
-+  iostreams context coroutine url)
- set(BOOST_HEADER_COMPONENTS container)
- 
- if(WITH_MGR)
-diff --git a/src/mds/BoostUrlImpl.cc b/src/mds/BoostUrlImpl.cc
-deleted file mode 100644
-index 479f4c6d75d..00000000000
---- a/src/mds/BoostUrlImpl.cc
-+++ /dev/null
-@@ -1,8 +0,0 @@
--/*
-- * https://www.boost.org/doc/libs/1_82_0/libs/url/doc/html/url/overview.html#url.overview.requirements
-- *
-- * To use the library as header-only; that is, to eliminate the requirement 
-- * to link a program to a static or dynamic Boost.URL library, 
-- * simply place the following line in exactly one source file in your project.
-- */
--#include <boost/url/src.hpp>
-diff --git a/src/mds/CMakeLists.txt b/src/mds/CMakeLists.txt
-index 0c6c31a3c51..5c98db76e4d 100644
---- a/src/mds/CMakeLists.txt
-+++ b/src/mds/CMakeLists.txt
-@@ -45,12 +45,12 @@ set(mds_srcs
-   QuiesceDbManager.cc
-   QuiesceAgent.cc
-   MDSRankQuiesce.cc
--  BoostUrlImpl.cc
-   ${CMAKE_SOURCE_DIR}/src/common/TrackedOp.cc
-   ${CMAKE_SOURCE_DIR}/src/common/MemoryModel.cc
-   ${CMAKE_SOURCE_DIR}/src/osdc/Journaler.cc
-   ${CMAKE_SOURCE_DIR}/src/mgr/MDSPerfMetricTypes.cc)
- add_library(mds STATIC ${mds_srcs})
- target_link_libraries(mds PRIVATE
-+  Boost::url
-   heap_profiler cpu_profiler osdc ${LUA_LIBRARIES})
- target_include_directories(mds PRIVATE "${LUA_INCLUDE_DIR}")
-diff --git a/src/test/mds/CMakeLists.txt b/src/test/mds/CMakeLists.txt
-index f80abe75083..18ebb648e68 100644
---- a/src/test/mds/CMakeLists.txt
-+++ b/src/test/mds/CMakeLists.txt
-@@ -18,11 +18,10 @@ target_link_libraries(unittest_mds_sessionfilter mds osdc ceph-common global ${B
- add_executable(unittest_mds_quiesce_db
-   TestQuiesceDb.cc
-   ../../../src/mds/QuiesceDbManager.cc
--  ../../../src/mds/BoostUrlImpl.cc
-   $<TARGET_OBJECTS:unit-main>
- )
- add_ceph_unittest(unittest_mds_quiesce_db)
--target_link_libraries(unittest_mds_quiesce_db ceph-common global)
-+target_link_libraries(unittest_mds_quiesce_db ceph-common global Boost::url)
- 
- # unittest_mds_quiesce_agent
- add_executable(unittest_mds_quiesce_agent
--- 
-2.47.0
-
diff --git a/pkgs/by-name/ce/ceph/boost-1.86-PyModule.patch b/pkgs/by-name/ce/ceph/boost-1.86-PyModule.patch
deleted file mode 100644
index 631844081d4a..000000000000
--- a/pkgs/by-name/ce/ceph/boost-1.86-PyModule.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-Excerpted from <https://aur.archlinux.org/cgit/aur.git/commit/?h=ceph&id=8c5cc7d8deec002f7596b6d0860859a0a718f12b>.
-
-Original author: Bazaah <github@luxolus.com>
-
-diff --git a/src/mgr/PyModule.cc b/src/mgr/PyModule.cc
-index 084cf3ffc1e..010a1177a88 100644
---- a/src/mgr/PyModule.cc
-+++ b/src/mgr/PyModule.cc
-@@ -36,6 +36,11 @@ std::string PyModule::mgr_store_prefix = "mgr/";
- 
- // Courtesy of http://stackoverflow.com/questions/1418015/how-to-get-python-exception-text
- #define BOOST_BIND_GLOBAL_PLACEHOLDERS
-+// Fix instances of "'BOOST_PP_ITERATION_02' was not declared in this scope; did you mean 'BOOST_PP_ITERATION_05'"
-+// and related macro error bullshit that spans 300 lines of errors
-+//
-+// Apparently you can't include boost/python stuff _and_ have this header defined
-+#undef BOOST_MPL_CFG_NO_PREPROCESSED_HEADERS
- // Boost apparently can't be bothered to fix its own usage of its own
- // deprecated features.
- #include <boost/python/extract.hpp>
diff --git a/pkgs/by-name/ce/ceph/ndctl.patch b/pkgs/by-name/ce/ceph/ndctl.patch
new file mode 100644
index 000000000000..9c0835db9c17
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/ndctl.patch
@@ -0,0 +1,52 @@
+diff --git a/src/pmdk/src/libpmem2/badblocks_ndctl.c b/src/pmdk/src/libpmem2/badblocks_ndctl.c
+index 76f724c12..b4da3b8ba 100644
+--- a/src/pmdk/src/libpmem2/badblocks_ndctl.c
++++ b/src/pmdk/src/libpmem2/badblocks_ndctl.c
+@@ -16,7 +16,7 @@
+ #include <sys/sysmacros.h>
+ #include <fcntl.h>
+ #include <ndctl/libndctl.h>
+-#include <ndctl/libdaxctl.h>
++#include <daxctl/libdaxctl.h>
+ 
+ #include "libpmem2.h"
+ #include "pmem2_utils.h"
+diff --git a/src/pmdk/src/libpmem2/region_namespace_ndctl.c b/src/pmdk/src/libpmem2/region_namespace_ndctl.c
+index 1383796a9..e31185984 100644
+--- a/src/pmdk/src/libpmem2/region_namespace_ndctl.c
++++ b/src/pmdk/src/libpmem2/region_namespace_ndctl.c
+@@ -6,7 +6,7 @@
+  */
+ 
+ #include <ndctl/libndctl.h>
+-#include <ndctl/libdaxctl.h>
++#include <daxctl/libdaxctl.h>
+ #include <sys/sysmacros.h>
+ #include <fcntl.h>
+ 
+diff --git a/src/pmdk/src/libpmem2/usc_ndctl.c b/src/pmdk/src/libpmem2/usc_ndctl.c
+index be63e879b..c58032a83 100644
+--- a/src/pmdk/src/libpmem2/usc_ndctl.c
++++ b/src/pmdk/src/libpmem2/usc_ndctl.c
+@@ -5,7 +5,7 @@
+  * usc_ndctl.c -- pmem2 usc function for platforms using ndctl
+  */
+ #include <ndctl/libndctl.h>
+-#include <ndctl/libdaxctl.h>
++#include <daxctl/libdaxctl.h>
+ #include <sys/types.h>
+ #include <sys/sysmacros.h>
+ #include <fcntl.h>
+diff --git a/src/pmdk/src/tools/daxio/daxio.c b/src/pmdk/src/tools/daxio/daxio.c
+index 66cd0b7ae..7f2c89d48 100644
+--- a/src/pmdk/src/tools/daxio/daxio.c
++++ b/src/pmdk/src/tools/daxio/daxio.c
+@@ -21,7 +21,7 @@
+ #include <string.h>
+ 
+ #include <ndctl/libndctl.h>
+-#include <ndctl/libdaxctl.h>
++#include <daxctl/libdaxctl.h>
+ #include <libpmem.h>
+ 
+ #include "util.h"
diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
index b4b76550f3e5..8ae6e0c3d964 100644
--- a/pkgs/by-name/ce/ceph/package.nix
+++ b/pkgs/by-name/ce/ceph/package.nix
@@ -5,7 +5,6 @@
   fetchurl,
   fetchFromGitHub,
   fetchPypi,
-  fetchpatch2,
   callPackage,
 
   # Build time
@@ -20,9 +19,10 @@
   # https://github.com/NixOS/nixpkgs/pull/281858#issuecomment-1899648638
   fmt_9,
   git,
-  # gnutls,
+  gnutls,
+  thrift,
   libtool,
-  # lksctp-tools,
+  lksctp-tools,
   makeWrapper,
   nasm,
   pkg-config,
@@ -84,7 +84,7 @@
   sqlite,
   utf8proc,
   xfsprogs,
-  # yaml-cpp,
+  yaml-cpp,
   zlib,
   zstd,
 
@@ -122,6 +122,20 @@
   libxfs ? null,
   liburing ? null,
   zfs ? null,
+  showOptions ? false,
+  withGrafana ? false,
+  withOcf ? false,
+  withRbdRwl ? false,
+  withRbdMirror ? false,
+  withRbdSsdCache ? false,
+  withBluestorePmem ? false,
+  withBlkin ? false,
+  withCrimson ? false,
+  withGssapi ? false,
+  withSpdk ? false,
+  withDpdk ? false,
+  withJaeger ? false,
+  withRadosgwArrowFlight ? false,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
@@ -220,7 +234,6 @@ let
 
       propagatedBuildInputs = [
         pyyaml
-        libndctl.dev
       ];
 
       nativeCheckInputs = [
@@ -384,6 +397,24 @@ let
     url = "https://download.ceph.com/tarballs/ceph-${version}.tar.gz";
     hash = "sha256-jeBk1pgx7zJzOVOfIzx47IJ/o1HEDO2amRbwtBdMZoU=";
   };
+
+  checkFlag = x: if x then "ON" else "OFF";
+
+  optionalBuildInputs = lib.concatLists [
+    (lib.optionals withBluestorePmem [
+      libndctl.dev
+    ])
+
+    (lib.optionals withCrimson [
+      yaml-cpp
+      gnutls
+      lksctp-tools
+    ])
+
+    (lib.optionals withJaeger [
+      thrift
+    ])
+  ];
 in
 stdenv.mkDerivation {
   pname = "ceph";
@@ -411,14 +442,10 @@ stdenv.mkDerivation {
 
   buildInputs =
     cryptoLibsMap.${cryptoStr}
+    ++ lib.lists.unique optionalBuildInputs
     ++ [
       ceph-arrow-cpp
-      # gnutls
       babeltrace
-      libndctl.dev
-      libndctl
-      # lksctp-tools
-      # yaml-cpp
       boost'
       bzip2
       # Adding `ceph-python-env` here adds the env's `site-packages` to `PYTHONPATH` during the build.
@@ -484,6 +511,10 @@ stdenv.mkDerivation {
     "${placeholder "out"}/${ceph-python-env.sitePackages}"
   ];
 
+  patches = [
+    ./ndctl.patch
+  ];
+
   # * `unset AS` because otherwise the Ceph CMake build errors with
   #       configure: error: No modern nasm or yasm found as required. Nasm should be v2.11.01 or later (v2.13 for AVX512) and yasm should be 1.2.0 or later.
   #   because the code at
@@ -524,19 +555,21 @@ stdenv.mkDerivation {
   cmakeFlags = [
     "-DCMAKE_INSTALL_DATADIR=${placeholder "lib"}/lib"
     "-DWITH_CEPHFS_SHELL:BOOL=ON"
-    "-DWITH_GRAFANA:BOOL=ON"
-    "-DWITH_OCF:BOOL=ON"
-    "-DWITH_RBD_RWL:BOOL=ON"
-    # "-DWITH_RADOSGW_ARROW_FLIGHT:BOOL=ON"
-    "-DWITH_RBD_MIRROR:BOOL=ON"
-    "-DWITH_RBD_SSD_CACHE:BOOL=ON"
-    "-DWITH_BLUESTORE_PMEM:BOOL=ON"
-    "-DWITH_SYSTEMD:BOOL=${if withSystemd then "ON" else "OFF"}"
-    # "-DWITH_DPDK:BOOL=ON" # non-functioning
-    # "-DWITH_CRIMSON:BOOL=ON"
-    "-LH"
+    "-DWITH_GRAFANA:BOOL=${checkFlag withGrafana}"
+    "-DWITH_OCF:BOOL=${checkFlag withOcf}"
+    "-DWITH_RBD_RWL:BOOL=${checkFlag withRbdRwl}"
+    "-DWITH_RBD_MIRROR:BOOL=${checkFlag withRbdMirror}"
+    "-DWITH_RBD_SSD_CACHE:BOOL=${checkFlag withRbdSsdCache}"
+    "-DWITH_BLUESTORE_PMEM:BOOL=${checkFlag withBluestorePmem}"
+    "-DWITH_CRIMSON:BOOL=${checkFlag withCrimson}"
+    "-DWITH_GSSAPI:BOOL=${checkFlag withGssapi}"
+    "-DWITH_SPDK:BOOL=${checkFlag withSpdk}" # broken
+    "-DWITH_DPDK:BOOL=${checkFlag withDpdk}" # broken
+    "-DWITH_RADOSGW_ARROW_FLIGHT:BOOL=${checkFlag withRadosgwArrowFlight}" # broken
+    "-DWITH_BLKIN:BOOL=${checkFlag withBlkin}" # broken
+    "-DWITH_SYSTEMD:BOOL=${checkFlag withSystemd}"
     "-DSYSTEMD_SYSTEM_UNIT_DIR=${placeholder "out"}/lib/systemd/system"
-    # `WITH_JAEGER` requires `thrift` as a depenedncy (fine), but the build fails with:
+    # `WITH_JAEGER` requires `thrift` as a dependency (fine), but the build fails with:
     #     CMake Error at src/opentelemetry-cpp-stamp/opentelemetry-cpp-build-Release.cmake:49 (message):
     #     Command failed: 2
     #
@@ -554,7 +587,7 @@ stdenv.mkDerivation {
     # But the relevant code is already removed in `open-telemetry` 1.10: https://github.com/open-telemetry/opentelemetry-cpp/pull/2031
     # So it's probably not worth trying to fix that for this Ceph version,
     # and instead just disable Ceph's Jaeger support.
-    "-DWITH_JAEGER:BOOL=OFF"
+    "-DWITH_JAEGER:BOOL=${checkFlag withJaeger}"
     "-DWITH_TESTS:BOOL=OFF"
 
     # Use our own libraries, where possible
@@ -574,6 +607,7 @@ stdenv.mkDerivation {
     # WITH_XFS has been set default ON from Ceph 16, keeping it optional in nixpkgs for now
     "-DWITH_XFS=${if optLibxfs != null then "ON" else "OFF"}"
   ]
+  ++ lib.optional showOptions "-LH"
   ++ lib.optional stdenv.hostPlatform.isLinux "-DWITH_SYSTEM_LIBURING=ON";
 
   preBuild =
diff --git a/pkgs/by-name/li/libndctl/package.nix b/pkgs/by-name/li/libndctl/package.nix
index 6329822566c5..8c5d570d810a 100644
--- a/pkgs/by-name/li/libndctl/package.nix
+++ b/pkgs/by-name/li/libndctl/package.nix
@@ -67,11 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "iniparserdir" "${iniparser}")
   ];
 
-  postInstall = ''
-    ln -s $dev/include/daxctl/* $dev/include/ndctl/
-    ln -s $dev/include/cxl/* $dev/include/ndctl/
-  '';
-
   postPatch = ''
     patchShebangs test
 
