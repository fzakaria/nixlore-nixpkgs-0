From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpi-imager: 2.0.6 -> 2.0.8
Date: Wed, 06 May 2026 15:26:36 +0000
Message-ID: <517346.patch.54cdb7b1a81d@nixpkgs.nixlore.dev>
In-Reply-To: <517346@nixpkgs.nixlore.dev>
References: <517346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517346/commits/54cdb7b1a81d9ee3af9b346c7c9a7cdc11f60397
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpi-imager/package.nix        | 33 ++++++++----
 .../rp/rpi-imager/remove-vendoring.patch      | 52 -------------------
 2 files changed, 24 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/by-name/rp/rpi-imager/remove-vendoring.patch

diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
index 4e470cece0c4..1035b1d3e3de 100644
--- a/pkgs/by-name/rp/rpi-imager/package.nix
+++ b/pkgs/by-name/rp/rpi-imager/package.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   gnutls,
   libarchive,
+  libusb1,
   libtasn1,
   liburing,
   nix-update-script,
@@ -22,23 +23,36 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rpi-imager";
-  version = "2.0.6";
+  version = "2.0.8";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "rpi-imager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YbPGxc6EWE3B+7MWgtwTDRdjin9FM7KpWfw38FqKXYA=";
+    hash = "sha256-8zsWoS27NlhvKeLFUhYhjIKhOC8/O2RPYnRSxbnOiL0=";
   };
 
-  patches = [ ./remove-vendoring.patch ];
-
   postPatch = ''
-    substituteInPlace debian/com.raspberrypi.rpi-imager.desktop \
-      --replace-fail "/usr/bin/" ""
-
-    substituteInPlace src/CMakeLists.txt \
-      --replace-fail 'qt_add_lupdate(TS_FILES ''${TRANSLATIONS} SOURCE_TARGETS ''${PROJECT_NAME} OPTIONS -no-obsolete -locations none)' ""
+        substituteInPlace debian/com.raspberrypi.rpi-imager.desktop \
+          --replace-fail "/usr/bin/" ""
+
+        substituteInPlace src/CMakeLists.txt \
+          --replace-fail 'qt_add_lupdate(TS_FILES ''${TRANSLATIONS} SOURCE_TARGETS ''${PROJECT_NAME} OPTIONS -no-obsolete -locations none)' "" \
+          --replace-fail 'include(dependencies/xz.cmake)' 'find_package(LibLZMA)' \
+          --replace-fail 'include(dependencies/zstd.cmake)' 'find_package(zstd)' \
+          --replace-fail 'include(dependencies/nghttp2.cmake)' "" \
+          --replace-fail 'include(dependencies/zlib.cmake)' 'find_package(ZLIB)' \
+          --replace-fail 'include(dependencies/libarchive.cmake)' 'find_package(LibArchive)' \
+          --replace-fail 'include(dependencies/curl.cmake)' \
+                       'find_package(CURL REQUIRED)
+    set(CURL_INCLUDE_DIR ''${CURL_INCLUDE_DIRS})' \
+          --replace-fail 'include(dependencies/libusb.cmake)' \
+                       'find_package(PkgConfig)
+    pkg_check_modules(LIBUSB libusb-1.0)
+    set(LIBUSB_INCLUDE_DIR ''${LIBUSB_INCLUDE_DIRS} CACHE PATH "" FORCE)
+    set(LIBUSB_LIBRARIES ''${LIBUSB_LINK_LIBRARIES} CACHE STRING "" FORCE)' \
+          --replace-fail 'add_dependencies(''${PROJECT_NAME} zlibstatic yescrypt usb-1.0-static)' \
+                         'add_dependencies(''${PROJECT_NAME} yescrypt)'
   '';
 
   preConfigure = ''
@@ -72,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnutls
     libarchive
     libtasn1
+    libusb1
     qt6.qtbase
     qt6.qtdeclarative
     qt6.qtsvg
diff --git a/pkgs/by-name/rp/rpi-imager/remove-vendoring.patch b/pkgs/by-name/rp/rpi-imager/remove-vendoring.patch
deleted file mode 100644
index 3a56ed8ec1f6..000000000000
--- a/pkgs/by-name/rp/rpi-imager/remove-vendoring.patch
+++ /dev/null
@@ -1,52 +0,0 @@
-diff --git i/src/CMakeLists.txt w/src/CMakeLists.txt
-index de474c4d..36b6cf2c 100644
---- i/src/CMakeLists.txt
-+++ w/src/CMakeLists.txt
-@@ -129,26 +129,37 @@ set(BUILD_SHARED_LIBS OFF)
- include(FetchContent)
- 
- # Bundled liblzma
-+find_package(LibLZMA)
-+if(NOT LIBLZMA_FOUND)
- include(dependencies/xz.cmake)
-+endif()
- 
- # Bundled zstd
-+find_package(zstd ${ZSTD_VERSION})
-+if(NOT zstd_FOUND)
- include(dependencies/zstd.cmake)
-+endif()
- 
- # Remote nghttp2
--include(dependencies/nghttp2.cmake)
- 
- # Bundled yescrypt
- include(dependencies/yescrypt.cmake)
- 
- 
- # Bundled zlib
-+find_package(ZLIB)
-+if(NOT ZLIB_FOUND)
- include(dependencies/zlib.cmake)
-+endif()
- 
- # Bundled libarchive
-+find_package(LibArchive)
-+if(NOT LibArchive_FOUND)
- include(dependencies/libarchive.cmake)
-+endif()
- 
- # libcurl
--if(APPLE)
-+if(APPLE OR TRUE)
-     # In version 8.15.0, libcurl dropped support for Secure Transport, because it
-     # does not implement TLS 1.3. Unfortunately, there was no replacement Network.framework implementation,
-     # so on macOS we're forced to use the macOS SDK version of libcurl, including libcurl's own OpenSSL-analogue.
-@@ -506,7 +517,6 @@ else()
-     include(linux/PlatformPackaging.cmake)
- endif()
- 
--add_dependencies(${PROJECT_NAME} zlibstatic yescrypt)
- include_directories(${CURL_INCLUDE_DIR} ${LibArchive_INCLUDE_DIR} ${LIBLZMA_INCLUDE_DIRS} ${LIBDRM_INCLUDE_DIRS} ${ZLIB_INCLUDE_DIRS} ${ZSTD_INCLUDE_DIR} ${YESCRYPT_INCLUDE_DIR})
- 
- # Link different Qt components based on build type
