From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] wangle: 2026.01.19.00 -> 2026.07.27.00
Date: Fri, 31 Jul 2026 20:51:03 +0000
Message-ID: <547897.patch.836e0f22135b@nixpkgs.nixlore.dev>
In-Reply-To: <547897@nixpkgs.nixlore.dev>
References: <547897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547897/commits/836e0f22135b0f57f47561d66e6c2473e4e08712
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/wangle/compare/v2026.01.19.00...v2026.07.27.00
---
 pkgs/by-name/wa/wangle/glog-0.7.patch | 30 ---------------------------
 pkgs/by-name/wa/wangle/package.nix    |  8 ++-----
 2 files changed, 2 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/wa/wangle/glog-0.7.patch

diff --git a/pkgs/by-name/wa/wangle/glog-0.7.patch b/pkgs/by-name/wa/wangle/glog-0.7.patch
deleted file mode 100644
index c80c13d8f78f..000000000000
--- a/pkgs/by-name/wa/wangle/glog-0.7.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/wangle/CMakeLists.txt b/wangle/CMakeLists.txt
-index 041e73c2b1..2804ad72cf 100644
---- a/wangle/CMakeLists.txt
-+++ b/wangle/CMakeLists.txt
-@@ -66,7 +66,7 @@
- find_package(fizz CONFIG REQUIRED)
- find_package(fmt CONFIG REQUIRED)
- find_package(OpenSSL REQUIRED)
--find_package(Glog REQUIRED)
-+find_package(Glog CONFIG REQUIRED)
- find_package(gflags CONFIG QUIET)
- if (gflags_FOUND)
-   message(STATUS "Found gflags from package config")
-@@ -162,7 +162,6 @@
-     ${FOLLY_INCLUDE_DIR}
-     ${Boost_INCLUDE_DIRS}
-     ${OPENSSL_INCLUDE_DIR}
--    ${GLOG_INCLUDE_DIRS}
-     ${GFLAGS_INCLUDE_DIRS}
-     ${LIBEVENT_INCLUDE_DIR}
-     ${DOUBLE_CONVERSION_INCLUDE_DIR}
-@@ -172,7 +171,7 @@
-   ${FIZZ_LIBRARIES}
-   ${Boost_LIBRARIES}
-   ${OPENSSL_LIBRARIES}
--  ${GLOG_LIBRARIES}
-+  glog::glog
-   ${GFLAGS_LIBRARIES}
-   ${LIBEVENT_LIB}
-   ${DOUBLE_CONVERSION_LIBRARY}
diff --git a/pkgs/by-name/wa/wangle/package.nix b/pkgs/by-name/wa/wangle/package.nix
index 1e24c31536b7..0312fbb9a0c1 100644
--- a/pkgs/by-name/wa/wangle/package.nix
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wangle";
-  version = "2026.01.19.00";
+  version = "2026.07.27.00";
 
   outputs = [
     "out"
@@ -35,13 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "wangle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tGq6jbBPotuBK1PuRRGvdNb208glzlt7dehjIY+4nvk=";
+    hash = "sha256-BGl1LGaYRmYdG4h98HhAT7X4tXEMjlzh27nGLCY/B1c=";
   };
 
-  patches = [
-    ./glog-0.7.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
