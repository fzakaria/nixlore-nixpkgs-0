From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] wangle: 2026.01.19.00 -> 2026.03.16.00
Date: Thu, 12 Mar 2026 15:29:11 +0000
Message-ID: <499286.patch.03f43b46b0a1@nixpkgs.nixlore.dev>
In-Reply-To: <499286@nixpkgs.nixlore.dev>
References: <499286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499286/commits/03f43b46b0a1745437714f852dab2cd55f1d2ac6
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wangle/glog-0.7.patch | 30 ---------------------------
 pkgs/by-name/wa/wangle/package.nix    | 11 +++++-----
 2 files changed, 6 insertions(+), 35 deletions(-)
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
index 1e24c31536b7..62aed7752cb4 100644
--- a/pkgs/by-name/wa/wangle/package.nix
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wangle";
-  version = "2026.01.19.00";
+  version = "2026.03.16.00";
 
   outputs = [
     "out"
@@ -35,12 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "wangle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tGq6jbBPotuBK1PuRRGvdNb208glzlt7dehjIY+4nvk=";
+    hash = "sha256-uP4If0+m3K8S2TqkTY/HdhOYaHLQsmDuja2IhCbdVA8=";
   };
 
-  patches = [
-    ./glog-0.7.patch
-  ];
+  # the filter for non-public directories collides with nix build directory
+  postPatch = ''
+    substituteInPlace wangle/CMakeLists.txt --replace-fail 'list(FILTER WANGLE_HEADERS EXCLUDE REGEX "/build/")' ""
+  '';
 
   nativeBuildInputs = [
     cmake
