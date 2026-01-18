From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavpack: 5.8.1 -> 5.9.0
Date: Sun, 18 Jan 2026 21:00:05 +0000
Message-ID: <481427.patch.e39eb5c9d5d0@nixpkgs.nixlore.dev>
In-Reply-To: <481427@nixpkgs.nixlore.dev>
References: <481427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481427/commits/e39eb5c9d5d00036d2e28b77f43e73135c0d0ccf
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/dbry/WavPack/releases/tag/5.9.0
---
 .../Fix-autoreconf-with-gettext-0.25.patch    | 48 -------------------
 pkgs/by-name/wa/wavpack/package.nix           |  6 +--
 2 files changed, 2 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/wa/wavpack/Fix-autoreconf-with-gettext-0.25.patch

diff --git a/pkgs/by-name/wa/wavpack/Fix-autoreconf-with-gettext-0.25.patch b/pkgs/by-name/wa/wavpack/Fix-autoreconf-with-gettext-0.25.patch
deleted file mode 100644
index 770f3a996724..000000000000
--- a/pkgs/by-name/wa/wavpack/Fix-autoreconf-with-gettext-0.25.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From ae8d7708e8e28b0d32ef00d18dbd65ed93853811 Mon Sep 17 00:00:00 2001
-From: Alyssa Ross <hi@alyssa.is>
-Date: Fri, 27 Jun 2025 12:27:58 +0200
-Subject: [PATCH] Fix autoreconf with gettext 0.25
-
-Since gettext 0.25, the AM_ICONV macro is installed into the m4
-directory, so we need to add that autoconf config directory.  We also
-need to make sure autoreconf recognizes that it needs to run autopoint
-to install the gettext macros, which it does heuristically by checking
-whether AM_GNU_GETTEXT_VERSION is used, so add that and the minimum
-amount of other stuff required to make it happy.  The version of
-gettext we say we use shouldn't matter, so I just went with the
-version in ubuntu:latest since that's what CI uses.
-
-Link: https://github.com/dbry/WavPack/pull/205
----
- Makefile.am  | 2 ++
- configure.ac | 3 +++
- 2 files changed, 5 insertions(+)
-
-diff --git a/Makefile.am b/Makefile.am
-index ec20499..6c18f61 100644
---- a/Makefile.am
-+++ b/Makefile.am
-@@ -1,3 +1,5 @@
-+SUBDIRS =
-+
- pkgconfigdir = $(libdir)/pkgconfig
- pkgconfig_DATA = wavpack.pc
- 
-diff --git a/configure.ac b/configure.ac
-index e35bb72..7fb0ebb 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -2,7 +2,10 @@ dnl wavpack 5.8.1 configure.ac
- 
- AC_INIT([wavpack], [5.8.1], [bryant@wavpack.com])
- AC_CONFIG_SRCDIR([src/pack.c])
-+AC_CONFIG_MACRO_DIRS([m4])
- AM_INIT_AUTOMAKE([-Wall 1.15 serial-tests subdir-objects foreign no-dist-gzip dist-xz])
-+AM_GNU_GETTEXT_VERSION([0.21])
-+AM_GNU_GETTEXT([external])
- AM_MAINTAINER_MODE
- 
- LIBWAVPACK_MAJOR=5
--- 
-2.49.0
-
diff --git a/pkgs/by-name/wa/wavpack/package.nix b/pkgs/by-name/wa/wavpack/package.nix
index 34f776249442..6bf2155ddf7c 100644
--- a/pkgs/by-name/wa/wavpack/package.nix
+++ b/pkgs/by-name/wa/wavpack/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wavpack";
-  version = "5.8.1";
+  version = "5.9.0";
 
   enableParallelBuilding = true;
 
@@ -23,11 +23,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dbry";
     repo = "WavPack";
     rev = finalAttrs.version;
-    hash = "sha256-V9jRIuDpZYIBohJRouGr2TI32BZMXSNVfavqPl56YO0=";
+    hash = "sha256-bG2RGYoJyNX2NObccA3TF1O0Lj/R531hlm/CiNCOCmM=";
   };
 
-  patches = [ ./Fix-autoreconf-with-gettext-0.25.patch ];
-
   outputs = [
     "out"
     "dev"
