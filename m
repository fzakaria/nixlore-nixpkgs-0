From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ceph: Move patches to patches/ dir
Date: Sun, 26 Oct 2025 14:46:15 +0000
Message-ID: <455889.patch.87eb8ddc8913@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889/commits/87eb8ddc8913d6dfdec3f893a6d8c68de6e1c65c
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/boost-1.85.patch         | 69 -------------------
 .../by-name/ce/ceph/boost-1.86-PyModule.patch | 20 ------
 pkgs/by-name/ce/ceph/package.nix              |  4 +-
 pkgs/by-name/ce/ceph/patches/boost-1.85.patch | 69 +++++++++++++++++++
 .../ce/ceph/patches/boost-1.86-PyModule.patch | 20 ++++++
 5 files changed, 91 insertions(+), 91 deletions(-)
 delete mode 100644 pkgs/by-name/ce/ceph/boost-1.85.patch
 delete mode 100644 pkgs/by-name/ce/ceph/boost-1.86-PyModule.patch
 create mode 100644 pkgs/by-name/ce/ceph/patches/boost-1.85.patch
 create mode 100644 pkgs/by-name/ce/ceph/patches/boost-1.86-PyModule.patch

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
diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
index e2b1d67d4759..e3ff5a54a958 100644
--- a/pkgs/by-name/ce/ceph/package.nix
+++ b/pkgs/by-name/ce/ceph/package.nix
@@ -385,7 +385,7 @@ stdenv.mkDerivation {
   inherit src version;
 
   patches = [
-    ./boost-1.85.patch
+    ./patches/boost-1.85.patch
 
     (fetchpatch2 {
       name = "ceph-boost-1.86-uuid.patch";
@@ -397,7 +397,7 @@ stdenv.mkDerivation {
     # * <https://github.com/boostorg/python/issues/394>
     # * <https://aur.archlinux.org/cgit/aur.git/commit/?h=ceph&id=8c5cc7d8deec002f7596b6d0860859a0a718f12b>
     # * <https://github.com/ceph/ceph/pull/60999>
-    ./boost-1.86-PyModule.patch
+    ./patches/boost-1.86-PyModule.patch
 
     (fetchpatch2 {
       name = "ceph-cmake-4.patch";
diff --git a/pkgs/by-name/ce/ceph/patches/boost-1.85.patch b/pkgs/by-name/ce/ceph/patches/boost-1.85.patch
new file mode 100644
index 000000000000..575bc94acc5f
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/patches/boost-1.85.patch
@@ -0,0 +1,69 @@
+Backported from <https://github.com/ceph/ceph/commit/857eedbe6c9ed80ed0625bd0aa27b1a1e85f8d59>.
+
+Original author: Adam Emerson <aemerson@redhat.com>
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index bbd63a6a006..bbd7c737feb 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -666,7 +666,7 @@ option(WITH_SYSTEM_BOOST "require and build with system Boost" OFF)
+ # Boost::thread depends on Boost::atomic, so list it explicitly.
+ set(BOOST_COMPONENTS
+   atomic chrono thread system regex random program_options date_time
+-  iostreams context coroutine)
++  iostreams context coroutine url)
+ set(BOOST_HEADER_COMPONENTS container)
+ 
+ if(WITH_MGR)
+diff --git a/src/mds/BoostUrlImpl.cc b/src/mds/BoostUrlImpl.cc
+deleted file mode 100644
+index 479f4c6d75d..00000000000
+--- a/src/mds/BoostUrlImpl.cc
++++ /dev/null
+@@ -1,8 +0,0 @@
+-/*
+- * https://www.boost.org/doc/libs/1_82_0/libs/url/doc/html/url/overview.html#url.overview.requirements
+- *
+- * To use the library as header-only; that is, to eliminate the requirement 
+- * to link a program to a static or dynamic Boost.URL library, 
+- * simply place the following line in exactly one source file in your project.
+- */
+-#include <boost/url/src.hpp>
+diff --git a/src/mds/CMakeLists.txt b/src/mds/CMakeLists.txt
+index 0c6c31a3c51..5c98db76e4d 100644
+--- a/src/mds/CMakeLists.txt
++++ b/src/mds/CMakeLists.txt
+@@ -45,12 +45,12 @@ set(mds_srcs
+   QuiesceDbManager.cc
+   QuiesceAgent.cc
+   MDSRankQuiesce.cc
+-  BoostUrlImpl.cc
+   ${CMAKE_SOURCE_DIR}/src/common/TrackedOp.cc
+   ${CMAKE_SOURCE_DIR}/src/common/MemoryModel.cc
+   ${CMAKE_SOURCE_DIR}/src/osdc/Journaler.cc
+   ${CMAKE_SOURCE_DIR}/src/mgr/MDSPerfMetricTypes.cc)
+ add_library(mds STATIC ${mds_srcs})
+ target_link_libraries(mds PRIVATE
++  Boost::url
+   heap_profiler cpu_profiler osdc ${LUA_LIBRARIES})
+ target_include_directories(mds PRIVATE "${LUA_INCLUDE_DIR}")
+diff --git a/src/test/mds/CMakeLists.txt b/src/test/mds/CMakeLists.txt
+index f80abe75083..18ebb648e68 100644
+--- a/src/test/mds/CMakeLists.txt
++++ b/src/test/mds/CMakeLists.txt
+@@ -18,11 +18,10 @@ target_link_libraries(unittest_mds_sessionfilter mds osdc ceph-common global ${B
+ add_executable(unittest_mds_quiesce_db
+   TestQuiesceDb.cc
+   ../../../src/mds/QuiesceDbManager.cc
+-  ../../../src/mds/BoostUrlImpl.cc
+   $<TARGET_OBJECTS:unit-main>
+ )
+ add_ceph_unittest(unittest_mds_quiesce_db)
+-target_link_libraries(unittest_mds_quiesce_db ceph-common global)
++target_link_libraries(unittest_mds_quiesce_db ceph-common global Boost::url)
+ 
+ # unittest_mds_quiesce_agent
+ add_executable(unittest_mds_quiesce_agent
+-- 
+2.47.0
+
diff --git a/pkgs/by-name/ce/ceph/patches/boost-1.86-PyModule.patch b/pkgs/by-name/ce/ceph/patches/boost-1.86-PyModule.patch
new file mode 100644
index 000000000000..631844081d4a
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/patches/boost-1.86-PyModule.patch
@@ -0,0 +1,20 @@
+Excerpted from <https://aur.archlinux.org/cgit/aur.git/commit/?h=ceph&id=8c5cc7d8deec002f7596b6d0860859a0a718f12b>.
+
+Original author: Bazaah <github@luxolus.com>
+
+diff --git a/src/mgr/PyModule.cc b/src/mgr/PyModule.cc
+index 084cf3ffc1e..010a1177a88 100644
+--- a/src/mgr/PyModule.cc
++++ b/src/mgr/PyModule.cc
+@@ -36,6 +36,11 @@ std::string PyModule::mgr_store_prefix = "mgr/";
+ 
+ // Courtesy of http://stackoverflow.com/questions/1418015/how-to-get-python-exception-text
+ #define BOOST_BIND_GLOBAL_PLACEHOLDERS
++// Fix instances of "'BOOST_PP_ITERATION_02' was not declared in this scope; did you mean 'BOOST_PP_ITERATION_05'"
++// and related macro error bullshit that spans 300 lines of errors
++//
++// Apparently you can't include boost/python stuff _and_ have this header defined
++#undef BOOST_MPL_CFG_NO_PREPROCESSED_HEADERS
+ // Boost apparently can't be bothered to fix its own usage of its own
+ // deprecated features.
+ #include <boost/python/extract.hpp>
