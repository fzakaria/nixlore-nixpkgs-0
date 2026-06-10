From: "Igor Melo" <igoracmelo@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libretro.melondsds: remove patch that don't seem to be necessary anymore
Date: Wed, 10 Jun 2026 03:56:01 +0000
Message-ID: <530210.patch.82dd7b41b656@nixpkgs.nixlore.dev>
In-Reply-To: <530210@nixpkgs.nixlore.dev>
References: <530210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530210/commits/82dd7b41b65618c592f4cf2116972fb8b060f251
X-GitHub-Login: igorcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/melondsds.nix      |  1 -
 .../cores/patches/melondsds-noslirpcopy.patch   | 17 -----------------
 2 files changed, 18 deletions(-)
 delete mode 100644 pkgs/applications/emulators/libretro/cores/patches/melondsds-noslirpcopy.patch

diff --git a/pkgs/applications/emulators/libretro/cores/melondsds.nix b/pkgs/applications/emulators/libretro/cores/melondsds.nix
index 0031171fe934..aad929747265 100644
--- a/pkgs/applications/emulators/libretro/cores/melondsds.nix
+++ b/pkgs/applications/emulators/libretro/cores/melondsds.nix
@@ -66,7 +66,6 @@ mkLibretroCore rec {
     hash = "sha256-EeXYibPV9BPazC/i5UqXEd4BKlIZbNbPNgpsoo4ws7k=";
   };
 
-  patches = [ ./patches/melondsds-noslirpcopy.patch ];
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "find_package(Git REQUIRED)" ""
diff --git a/pkgs/applications/emulators/libretro/cores/patches/melondsds-noslirpcopy.patch b/pkgs/applications/emulators/libretro/cores/patches/melondsds-noslirpcopy.patch
deleted file mode 100644
index fb589848d0cd..000000000000
--- a/pkgs/applications/emulators/libretro/cores/patches/melondsds-noslirpcopy.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/cmake/libslirp.cmake b/cmake/libslirp.cmake
-index 1cb6758..bef1793 100644
---- a/cmake/libslirp.cmake
-+++ b/cmake/libslirp.cmake
-@@ -2,12 +2,6 @@ add_library(slirp STATIC
-         src/glib-stub/glib.c
- )
- 
--# Copy libslirp's files to another directory so that we can include it as <slirp/libslirp.h>
--file(MAKE_DIRECTORY "${libslirp_BINARY_DIR}/include")
--file(REMOVE_RECURSE "${libslirp_BINARY_DIR}/include/slirp")
--file(COPY "${libslirp_SOURCE_DIR}/src" DESTINATION "${libslirp_BINARY_DIR}/include")
--file(RENAME "${libslirp_BINARY_DIR}/include/src" "${libslirp_BINARY_DIR}/include/slirp")
--
- target_include_directories(slirp PUBLIC
-     "${libslirp_BINARY_DIR}/include"
-     "${libslirp_SOURCE_DIR}/src"
