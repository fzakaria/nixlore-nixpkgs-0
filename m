From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.hatari: 0-unstable-2026-07-31 -> 0-unstable-2026-11-06
Date: Thu, 12 Nov 2026 13:46:51 +0000
Message-ID: <587204.patch.996aadd4c9cf@nixpkgs.nixlore.dev>
In-Reply-To: <587204@nixpkgs.nixlore.dev>
References: <587204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587204/commits/996aadd4c9cff1a3e2e9ad1078bcec2cd97ce5c7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream replaced the libretro port of the 2014-era Hatari (now kept
on the hitari2014-mercurial branch) with a port of current Hatari on
its default branch, built with CMake. Use the same CMake options as
upstream's libretro CI, minus the static zlib and CapsImage options
that fetch sources at configure time, and link libm into the core,
which src/CMakeLists.txt only does for the standalone binary.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libretroPackages/cores/hatari.nix      | 30 ++++++++++++++-----
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/hatari.nix b/pkgs/by-name/li/libretroPackages/cores/hatari.nix
index 3e05beef2b68..4ac3e6df4854 100644
--- a/pkgs/by-name/li/libretroPackages/cores/hatari.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/hatari.nix
@@ -1,24 +1,38 @@
 {
   lib,
+  cmake,
   fetchFromGitHub,
   mkLibretroCore,
-  which,
 }:
 mkLibretroCore {
   core = "hatari";
-  version = "0-unstable-2026-07-31";
+  version = "0-unstable-2026-11-06";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "hatari";
-    rev = "92e2874e664be40e1b51b97e0ff925a1aa917f22";
-    hash = "sha256-TwPlz/H0FKHI0wELj5gYTTL2RJIQOwLLIe+UktK3XXI=";
+    rev = "819c2f7fb2e3aaea5ce6a7db99836af3a985fcbd";
+    hash = "sha256-ncPdxJHn9wpRWDwWFEhv6fA5mKIWMlHE15toInOYc0g=";
   };
 
-  extraNativeBuildInputs = [ which ];
-  dontConfigure = true;
-  # zlib is already included in mkLibretroCore as buildInputs
-  makeFlags = [ "EXTERNAL_ZLIB=1" ];
+  extraNativeBuildInputs = [ cmake ];
+
+  # https://github.com/libretro/hatari/blob/819c2f7fb2e3aaea5ce6a7db99836af3a985fcbd/.gitlab-ci-libretro.yml#L10
+  # without ENABLE_STATIC_ZLIB and ENABLE_STATIC_CAPSIMAGE, which would fetch
+  # sources at configure time; zlib comes from mkLibretroCore
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_LIBRETRO" true)
+    (lib.cmakeBool "ENABLE_HATARI" false)
+    (lib.cmakeBool "ENABLE_TOOLS" false)
+  ];
+
+  # src/CMakeLists.txt only links libm into the standalone Hatari binary,
+  # leaving the core with unresolved math symbols
+  env.NIX_LDFLAGS = "-lm";
+
+  makefile = "Makefile";
+
+  postBuild = "cd src";
 
   meta = {
     description = "Port of Hatari to libretro";
