From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] newlib-cygwin: declare the thread model and mark the headers-only build
Date: Thu, 13 Aug 2026 01:39:21 +0000
Message-ID: <552087.patch.959b3fe57e8e@nixpkgs.nixlore.dev>
In-Reply-To: <552087@nixpkgs.nixlore.dev>
References: <552087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552087/commits/959b3fe57e8e12bae3e76162d0ae10331439ecf8
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has to be done for all libcs that are used with GCC NG. See the
comments for further details.

Also update the comments on other libcs, which had gotten redundant.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/mu/musl/package.nix              |  8 ++++---
 .../gcc/ng/common/libgcc/default.nix          | 24 +++++++++++++------
 pkgs/development/libraries/glibc/common.nix   |  8 ++++---
 pkgs/os-specific/bsd/netbsd/pkgs/libc.nix     |  7 +++---
 .../cygwin/newlib-cygwin/default.nix          | 17 ++++++++++++-
 5 files changed, 47 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index 3cfdae35710a..a8a59d9fe26a 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -177,9 +177,11 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     linuxHeaders = linuxHeaders;
 
-    # musl's threads are POSIX threads. `libgcc` and `libstdc++` have to be
-    # configured for the same threading model as each other, so rather than
-    # have each guess, they take it from the libc they are built against.
+    # musl's threads are POSIX threads.
+    #
+    # See the comment on `threadModel` in
+    # pkgs/development/compilers/gcc/ng/common/libgcc/default.nix for further
+    # details.
     threadModel = "posix";
   };
 
diff --git a/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix b/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
index 27bd39f16be0..fd064211bf10 100644
--- a/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libgcc/default.nix
@@ -54,13 +54,23 @@ let
   # there rather than guess — and pass it on in `passthru` so that `libstdcxx`,
   # which has to agree, reads the same answer instead of probing for its own.
   #
-  # This is what makes the bootstrap build single-threaded without being told
-  # to be: a headers-only package declares no `threadModel`, and a real libc
-  # does. That build exists only to get the libc built and is thrown away
-  # afterwards, so there is nothing to be gained from threading it, and plenty
-  # to go wrong: `gthr-posix.h` includes `<pthread.h>` unconditionally, which
-  # at that point is either absent or a stand-in for a libc that does not exist
-  # yet.
+  # A headers-only package declares no `threadModel`, and a real libc does.
+  # That build exists only to get the libc built and is thrown away afterwards,
+  # so there is nothing to be gained from threading it, and plenty to go wrong:
+  # `gthr-posix.h` includes `<pthread.h>` unconditionally, which at that point
+  # is either absent or a stand-in for a libc that does not exist yet.
+  #
+  # If, in the future, we ever wish to use the headers-only build to avoid
+  # building those other libraries twice (other distros sometimes do this), we
+  # would declare the threading model unconditonally, and then there would be
+  # more cyclic symbol-level dependencies between them and us.
+  #
+  # libgcc (and libstdc++) read this attribute rather than probing the
+  # compiler, which in a split package set is configured separately from the
+  # runtimes and so can disagree. Only if we switched `cc-wrapper` to give GCC
+  # "spec files" (more powerful than CLI flags) would be be able to get the
+  # compiler `-v` flag correct with respect to the libraries it happend to be
+  # wrapped with.
   threadModel = if libc == null then "single" else libc.threadModel or "single";
 in
 
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 6ce41321494e..ab48390cc82f 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -279,9 +279,11 @@ stdenv.mkDerivation (
       inherit version;
       minorRelease = version;
 
-      # glibc's threads are POSIX threads. `libgcc` and `libstdc++` have to be
-      # configured for the same threading model as each other, so rather than
-      # have each guess, they take it from the libc they are built against.
+      # glibc's threads are POSIX threads.
+      #
+      # See the comment on `threadModel` in
+      # pkgs/development/compilers/gcc/ng/common/libgcc/default.nix for further
+      # details.
       threadModel = "posix";
     };
   }
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix b/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
index a67bc775f92e..a916abecc588 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/libc.nix
@@ -48,9 +48,10 @@ symlinkJoin {
   '';
 
   # NetBSD's threads are POSIX threads — `libpthread` is joined in above.
-  # `libgcc` and `libstdc++` have to be configured for the same threading model
-  # as each other, so rather than have each guess, they take it from the libc
-  # they are built against.
+  #
+  # See the comment on `threadModel` in
+  # pkgs/development/compilers/gcc/ng/common/libgcc/default.nix for further
+  # details.
   passthru.threadModel = "posix";
 
   meta.platforms = lib.platforms.netbsd;
diff --git a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
index 86420948acf6..c647a1999f19 100644
--- a/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
+++ b/pkgs/os-specific/cygwin/newlib-cygwin/default.nix
@@ -52,7 +52,22 @@
       !headersOnly && stdenvNoLibc.hostPlatform != stdenvNoLibc.buildPlatform
     ) ./fix-cross.patch;
 
-    passthru.w32api = if headersOnly then w32api-headers else w32api;
+    passthru = {
+      w32api = if headersOnly then w32api-headers else w32api;
+
+      # The headers-only build is the stand-in used to bootstrap a toolchain
+      # before this package itself exists. Runtimes built against it can
+      # compile, but there is nothing here to link against.
+      inherit headersOnly;
+    }
+    # Cygwin's threads are POSIX threads.
+    #
+    # See the comment on `threadModel` in
+    # pkgs/development/compilers/gcc/ng/common/libgcc/default.nix for further
+    # details.
+    // lib.optionalAttrs (!headersOnly) {
+      threadModel = "posix";
+    };
 
     meta = {
       homepage = "https://cygwin.com/";
