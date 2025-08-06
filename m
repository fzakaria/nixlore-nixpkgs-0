From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scotch: fix static and musl builds
Date: Wed, 06 Aug 2025 23:10:51 +0000
Message-ID: <431612.patch.0a9433bc44cb@nixpkgs.nixlore.dev>
In-Reply-To: <431612@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612/commits/0a9433bc44cb594e470a163f71d6a3dd5ca17506
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scotch/musl.patch  | 32 ++++++++++++++++++++++++++++++
 pkgs/by-name/sc/scotch/package.nix | 20 +++++++++++++++----
 2 files changed, 48 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/sc/scotch/musl.patch

diff --git a/pkgs/by-name/sc/scotch/musl.patch b/pkgs/by-name/sc/scotch/musl.patch
new file mode 100644
index 000000000000..f6d878ba108b
--- /dev/null
+++ b/pkgs/by-name/sc/scotch/musl.patch
@@ -0,0 +1,32 @@
+diff --git a/src/libscotch/common.h b/src/libscotch/common.h
+index 5694da3..d94a76f 100644
+--- a/src/libscotch/common.h
++++ b/src/libscotch/common.h
+@@ -80,6 +80,11 @@
+ #endif /* COMMON_TIMING_OLD */
+ #endif /* COMMON_OS_MACOS */
+ 
++#ifdef COMMON_PTHREAD_AFFINITY_LINUX
++#define _GNU_SOURCE
++#include <sched.h>
++#endif /* COMMON_PTHREAD_AFFINITY_LINUX */
++
+ #ifdef COMMON_OS_WINDOWS
+ #include            <io.h>                        /* For _pipe ()              */
+ #include            <fcntl.h>                     /* Fow Windows _pipe () call */
+diff --git a/src/libscotch/common_thread.c b/src/libscotch/common_thread.c
+index 1134a2c..53ad285 100644
+--- a/src/libscotch/common_thread.c
++++ b/src/libscotch/common_thread.c
+@@ -51,11 +51,6 @@
+ 
+ #define SCOTCH_COMMON_THREAD
+ 
+-#ifdef COMMON_PTHREAD_AFFINITY_LINUX
+-#define _GNU_SOURCE
+-#include <sched.h>
+-#endif /* COMMON_PTHREAD_AFFINITY_LINUX */
+-
+ #include "module.h"
+ #include "common.h"
+ #include "common_thread.h"
diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
index a2097393abbd..40e0fc62e1d7 100644
--- a/pkgs/by-name/sc/scotch/package.nix
+++ b/pkgs/by-name/sc/scotch/package.nix
@@ -10,6 +10,7 @@
   stdenv,
   zlib,
   xz,
+  withPtScotch ? !stdenv.hostPlatform.isMusl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,28 +25,39 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AtpaBxgV9EamkAlvH9psp+K0o923EhSu6LQA89qyG3w=";
   };
 
+  patches = [
+    ./musl.patch
+  ];
+
   outputs = [
     "bin"
     "dev"
     "out"
   ];
 
-  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "BUILD_PTSCOTCH" withPtScotch)
+  ];
 
   nativeBuildInputs = [
     cmake
     gfortran
+    bison
+    flex
+  ]
+  ++ lib.optionals withPtScotch [
+    mpi
   ];
 
   buildInputs = [
-    bison
     bzip2
-    mpi
-    flex
     xz
     zlib
   ];
 
+  strictDeps = true;
+
   meta = {
     description = "Graph and mesh/hypergraph partitioning, graph clustering, and sparse matrix ordering";
     longDescription = ''
