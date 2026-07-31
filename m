From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] fbthrift: 2026.01.19.00 -> 2026.07.27.00
Date: Fri, 31 Jul 2026 20:51:04 +0000
Message-ID: <547897.patch.38a9bc17a93c@nixpkgs.nixlore.dev>
In-Reply-To: <547897@nixpkgs.nixlore.dev>
References: <547897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547897/commits/38a9bc17a93c804c13d7650ed7f7ba3ebf19a3c8
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/fbthrift/compare/v2026.01.19.00...v2026.07.27.00
---
 pkgs/by-name/fb/fbthrift/glog-0.7.patch       | 87 -------------------
 pkgs/by-name/fb/fbthrift/package.nix          | 21 ++---
 .../scrub-build-directory-from-output.patch   | 18 ----
 ...metadata-dependency-type-cpp2-target.patch | 12 +++
 4 files changed, 21 insertions(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/fb/fbthrift/glog-0.7.patch
 create mode 100644 pkgs/by-name/fb/fbthrift/thriftmetadata-dependency-type-cpp2-target.patch

diff --git a/pkgs/by-name/fb/fbthrift/glog-0.7.patch b/pkgs/by-name/fb/fbthrift/glog-0.7.patch
deleted file mode 100644
index 482815161012..000000000000
--- a/pkgs/by-name/fb/fbthrift/glog-0.7.patch
+++ /dev/null
@@ -1,87 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 492bcccd9a..9c907a87a8 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -108,7 +108,7 @@
- # Find required dependencies for thrift/lib
- if (THRIFT_LIB_ONLY OR build_all)
-   find_package(Gflags REQUIRED)
--  find_package(Glog REQUIRED)
-+  find_package(Glog CONFIG REQUIRED)
-   find_package(fizz CONFIG REQUIRED)
-   find_package(wangle CONFIG REQUIRED)
-   find_package(ZLIB REQUIRED)
-@@ -120,7 +120,6 @@
-   find_package(Threads)
-   include_directories(
-     ${LIBGFLAGS_INCLUDE_DIR}
--    ${GLOG_INCLUDE_DIRS}
-     ${OPENSSL_INCLUDE_DIR}
-     ${ZSTD_INCLUDE_DIRS}
-     ${Xxhash_INCLUDE_DIR}
-diff --git a/thrift/example/cpp2/CMakeLists.txt b/thrift/example/cpp2/CMakeLists.txt
-index afa28dad61..318860b3d6 100644
---- a/thrift/example/cpp2/CMakeLists.txt
-+++ b/thrift/example/cpp2/CMakeLists.txt
-@@ -28,7 +28,7 @@
-   thriftcpp2
-   chatroom-cpp2
-   ${LIBGFLAGS_LIBRARY}
--  ${GLOG_LIBRARIES}
-+  glog::glog
- )
- install(
-   TARGETS example_server
-diff --git a/thrift/lib/cpp/CMakeLists.txt b/thrift/lib/cpp/CMakeLists.txt
-index 2c65e1f0a8..1e80060100 100644
---- a/thrift/lib/cpp/CMakeLists.txt
-+++ b/thrift/lib/cpp/CMakeLists.txt
-@@ -43,7 +43,7 @@
-   PUBLIC
-     Folly::folly
-     ${LIBGFLAGS_LIBRARY}
--    ${GLOG_LIBRARIES}
-+    glog::glog
- )
- 
- add_library(
-@@ -121,7 +121,7 @@
-     Boost::boost
-     Folly::folly
-     wangle::wangle
--    ${GLOG_LIBRARIES}
-+    glog::glog
-     ${OPENSSL_LIBRARIES}
- )
- 
-@@ -137,7 +137,7 @@
-     thriftprotocol
-     transport
-     Folly::folly
--    ${GLOG_LIBRARIES}
-+    glog::glog
- )
- 
- set(THRIFT1_HEADER_DIRS
-diff --git a/thrift/lib/cpp2/CMakeLists.txt b/thrift/lib/cpp2/CMakeLists.txt
-index 03216f5d6f..5f31fc0c64 100644
---- a/thrift/lib/cpp2/CMakeLists.txt
-+++ b/thrift/lib/cpp2/CMakeLists.txt
-@@ -75,7 +75,7 @@
-     Folly::folly
-     thriftmetadata
-     thriftprotocol
--    ${GLOG_LIBRARIES}
-+    glog::glog
-     ${LIBGFLAGS_LIBRARY}
- )
- 
-@@ -207,7 +207,7 @@
-     thrift
-     Folly::folly
-     wangle::wangle
--    ${GLOG_LIBRARIES}
-+    glog::glog
-     thrift-core
- )
- 
diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index dc0a5d4aa157..141c170c5ef2 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -3,7 +3,6 @@
   stdenv,
 
   fetchFromGitHub,
