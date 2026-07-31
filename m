From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] edencommon: 2026.01.19.00 -> 2026.07.27.00
Date: Fri, 31 Jul 2026 20:51:06 +0000
Message-ID: <547897.patch.678dd7b14946@nixpkgs.nixlore.dev>
In-Reply-To: <547897@nixpkgs.nixlore.dev>
References: <547897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547897/commits/678dd7b1494662da9172772c07ff1acf63523877
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookexperimental/edencommon/compare/v2026.01.19.00...v2026.07.27.00
---
 pkgs/by-name/ed/edencommon/glog-0.7.patch     | 27 -------------------
 .../increase-test-discovery-timeout.patch     | 20 --------------
 pkgs/by-name/ed/edencommon/package.nix        | 17 +++++-------
 3 files changed, 7 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/ed/edencommon/glog-0.7.patch
 delete mode 100644 pkgs/by-name/ed/edencommon/increase-test-discovery-timeout.patch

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
diff --git a/pkgs/by-name/ed/edencommon/increase-test-discovery-timeout.patch b/pkgs/by-name/ed/edencommon/increase-test-discovery-timeout.patch
deleted file mode 100644
index a79efe36d2e4..000000000000
--- a/pkgs/by-name/ed/edencommon/increase-test-discovery-timeout.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/eden/common/os/test/CMakeLists.txt b/eden/common/os/test/CMakeLists.txt
-index a9f71443f8..be1423c455 100644
---- a/eden/common/os/test/CMakeLists.txt
-+++ b/eden/common/os/test/CMakeLists.txt
-@@ -18,4 +18,4 @@
-     ${LIBGMOCK_LIBRARIES}
- )
- 
--gtest_discover_tests(os_test)
-+gtest_discover_tests(os_test DISCOVERY_TIMEOUT 25)
-diff --git a/eden/common/utils/test/CMakeLists.txt b/eden/common/utils/test/CMakeLists.txt
-index 0cac73e569..ff08ecccb8 100644
---- a/eden/common/utils/test/CMakeLists.txt
-+++ b/eden/common/utils/test/CMakeLists.txt
-@@ -34,4 +34,4 @@
-     ${LIBGMOCK_LIBRARIES}
- )
- 
--gtest_discover_tests(utils_test)
-+gtest_discover_tests(utils_test DISCOVERY_TIMEOUT 25)
diff --git a/pkgs/by-name/ed/edencommon/package.nix b/pkgs/by-name/ed/edencommon/package.nix
index 281dcbd89243..7fabc61feba9 100644
--- a/pkgs/by-name/ed/edencommon/package.nix
+++ b/pkgs/by-name/ed/edencommon/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edencommon";
-  version = "2026.01.19.00";
+  version = "2026.07.27.00";
 
   outputs = [
     "out"
@@ -31,17 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookexperimental";
     repo = "edencommon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gTf3NgxCYaIJ4ubkPKrPct4D6IsHnTZRAzrDHoErDNM=";
+    hash = "sha256-RcLdBurFB4Zk479EHeGZHdNKvSMO1M54HDbxHVEFa7Y=";
   };
 
-  patches = [
-    ./glog-0.7.patch
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    # Test discovery timeout is bizarrely flaky on `x86_64-darwin`
-    ./increase-test-discovery-timeout.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
@@ -93,6 +85,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         'find_package(FBThrift CONFIG REQUIRED COMPONENTS cpp2 py)' \
         'find_package(FBThrift CONFIG REQUIRED COMPONENTS cpp2)'
+
+    # this header was missing. this is likely a consequence of fmt v12.2.0
+    # changing the definition of its fmt/core.h header, which is included in
+    # the same file.
+    sed -e '1i #include <string>' -i eden/common/utils/String.h
   '';
 
   passthru.updateScript = nix-update-script { };
