From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libajantv2: 17.5.0 -> 18.0.0
Date: Sat, 10 Oct 2026 00:48:01 +0000
Message-ID: <572297.patch.8f3636945fb1@nixpkgs.nixlore.dev>
In-Reply-To: <572297@nixpkgs.nixlore.dev>
References: <572297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572297/commits/8f3636945fb15e265f7126d55e2b3fdbc5ce0c78
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../demos-ntv2overlay-no-makefile.patch       | 23 -------------------
 .../li/libajantv2/device-info-list.patch      | 11 ++++-----
 pkgs/by-name/li/libajantv2/musl.patch         | 11 ++++-----
 pkgs/by-name/li/libajantv2/package.nix        |  9 +++++---
 .../li/libajantv2/use-system-mbedtls.patch    | 23 ++++++++-----------
 5 files changed, 24 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/li/libajantv2/demos-ntv2overlay-no-makefile.patch

diff --git a/pkgs/by-name/li/libajantv2/demos-ntv2overlay-no-makefile.patch b/pkgs/by-name/li/libajantv2/demos-ntv2overlay-no-makefile.patch
deleted file mode 100644
index 02fc44a5e79a..000000000000
--- a/pkgs/by-name/li/libajantv2/demos-ntv2overlay-no-makefile.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-From f822ffa9f886b668fe0a6269f0ba8bf48043d190 Mon Sep 17 00:00:00 2001
-From: Luke Granger-Brown <git@lukegb.com>
-Date: Sun, 22 Jun 2025 14:12:08 +0100
-Subject: [PATCH 4/4] Don't attempt to install a non-existent Makefile
-
----
- demos/ntv2overlay/CMakeLists.txt | 3 ---
- 1 file changed, 3 deletions(-)
-
-diff --git a/demos/ntv2overlay/CMakeLists.txt b/demos/ntv2overlay/CMakeLists.txt
-index 4520e795..ae94906f 100644
---- a/demos/ntv2overlay/CMakeLists.txt
-+++ b/demos/ntv2overlay/CMakeLists.txt
-@@ -48,6 +48,3 @@ endif()
- if (AJA_INSTALL_CMAKE)
- 	install(FILES CMakeLists.txt DESTINATION ${CMAKE_INSTALL_PREFIX}/libajantv2/demos/ntv2overlay)
- endif()
--if (AJA_INSTALL_MISC)
--	install(FILES Makefile DESTINATION ${CMAKE_INSTALL_PREFIX}/libajantv2/demos/ntv2overlay)
--endif()
--- 
-2.49.0
-
diff --git a/pkgs/by-name/li/libajantv2/device-info-list.patch b/pkgs/by-name/li/libajantv2/device-info-list.patch
index b0a9d05e93ee..a9a110bbbca0 100644
--- a/pkgs/by-name/li/libajantv2/device-info-list.patch
+++ b/pkgs/by-name/li/libajantv2/device-info-list.patch
@@ -1,7 +1,7 @@
-From 5d6984729190139ddcbefb825e4d59a8bdfc3551 Mon Sep 17 00:00:00 2001
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
 From: Luke Granger-Brown <git@lukegb.com>
 Date: Sun, 22 Jun 2025 14:05:49 +0100
-Subject: [PATCH 2/3] Properly mark CNTV2DeviceScanner::GetDeviceInfoList as a
+Subject: [PATCH] Properly mark CNTV2DeviceScanner::GetDeviceInfoList as a
  class member method
 
 ---
@@ -9,10 +9,10 @@ Subject: [PATCH 2/3] Properly mark CNTV2DeviceScanner::GetDeviceInfoList as a
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/ajantv2/src/ntv2devicescanner.cpp b/ajantv2/src/ntv2devicescanner.cpp
-index 11d145be..1fb0b433 100644
+index b135d6d7a40e13c40711e317655a66af5580f789..3bcd540c0c2f0c6e1de847aea4252f2b8b276c6e 100644
 --- a/ajantv2/src/ntv2devicescanner.cpp
 +++ b/ajantv2/src/ntv2devicescanner.cpp
-@@ -117,7 +117,7 @@ CNTV2DeviceScanner::CNTV2DeviceScanner (const bool inScanNow)
+@@ -94,7 +94,7 @@ CNTV2DeviceScanner::CNTV2DeviceScanner (const bool inScanNow)
  		}
  	#endif	//	!defined(NTV2_DEPRECATE_16_3)
  
