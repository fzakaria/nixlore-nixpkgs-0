From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ausaxs: 1.3.0 -> 1.3.1
Date: Sun, 18 Oct 2026 08:40:16 +0000
Message-ID: <575530.patch.75d27bdede0d@nixpkgs.nixlore.dev>
In-Reply-To: <575530@nixpkgs.nixlore.dev>
References: <575530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575530/commits/75d27bdede0da8a146458aa9a449250306747e54
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../au/ausaxs/cmake-no-fetchcontent.patch     | 78 +++++++++----------
 .../elements-cmake-no-fetchcontent.patch      | 21 -----
 pkgs/by-name/au/ausaxs/package.nix            | 60 ++------------
 3 files changed, 44 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/by-name/au/ausaxs/elements-cmake-no-fetchcontent.patch

diff --git a/pkgs/by-name/au/ausaxs/cmake-no-fetchcontent.patch b/pkgs/by-name/au/ausaxs/cmake-no-fetchcontent.patch
index 7f560d00ee26..d46173717a31 100644
--- a/pkgs/by-name/au/ausaxs/cmake-no-fetchcontent.patch
+++ b/pkgs/by-name/au/ausaxs/cmake-no-fetchcontent.patch
@@ -1,51 +1,45 @@
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -75,7 +75,7 @@
- 		set(DLIB_USE_MKL_FFT OFF)
- 		set(DLIB_USE_FFMPEG OFF)
- 		set(CMAKE_CXX_STANDARD 17) # dlib must be compiled with C++17
--		FetchContent_MakeAvailable(dlib)
-+		add_subdirectory(dlib)
- 		set(CMAKE_CXX_STANDARD 20) # continue with C++20
+@@ -48,12 +48,7 @@
+ 		message(FATAL_ERROR "BS.thread_pool headers not found")
  	endif()
- 	add_compile_definitions("DLIB_AVAILABLE")
-@@ -106,7 +106,6 @@
- 		thread_pool
- 		GIT_REPOSITORY https://github.com/bshoshany/thread-pool
- 	)
+ else()
+-	FetchContent_Declare(
+-		thread_pool
+-		GIT_REPOSITORY https://github.com/bshoshany/thread-pool
+-	)
 -	FetchContent_MakeAvailable(thread_pool)
- 	set(BS_THREAD_POOL_INCLUDE_DIR ${thread_pool_SOURCE_DIR}/include)
+-	set(BS_THREAD_POOL_INCLUDE_DIR ${thread_pool_SOURCE_DIR}/include)
++	set(BS_THREAD_POOL_INCLUDE_DIR ${CMAKE_SOURCE_DIR}/thread_pool/include)
  endif()
  
-@@ -121,7 +120,6 @@
- 		gcem
- 		GIT_REPOSITORY https://github.com/klytje/gcem
- 	)
+ if (POCKETFFT)
+@@ -63,13 +58,7 @@
+ 			message(FATAL_ERROR "pocketfft headers not found")
+ 		endif()
+ 	else()
+-		FetchContent_Declare(
+-			pocketfft
+-			GIT_REPOSITORY https://github.com/mreineck/pocketfft
+-			GIT_TAG c90e55b3d529f8efa40ed01a20de22405f45fc65 # the header-only C++ version lives on the "cpp" branch, which carries no tags
+-		)
+-		FetchContent_MakeAvailable(pocketfft)
+-		set(POCKETFFT_INCLUDE_DIR ${pocketfft_SOURCE_DIR})
++		set(POCKETFFT_INCLUDE_DIR ${CMAKE_SOURCE_DIR}/pocketfft)
+ 	endif()
+ 	add_compile_definitions("POCKETFFT_AVAILABLE")
+ endif()
+@@ -81,12 +70,7 @@
+ 		message(FATAL_ERROR "GCEM headers not found")
+ 	endif()
+ else()
+-	FetchContent_Declare(
+-		gcem
+-		GIT_REPOSITORY https://github.com/klytje/gcem
+-	)
 -	FetchContent_MakeAvailable(GCEM)
- 	set(GCEM_INCLUDE_DIR ${gcem_SOURCE_DIR}/include)
+-	set(GCEM_INCLUDE_DIR ${gcem_SOURCE_DIR}/include)
++	set(GCEM_INCLUDE_DIR ${CMAKE_SOURCE_DIR}/gcem/include)
  endif()
  
