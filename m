From: "dabao1955" <dabao1955@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruri: 3.8 -> 3.9.1
Date: Tue, 12 Aug 2025 15:27:38 +0000
Message-ID: <433118.patch.ea46305f38ec@nixpkgs.nixlore.dev>
In-Reply-To: <433118@nixpkgs.nixlore.dev>
References: <433118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433118/commits/ea46305f38ec6e3118b4a1371788db4c2e5f3f9e
X-GitHub-Login: dabao1955
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruri/fix-install.patch | 61 ++++++++++++++++++++++++++
 pkgs/by-name/ru/ruri/package.nix       | 19 ++++----
 2 files changed, 72 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/ru/ruri/fix-install.patch

diff --git a/pkgs/by-name/ru/ruri/fix-install.patch b/pkgs/by-name/ru/ruri/fix-install.patch
new file mode 100644
index 000000000000..370c5f69ee71
--- /dev/null
+++ b/pkgs/by-name/ru/ruri/fix-install.patch
@@ -0,0 +1,61 @@
+From b6939000d33fd5c727b93c5d1c535d5aa1e8b758 Mon Sep 17 00:00:00 2001
+From: dabao1955 <dabao1955@163.com>
+Date: Sun, 17 Aug 2025 11:35:47 +0800
+Subject: [PATCH] chore(cmake): Drop BUILD_LIB option
+
+It looks like nolonger uses it
+---
+ CMakeLists.txt | 32 ++++++++++++--------------------
+ 1 file changed, 12 insertions(+), 20 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 41a4da8..3d491c2 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -144,7 +144,6 @@ option(ENABLE_STATIC "Enable static linking" OFF)
+ option(DISABLE_LIBCAP "Disable cap library linking" OFF)
+ option(DISABLE_LIBSECCOMP "Disable seccomp library linking" OFF)
+ option(DISABLE_RURIENV "Disable env in ruri" OFF)
+-option(BUILD_LIB "Build with lib" OFF)
+ option(STRIP_DEBUGINFO "Strip debuginfo from ruri binary" ON)
+ 
+ # For Debug build
+@@ -197,26 +196,19 @@ add_definitions(-D_FILE_OFFSET_BITS=64)
+ 
+ file(GLOB SOURCES ${CMAKE_SOURCE_DIR}/src/*.c ${CMAKE_SOURCE_DIR}/src/easteregg/*.c)
+ 
+-if (BUILD_LIB)
+-    set(CMAKE_POSITION_INDEPENDENT_CODE ON)
+-    set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fPIC")
+-    add_library(ruri SHARED ${SOURCES})
+-    install (TARGETS ruri DESTINATION /usr/lib/)
+-else ()
+ # add the executable
+-    set(CMAKE_POSITION_INDEPENDENT_CODE OFF)
+-    set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fPIE")
+-    add_executable(ruri ${SOURCES})
+-    if(STRIP_DEBUGINFO)
+-        add_custom_command(
+-            TARGET ruri
+-            POST_BUILD
+-            COMMAND strip ruri
+-            VERBATIM
+-        )
+-    endif()
+-    install (TARGETS ruri DESTINATION /usr/bin/)
+-endif()
++set(CMAKE_POSITION_INDEPENDENT_CODE OFF)
++set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -fPIE")
++add_executable(ruri ${SOURCES})
++if(STRIP_DEBUGINFO)
++    add_custom_command(
++        TARGET ruri
++        POST_BUILD
++        COMMAND strip ruri
++        VERBATIM
++    )
++endif()
++install (TARGETS ruri DESTINATION /usr/bin/)
+ 
+ add_custom_target(
+     tidy
diff --git a/pkgs/by-name/ru/ruri/package.nix b/pkgs/by-name/ru/ruri/package.nix
index ed39092e3688..dd5154a5bf17 100644
--- a/pkgs/by-name/ru/ruri/package.nix
+++ b/pkgs/by-name/ru/ruri/package.nix
@@ -4,30 +4,33 @@
   fetchFromGitHub,
   libcap,
   libseccomp,
+  cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ruri";
-  version = "3.8";
+  version = "3.9.1";
 
   src = fetchFromGitHub {
-    owner = "Moe-hacker";
+    owner = "RuriOSS";
     repo = "ruri";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = false;
-    sha256 = "sha256-gf+WJPGeLbMntBk8ryTSsV9L4J3N4Goh9eWBIBj5FA4=";
+    sha256 = "sha256-stM4hSLdSqmYUZ/XBD3Y1GylrrGRISlcy8LN07HREpQ=";
   };
 
+  patches = [
+    # See https://github.com/NixOS/nixpkgs/pull/433118#issuecomment-3194094492
+    # cmake installed a wrong path
+    ./fix-install.patch
+  ];
+
   buildInputs = [
     libcap
     libseccomp
   ];
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 ruri $out/bin/ruri
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ cmake ];
 
   meta = {
     description = "Self-contained Linux container implementation";