@@ -21,6 +21,3 @@ index 11d145be..1fb0b433 100644
  {
  	AJAAutoLock tmpLock(&sDevInfoListLock);
  	return sDevInfoList;
--- 
-2.49.0
-
diff --git a/pkgs/by-name/li/libajantv2/musl.patch b/pkgs/by-name/li/libajantv2/musl.patch
index 5221be4e3f96..191b7661f729 100644
--- a/pkgs/by-name/li/libajantv2/musl.patch
+++ b/pkgs/by-name/li/libajantv2/musl.patch
@@ -1,7 +1,7 @@
-From 8312398dbc1f0a960c0e64c2faaa756277c0f67c Mon Sep 17 00:00:00 2001
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
 From: Alyssa Ross <hi@alyssa.is>
 Date: Fri, 3 Jan 2025 12:21:28 +0100
-Subject: [PATCH 3/3] Don't use non-standard ACCESSPERMS macro
+Subject: [PATCH] Don't use non-standard ACCESSPERMS macro
 
 This macro is non-standard, and is not defined by e.g. musl libc.
 It's just a define for 0777, so just use that instead.
@@ -12,10 +12,10 @@ Link: https://github.com/aja-video/libajantv2/pull/42
  1 file changed, 2 insertions(+), 2 deletions(-)
 
 diff --git a/ajabase/test/main.cpp b/ajabase/test/main.cpp
-index 78196446..e18b10a3 100644
+index ce7c693d5a84af27804b56fc83324a4c3b3e0d80..522858b659d878253f7cbf7423a524f2dc1fad67 100644
 --- a/ajabase/test/main.cpp
 +++ b/ajabase/test/main.cpp
-@@ -1951,9 +1951,9 @@ TEST_SUITE("file" * doctest::description("functions in ajabase/system/file_io.h"
+@@ -2124,9 +2124,9 @@ TEST_SUITE("file" * doctest::description("functions in ajabase/system/file_io.h"
  				_mkdir(tempDir.c_str());
  				_getcwd(cwdBuf, AJA_MAX_PATH);
  	#else
@@ -27,6 +27,3 @@ index 78196446..e18b10a3 100644
  				}
  				char* result = getcwd(cwdBuf, AJA_MAX_PATH);
  				AJA_UNUSED(result);
--- 
-2.49.0
-
diff --git a/pkgs/by-name/li/libajantv2/package.nix b/pkgs/by-name/li/libajantv2/package.nix
index dffc8bf3a642..7fc9a31d3814 100644
--- a/pkgs/by-name/li/libajantv2/package.nix
+++ b/pkgs/by-name/li/libajantv2/package.nix
@@ -6,25 +6,26 @@
   ninja,
   pkg-config,
   mbedtls,
+  python3,
+  alsa-lib,
   udev,
   linuxPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libajantv2";
-  version = "17.5.0";
+  version = "18.0.0";
 
   src = fetchFromGitHub {
     owner = "aja-video";
     repo = "libajantv2";
     rev = "ntv2_${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-/BfFbBScS75TpUZEeYzAHd1PtnZgnCNfGtjwYPJJjkg=";
+    hash = "sha256-SdS2cV/jqSn1OMbRlvtQesXkV4ZAL5n1BIFl43p4WKQ=";
   };
   patches = [
     ./use-system-mbedtls.patch
     ./device-info-list.patch
     ./musl.patch
-    ./demos-ntv2overlay-no-makefile.patch
   ];
 
   outputs = [
@@ -40,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     mbedtls
     udev
+    python3
+    alsa-lib
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/li/libajantv2/use-system-mbedtls.patch b/pkgs/by-name/li/libajantv2/use-system-mbedtls.patch
index 73d445d3ba6e..3004ab24571a 100644
--- a/pkgs/by-name/li/libajantv2/use-system-mbedtls.patch
+++ b/pkgs/by-name/li/libajantv2/use-system-mbedtls.patch
@@ -1,18 +1,18 @@
-From 6c8dca24e48b0bbeb11e9611fe547246167030ab Mon Sep 17 00:00:00 2001
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
 From: Luke Granger-Brown <git@lukegb.com>
 Date: Fri, 20 Dec 2024 18:03:16 +0000
-Subject: [PATCH 1/3] Use system mbedtls, rather than downloading from a random
- Git branch...
+Subject: [PATCH] Use system mbedtls, rather than downloading from a random Git
+ branch...
 
 ---
  ajantv2/CMakeLists.txt | 50 +++---------------------------------------
  1 file changed, 3 insertions(+), 47 deletions(-)
 
 diff --git a/ajantv2/CMakeLists.txt b/ajantv2/CMakeLists.txt
-index 8037dd4b..aa6e6577 100644
+index fa97393f56a910acb5039228e5f1be03357c8c52..908aebbf2d4aaf83f14e94ceacd3c09a428de3a1 100644
 --- a/ajantv2/CMakeLists.txt
 +++ b/ajantv2/CMakeLists.txt
-@@ -55,49 +55,13 @@ else()
+@@ -65,49 +65,13 @@ else()
      endif()
      message(STATUS "NTV2 SDK will load signed 3rd-party plugins")
  
@@ -65,18 +65,18 @@ index 8037dd4b..aa6e6577 100644
  endif()
  
  
-@@ -671,10 +635,6 @@ if (NOT TARGET ${PROJECT_NAME})
-         aja_ntv2_log_build_info()
+@@ -685,10 +649,6 @@ if (NOT TARGET ${PROJECT_NAME})
  
          add_library(${PROJECT_NAME} SHARED ${TARGET_SOURCES})
--        
+ 
 -        if (NOT AJANTV2_DISABLE_PLUGIN_LOAD)
 -            add_dependencies(${PROJECT_NAME} mbedtls)
 -        endif()
- 
+-
          target_compile_definitions(${PROJECT_NAME} PUBLIC
              ${TARGET_COMPILE_DEFS_DYNAMIC}
-@@ -690,10 +650,6 @@ if (NOT TARGET ${PROJECT_NAME})
+             ${AJANTV2_TARGET_COMPILE_DEFS})
+@@ -773,10 +733,6 @@ if (NOT TARGET ${PROJECT_NAME})
  
          add_library(${PROJECT_NAME} STATIC ${TARGET_SOURCES})
  
@@ -87,6 +87,3 @@ index 8037dd4b..aa6e6577 100644
          target_compile_definitions(${PROJECT_NAME} PUBLIC
              ${TARGET_COMPILE_DEFS_STATIC}
              ${AJANTV2_TARGET_COMPILE_DEFS})
--- 
-2.49.0
-