-@@ -131,7 +129,9 @@
- )
- unset(compile_options)
- 
--include_directories(${BS_THREAD_POOL_INCLUDE_DIR} ${GCEM_INCLUDE_DIR} ${BACKWARD_INCLUDE_DIR})
-+include_directories(${BACKWARD_INCLUDE_DIR})
-+add_subdirectory(gcem)
-+include_directories(thread_pool/include gcem/include)
- 
- ############################################
- ##           Find and link CURL           ##
---- a/executable/gui/CMakeLists.txt
-+++ b/executable/gui/CMakeLists.txt
-@@ -6,7 +6,9 @@
- 	nfd
- 	GIT_REPOSITORY https://github.com/btzy/nativefiledialog-extended.git
- )
--FetchContent_MakeAvailable(elements CLI11 nfd)
-+find_package(CLI11 CONFIG REQUIRED)
-+add_subdirectory(${CMAKE_SOURCE_DIR}/elements elements_build)
-+add_subdirectory(${CMAKE_SOURCE_DIR}/nfd nfd_build)
- 
- # set the path to the elements root & module path
- set(ELEMENTS_ROOT "${elements_SOURCE_DIR}")
+ set_property(
diff --git a/pkgs/by-name/au/ausaxs/elements-cmake-no-fetchcontent.patch b/pkgs/by-name/au/ausaxs/elements-cmake-no-fetchcontent.patch
deleted file mode 100644
index 7cf1f798e092..000000000000
--- a/pkgs/by-name/au/ausaxs/elements-cmake-no-fetchcontent.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/lib/CMakeLists.txt
-+++ b/lib/CMakeLists.txt
-@@ -229,7 +229,7 @@
-   GIT_SUBMODULES_RECURSE ON
- )
- 
--FetchContent_MakeAvailable(cycfi_infra)
-+add_subdirectory(${CMAKE_SOURCE_DIR}/cycfi_infra cycfi_infra_build)
- target_link_libraries(elements PUBLIC cycfi::infra)
- 
- ###############################################################################
-@@ -270,9 +270,7 @@
- 
- FetchContent_Declare(
-   asio
--  GIT_REPOSITORY https://github.com/chriskohlhoff/asio.git
--  GIT_TAG asio-1-29-0
--  GIT_SHALLOW TRUE
-+  SOURCE_DIR ${CMAKE_SOURCE_DIR}/asio
- )
- FetchContent_MakeAvailable(asio)
diff --git a/pkgs/by-name/au/ausaxs/package.nix b/pkgs/by-name/au/ausaxs/package.nix
index 92a3f52dcfa0..e895ff23fb75 100644
--- a/pkgs/by-name/au/ausaxs/package.nix
+++ b/pkgs/by-name/au/ausaxs/package.nix
@@ -4,25 +4,14 @@
   fetchFromGitHub,
   cmake,
   doxygen,
-  libwebp,
   curl,
   cli11,
   python3,
   pkg-config,
-  cairo,
-  gtk3,
   catch2_3,
-  backward-cpp,
 }:
 
 let
-  dlib = fetchFromGitHub {
-    owner = "davisking";
-    repo = "dlib";
-    tag = "v20.0";
-    hash = "sha256-VTX7s0p2AzlvPUsSMXwZiij+UY9g2y+a1YIge9bi0sw=";
-  };
-
   thread-pool = fetchFromGitHub {
     owner = "bshoshany";
     repo = "thread-pool";
@@ -37,57 +26,30 @@ let
     hash = "sha256-bnWakLHl/afpeFm6S32ku0IkniyIs8X+LE1NmV6p0ho=";
   };
 
-  elements = fetchFromGitHub {
-    owner = "cycfi";
-    repo = "elements";
-    rev = "71ecd1f4ebc76967c6812b1872db639784e40a2d";
-    hash = "sha256-F3Dv+QboXfOSaXpbdOeWPtOC8orWGZc8ZBFho/X8Ky8=";
-  };
-
-  nfd = fetchFromGitHub {
-    owner = "btzy";
-    repo = "nativefiledialog-extended";
-    tag = "v1.2.1";
-    hash = "sha256-GwT42lMZAAKSJpUJE6MYOpSLKUD5o9nSe9lcsoeXgJY=";
-  };
-
-  asio = fetchFromGitHub {
-    owner = "chriskohlhoff";
-    repo = "asio";
-    tag = "asio-1-29-0";
-    hash = "sha256-5WSrMe9n+8i/ZyvCsa4MMBguYbSz+7FwH0Z5JfHtRGM=";
-  };
-
-  cycfi_infra = fetchFromGitHub {
-    owner = "cycfi";
-    repo = "infra";
-    rev = "2dff97a4b107eced78e426152f5001a2331cb1cf";
-    hash = "sha256-NmoPYhfsrC5oWFjJ9Ol83sR8aIkyQr6UpaCeZpW58PI=";
-    fetchSubmodules = true;
+  pocketfft = fetchFromGitHub {
+    owner = "mreineck";
+    repo = "pocketfft";
+    rev = "c90e55b3d529f8efa40ed01a20de22405f45fc65";
+    hash = "sha256-K3yvh6i5f9VbAiQPyixgnlDCj4eBWPU8m3BNn+fScdM=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ausaxs";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "AUSAXS";
     repo = "AUSAXS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H3lozYImLNwQ7FYz3idgBX/o3miSyUxdZ+ZlJQP2Xms=";
+    hash = "sha256-3w1bTO2qWUic/1Js4VC7YAne20JegPwCWbfChq5lzy0=";
   };
 
   patches = [ ./cmake-no-fetchcontent.patch ];
 
   postPatch = ''
-    cp --recursive --no-preserve=mode ${dlib} dlib
     cp --recursive --no-preserve=mode ${thread-pool} thread_pool
     cp --recursive --no-preserve=mode ${gcem} gcem
-    cp --recursive --no-preserve=mode ${nfd} nfd
-    cp --recursive --no-preserve=mode ${elements} elements
-    cp --recursive --no-preserve=mode ${asio} asio
-    cp --recursive --no-preserve=mode ${cycfi_infra} cycfi_infra
-    patch -p1 -d elements < ${./elements-cmake-no-fetchcontent.patch}
+    cp --recursive --no-preserve=mode ${pocketfft} pocketfft
   '';
 
   nativeBuildInputs = [
@@ -98,20 +60,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    backward-cpp
     catch2_3
     curl
     cli11
-    cairo
-    libwebp
-    gtk3
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "GUI" true)
     (lib.cmakeBool "USE_SYSTEM_CATCH" true)
     (lib.cmakeBool "USE_SYSTEM_CLI11" true)
-    (lib.cmakeBool "USE_SYSTEM_BACKWARD" true)
   ];
 
   postInstall = ''
