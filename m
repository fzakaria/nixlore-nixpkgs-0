From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: 2.0.6 -> 2.0.8
Date: Sat, 16 May 2026 22:57:53 +0000
Message-ID: <517346.c4468468007@nixpkgs.nixlore.dev>
In-Reply-To: <517346@nixpkgs.nixlore.dev>
References: <517346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517346#issuecomment-4468468007
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But for simple search and replace edits

I just don't understand how can you consider this a simple search and replace edit. It is much easier to maintain and read a patch when you have the full context available. Here's my workflow:

```sh
git clone https://github.com/raspberrypi/rpi-imager && cd rpi-imager
$EDITOR src/CMakeLists.txt # etc..
git diff > ../nixpkgs/pkgs/by-name/rp/rpi-imager/remove-vendoring.patch && nix build -Lf ../nixpkgs rpi-imager
```

And it is much easier then constructing these `substituteInPlace` commands. Here's my patch BTW, it worked for me on x86_64-linux:

```diff
diff --git i/src/CMakeLists.txt w/src/CMakeLists.txt
index 2dd86fcf..ad2fa528 100644
--- i/src/CMakeLists.txt
+++ w/src/CMakeLists.txt
@@ -158,26 +158,39 @@ set(BUILD_SHARED_LIBS OFF)
 include(FetchContent)
 
 # Bundled liblzma
+find_package(LibLZMA REQUIRED)
+if(NOT LIBLZMA_FOUND)
 include(dependencies/xz.cmake)
+endif()
 
 # Bundled zstd
+find_package(zstd ${ZSTD_VERSION})
+if(NOT zstd_FOUND)
 include(dependencies/zstd.cmake)
+else()
+set(ZSTD_LIBRARIES zstd::libzstd)
+endif()
 
 # Remote nghttp2
-include(dependencies/nghttp2.cmake)
 
 # Bundled yescrypt
 include(dependencies/yescrypt.cmake)
 
 
 # Bundled zlib
+find_package(ZLIB REQUIRED)
+if(NOT ZLIB_FOUND)
 include(dependencies/zlib.cmake)
+endif()
 
 # Bundled libarchive
+find_package(LibArchive REQUIRED)
+if(NOT LibArchive_FOUND)
 include(dependencies/libarchive.cmake)
+endif()
 
 # libcurl
-if(APPLE)
+if(APPLE OR TRUE)
     # In version 8.15.0, libcurl dropped support for Secure Transport, because it
     # does not implement TLS 1.3. Unfortunately, there was no replacement Network.framework implementation,
     # so on macOS we're forced to use the macOS SDK version of libcurl, including libcurl's own OpenSSL-analogue.
@@ -193,7 +206,10 @@ endif()
 
 
 # Bundled libusb (for rpiboot Compute Module support)
-include(dependencies/libusb.cmake)
+find_package(PkgConfig REQUIRED)
+pkg_check_modules(LIBUSB libusb-1.0)
+set(LIBUSB_INCLUDE_DIR ${LIBUSB_INCLUDE_DIRS} CACHE PATH "" FORCE)
+set(LIBUSB_LIBRARIES ${LIBUSB_LINK_LIBRARIES} CACHE STRING "" FORCE)
 
 # Add dependencies
 if (APPLE)
@@ -551,7 +567,6 @@ else()
     include(linux/PlatformPackaging.cmake)
 endif()
 
-add_dependencies(${PROJECT_NAME} zlibstatic yescrypt usb-1.0-static)
 include_directories(${CURL_INCLUDE_DIR} ${LibArchive_INCLUDE_DIR} ${LIBLZMA_INCLUDE_DIRS} ${LIBDRM_INCLUDE_DIRS} ${ZLIB_INCLUDE_DIRS} ${ZSTD_INCLUDE_DIR} ${YESCRYPT_INCLUDE_DIR} ${LIBUSB_INCLUDE_DIR})
 
 # Link different Qt components based on build type
```

With `libusb1` of course added to `buildInputs`.