-  fetchpatch,
 
   cmake,
   ninja,
@@ -25,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fbthrift";
-  version = "2026.01.19.00";
+  version = "2026.07.27.00";
 
   outputs = [
     # Trying to split this up further into `bin`, `out`, and `dev`
@@ -39,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "fbthrift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jx2jSMeoRBYG7xCWKTzaIpNjrGnbPLiR9vQVO7m3if0=";
+    hash = "sha256-bzi4DRGOQy8HXLQa6roMY3CRqteoJxz2Xo6SsLfOdhY=";
   };
 
   patches = [
@@ -51,7 +50,13 @@ stdenv.mkDerivation (finalAttrs: {
     # incorrect path concatenation.
     ./remove-cmake-install-rpath.patch
 
-    ./glog-0.7.patch
+    # On some machines (potentially those with low parallelism), this build
+    # seems to have a missing dependency and seems to fail with:
+    # "/build/source/build/thrift/lib/thrift/gen-cpp2/any_rep_types.h:12:10:
+    # fatal error: thrift/lib/thrift/gen-cpp2/type_types.h: No such file or
+    # directory"
+    # https://github.com/facebook/fbthrift/pull/709
+    ./thriftmetadata-dependency-type-cpp2-target.patch
   ];
 
   nativeBuildInputs = [
@@ -95,14 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_SHARED_LINKER_FLAGS" "-Wl,-undefined,dynamic_lookup")
   ];
 
-  # Fix a typo introduced by the following commit that causes hundreds
-  # of pointless rebuilds when installing:
-  # <https://github.com/facebook/fbthrift/commit/58038399cefc0c2256ce4ef5444dee37147cbf07>
-  postPatch = ''
-    substituteInPlace ThriftLibrary.cmake \
-      --replace-fail .tcch .tcc
-  '';
-
   # Copied from Homebrew; fixes the following build error:
   #
   #     [ERROR:/nix/var/nix/b/5f3kn8spg6j0z0xlags8va6sq7/source/thrift/lib/thrift/RpcMetadata.thrift:1] unordered_map::at: key not found
diff --git a/pkgs/by-name/fb/fbthrift/scrub-build-directory-from-output.patch b/pkgs/by-name/fb/fbthrift/scrub-build-directory-from-output.patch
index 9fdfc77f2ead..8265b5936d47 100644
--- a/pkgs/by-name/fb/fbthrift/scrub-build-directory-from-output.patch
+++ b/pkgs/by-name/fb/fbthrift/scrub-build-directory-from-output.patch
@@ -1,21 +1,3 @@
-diff --git a/thrift/compiler/generate/t_mstch_cpp2_generator.cc b/thrift/compiler/generate/t_mstch_cpp2_generator.cc
-index d232df5158..96d15efbda 100644
---- a/thrift/compiler/generate/t_mstch_cpp2_generator.cc
-+++ b/thrift/compiler/generate/t_mstch_cpp2_generator.cc
-@@ -1116,6 +1116,13 @@
-   mstch::node autogen_path() {
-     std::string path = service_->program()->path();
-     std::replace(path.begin(), path.end(), '\\', '/');
-+    // Ensure output reproducibility for Nix builds.
-+    if (auto nix_build_top = std::getenv("NIX_BUILD_TOP")) {
-+      auto prefix = std::string(nix_build_top) + "/";
-+      if (path.starts_with(prefix)) {
-+        path.replace(0, prefix.length(), "/build/");
-+      }
-+    }
-     return path;
-   }
-   mstch::node cpp_includes() {
 diff --git a/thrift/compiler/generate/t_whisker_generator.cc b/thrift/compiler/generate/t_whisker_generator.cc
 index 99a6ac14af..fa91a05247 100644
 --- a/thrift/compiler/generate/t_whisker_generator.cc
diff --git a/pkgs/by-name/fb/fbthrift/thriftmetadata-dependency-type-cpp2-target.patch b/pkgs/by-name/fb/fbthrift/thriftmetadata-dependency-type-cpp2-target.patch
new file mode 100644
index 000000000000..cecdfcb9079b
--- /dev/null
+++ b/pkgs/by-name/fb/fbthrift/thriftmetadata-dependency-type-cpp2-target.patch
@@ -0,0 +1,12 @@
+diff --git a/thrift/lib/cpp2/CMakeLists.txt b/thrift/lib/cpp2/CMakeLists.txt
+index dc4dd4e13f..66c50d0f60 100644
+--- a/thrift/lib/cpp2/CMakeLists.txt
++++ b/thrift/lib/cpp2/CMakeLists.txt
+@@ -102,6 +102,7 @@
+   any_rep-cpp2-target
+   protocol-cpp2-target
+   protocol_detail-cpp2-target
++  type-cpp2-target
+   type_id-cpp2-target
+   type_system-cpp2-target
+   schema-cpp2-target
