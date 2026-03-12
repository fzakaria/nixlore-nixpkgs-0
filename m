From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] edencommon: 2026.01.19.00 -> 2026.03.16.00
Date: Thu, 12 Mar 2026 15:29:14 +0000
Message-ID: <499286.patch.42e40d06c5db@nixpkgs.nixlore.dev>
In-Reply-To: <499286@nixpkgs.nixlore.dev>
References: <499286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499286/commits/42e40d06c5db58b50a70516cc2ce3c9008fa0fc8
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edencommon/glog-0.7.patch | 27 -----------------------
 pkgs/by-name/ed/edencommon/package.nix    | 15 +++++--------
 2 files changed, 6 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/ed/edencommon/glog-0.7.patch

diff --git a/pkgs/by-name/ed/edencommon/glog-0.7.patch b/pkgs/by-name/ed/edencommon/glog-0.7.patch
deleted file mode 100644
index 1c9431c58c86..000000000000
--- a/pkgs/by-name/ed/edencommon/glog-0.7.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 8d7b3454df..2ce7b5af1a 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -50,8 +50,7 @@
-   "${CMAKE_CURRENT_SOURCE_DIR}/build/fbcode_builder/CMake"
-   ${CMAKE_MODULE_PATH})
- 
--find_package(Glog MODULE REQUIRED)
--include_directories(${GLOG_INCLUDE_DIR})
-+find_package(Glog CONFIG REQUIRED)
- 
- find_package(Gflags REQUIRED)
- include_directories(${GFLAGS_INCLUDE_DIR})
-diff --git a/eden/common/testharness/CMakeLists.txt b/eden/common/testharness/CMakeLists.txt
-index bef7421906..f35067efa9 100644
---- a/eden/common/testharness/CMakeLists.txt
-+++ b/eden/common/testharness/CMakeLists.txt
-@@ -19,7 +19,7 @@
-     ${BOOST_LIBRARIES}
-     Folly::folly_test_util
-     ${LIBGMOCK_LIBRARIES}
--    ${GLOG_LIBRARY}
-+    glog::glog
- )
- 
- target_include_directories(
diff --git a/pkgs/by-name/ed/edencommon/package.nix b/pkgs/by-name/ed/edencommon/package.nix
index 281dcbd89243..47de5d417786 100644
--- a/pkgs/by-name/ed/edencommon/package.nix
+++ b/pkgs/by-name/ed/edencommon/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edencommon";
-  version = "2026.01.19.00";
+  version = "2026.03.16.00";
 
   outputs = [
     "out"
@@ -31,16 +31,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookexperimental";
     repo = "edencommon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gTf3NgxCYaIJ4ubkPKrPct4D6IsHnTZRAzrDHoErDNM=";
+    hash = "sha256-FJ3GUoJMusrPeHtZEaULwVghBCOi8kJPeHSW+xGSLJI=";
   };
 
-  patches = [
-    ./glog-0.7.patch
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # Test discovery timeout is bizarrely flaky on `x86_64-darwin`
-    ./increase-test-discovery-timeout.patch
-  ];
+  # Test discovery timeout is bizarrely flaky on `x86_64-darwin`
+  patches = lib.optional (
+    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
+  ) ./increase-test-discovery-timeout.patch;
 
   nativeBuildInputs = [
     cmake
