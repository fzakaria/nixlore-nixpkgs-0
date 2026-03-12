From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fizz: 2026.01.19.00 -> 2026.03.16.00
Date: Thu, 12 Mar 2026 15:29:09 +0000
Message-ID: <499286.patch.ba9b506a43cd@nixpkgs.nixlore.dev>
In-Reply-To: <499286@nixpkgs.nixlore.dev>
References: <499286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499286/commits/ba9b506a43cdd710416a19b8ead1351c7fe75497
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fizz/glog-0.7.patch | 30 -----------------------------
 pkgs/by-name/fi/fizz/package.nix    | 10 +++++-----
 2 files changed, 5 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/fi/fizz/glog-0.7.patch

diff --git a/pkgs/by-name/fi/fizz/glog-0.7.patch b/pkgs/by-name/fi/fizz/glog-0.7.patch
deleted file mode 100644
index 263cce53baa9..000000000000
--- a/pkgs/by-name/fi/fizz/glog-0.7.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/fizz/CMakeLists.txt b/fizz/CMakeLists.txt
-index c60177c2b9..425326c529 100644
---- a/fizz/CMakeLists.txt
-+++ b/fizz/CMakeLists.txt
-@@ -50,7 +50,7 @@
- find_package(fmt CONFIG REQUIRED)
- 
- find_package(OpenSSL REQUIRED)
--find_package(Glog REQUIRED)
-+find_package(Glog CONFIG REQUIRED)
- find_package(Threads REQUIRED)
- find_package(Zstd REQUIRED)
- if (UNIX AND NOT APPLE)
-@@ -198,7 +198,6 @@
-     ${sodium_INCLUDE_DIR}
-     ${ZSTD_INCLUDE_DIR}
-   PRIVATE
--    ${GLOG_INCLUDE_DIRS}
-     ${FIZZ_INCLUDE_DIRECTORIES}
- )
- 
-@@ -212,7 +211,7 @@
-     ZLIB::ZLIB
-     ${ZSTD_LIBRARY}
-   PRIVATE
--    ${GLOG_LIBRARIES}
-+    glog::glog
-     ${GFLAGS_LIBRARIES}
-     ${FIZZ_LINK_LIBRARIES}
-     ${CMAKE_DL_LIBS}
diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index d17c43fc9714..6d5c8d4ed4b4 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fizz";
-  version = "2026.01.19.00";
+  version = "2026.03.16.00";
 
   outputs = [
     "bin"
@@ -38,12 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookincubator";
     repo = "fizz";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fO0lKi8MJe0+RX8Y5shkO0C7NVAFOsXyx+OyoHeMy4c=";
+    hash = "sha256-zxvxRu2rqNBvYo81DOsSnBo3MH4vd3ZfrnHAMdQscEw=";
   };
 
-  patches = [
-    ./glog-0.7.patch
-  ];
+  postPatch = ''
+    substituteInPlace fizz/CMakeLists.txt --replace-fail "Folly::folly_benchmark" "Folly::follybenchmark"
+  '';
 
   nativeBuildInputs = [
     cmake
