From: "jpotier" <jpo.contributes.to.nixos@marvid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdp8: init at 8.0.1-unstable-2026-01-07
Date: Sun, 11 Jan 2026 11:22:12 +0000
Message-ID: <478994.patch.c58872b0d35e@nixpkgs.nixlore.dev>
In-Reply-To: <478994@nixpkgs.nixlore.dev>
References: <478994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478994/commits/c58872b0d35e53646bab7719a10e8a2c45f594f8
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a few commit after the 8.0.1 tag, as the software project simply does
not build at the tag set upstream. The version in CMakeLists.txt is still 8.0.1,
but many patches to the build process and some bugs were fixed.

CDP8 or Composers Desktop Project major version 8
(http://www.composersdesktop.com/) is a large suite of command line programs for
sound processing, in the musique concrete tradition.
---
 .../cdp8/clear-stdlib-for-use-with-gcc.patch  | 62 +++++++++++++++++++
 pkgs/by-name/cd/cdp8/package.nix              | 48 ++++++++++++++
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/by-name/cd/cdp8/clear-stdlib-for-use-with-gcc.patch
 create mode 100644 pkgs/by-name/cd/cdp8/package.nix

diff --git a/pkgs/by-name/cd/cdp8/clear-stdlib-for-use-with-gcc.patch b/pkgs/by-name/cd/cdp8/clear-stdlib-for-use-with-gcc.patch
new file mode 100644
index 000000000000..a0cf734c7132
--- /dev/null
+++ b/pkgs/by-name/cd/cdp8/clear-stdlib-for-use-with-gcc.patch
@@ -0,0 +1,62 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 2d9de2f..5c185da 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -12,7 +12,7 @@ endif()
+ message(STATUS "${CMAKE_HOME_DIRECTORY}")
+ message(STATUS "installing to ${CMAKE_INSTALL_PREFIX}")
+ 
+-set(CMAKE_CXX_FLAGS_RELEASE "-O2 -std=c++11 -stdlib=libc++")
++set(CMAKE_CXX_FLAGS_RELEASE "-O2 -std=c++11 ")
+ set(CMAKE_C_FLAGS_RELEASE "-O2 ")
+ set(CMAKE_VERBOSE_MAKEFILE OFF)
+ 
+diff --git a/dev/externals/fastconv/CMakeLists.txt b/dev/externals/fastconv/CMakeLists.txt
+index 73d768d..ddcf279 100644
+--- a/dev/externals/fastconv/CMakeLists.txt
++++ b/dev/externals/fastconv/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ if(APPLE)
+   set(CMAKE_C_FLAGS "-O2 -Wall  -Dunix -fomit-frame-pointer -funroll-loops")
+-  set(CMAKE_CXX_FLAGS "-O2 -Wall  -Dunix -fomit-frame-pointer -funroll-loops  -std=c++11 -stdlib=libc++")
++  set(CMAKE_CXX_FLAGS "-O2 -Wall  -Dunix -fomit-frame-pointer -funroll-loops  -std=c++11 ")
+ else()
+   if(MINGW OR MSVC)
+     if(MINGW) 
+diff --git a/dev/externals/mctools/CMakeLists.txt b/dev/externals/mctools/CMakeLists.txt
+index 84c0923..054a5df 100644
+--- a/dev/externals/mctools/CMakeLists.txt
++++ b/dev/externals/mctools/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ if(APPLE)
+   set(CMAKE_C_FLAGS "-O2 -Wall  -Dunix -fomit-frame-pointer -funroll-loops")
+-  set(CMAKE_CXX_FLAGS "-O2 -Wall  -Dunix -fomit-frame-pointer -funroll-loops -std=c++11 -stdlib=libc++")
++  set(CMAKE_CXX_FLAGS "-O2 -Wall  -Dunix -fomit-frame-pointer -funroll-loops -std=c++11 ")
+ #  SET(CMAKE_EXE_LINKER_FLAGS "-static")
+ else()
+   if(MINGW OR MSVC)
+diff --git a/dev/externals/paprogs/pvplay/CMakeLists.txt b/dev/externals/paprogs/pvplay/CMakeLists.txt
+index 8a42595..b7275ea 100644
+--- a/dev/externals/paprogs/pvplay/CMakeLists.txt
++++ b/dev/externals/paprogs/pvplay/CMakeLists.txt
+@@ -1,7 +1,7 @@
+ if(APPLE)
+ # -mmacosx-version-min=10.9
+   set(CMAKE_C_FLAGS "-O2 -Wall  -Dunix  -DMAC -DPA_USE_COREAUDIO  -fomit-frame-pointer -funroll-loops")
+-  set(CMAKE_CXX_FLAGS "-O2 -Wall  -Dunix -DMAC -DPA_USE_COREAUDIO -fomit-frame-pointer -mmacosx-version-min=10.9 -funroll-loops -std=c++11 -stdlib=libc++")
++  set(CMAKE_CXX_FLAGS "-O2 -Wall  -Dunix -DMAC -DPA_USE_COREAUDIO -fomit-frame-pointer -mmacosx-version-min=10.9 -funroll-loops -std=c++11 ")
+   include_directories ( /Developer/Headers/FlatCarbon )
+   find_library(COREAUDIOLIB CoreAudio)
+   find_library(AUDIOTOOLBOX AudioToolbox)
+diff --git a/dev/externals/reverb/CMakeLists.txt b/dev/externals/reverb/CMakeLists.txt
+index 30da6d6..9ab8cee 100644
+--- a/dev/externals/reverb/CMakeLists.txt
++++ b/dev/externals/reverb/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ if(APPLE)
+   set(CMAKE_C_FLAGS "-O2 -Wall  -Dunix -fomit-frame-pointer -funroll-loops")
+-  set(CMAKE_CXX_FLAGS "-O2 -Wall   -Dunix -fomit-frame-pointer -funroll-loops -std=c++11 -stdlib=libc++")
++  set(CMAKE_CXX_FLAGS "-O2 -Wall   -Dunix -fomit-frame-pointer -funroll-loops -std=c++11 ")
+ else()
+   if(MINGW OR MSVC)
+     if(MINGW)
diff --git a/pkgs/by-name/cd/cdp8/package.nix b/pkgs/by-name/cd/cdp8/package.nix
new file mode 100644
index 000000000000..a193165842eb
--- /dev/null
+++ b/pkgs/by-name/cd/cdp8/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (final: {
+  pname = "CDP8";
+  version = "8.0.1-unstable-2026-01-07";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ComposersDesktop";
+    repo = "CDP8";
+    rev = "57067a05b0f925cceb3a6c3368afb4d85a7b2842";
+    hash = "sha256-7BIx9CjNXnlHk5Ffg013L9dG0GJ0pvYCXu0cf/Gv01E=";
+  };
+
+  patches = [
+    # Remove mentions of incompatible -stdlib
+    ./clear-stdlib-for-use-with-gcc.patch
+  ];
+
+  # Build errors in many files when format hardening is enabled:
+  #   cc1: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
+  hardeningDisable = [ "format" ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  cmakeFlags = [
+    # file RPATH_CHANGE could not write new RPATH.
+    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+  ];
+
+  meta = {
+    description = "Large suite of command line programs for sound processing";
+    homepage = "https://www.composersdesktop.com/";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ jpotier ];
+    platforms = lib.platforms.linux;
+  };
+})
