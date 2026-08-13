From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] gccNGPackages.gcc: Set --enable-host-* explicitly
Date: Thu, 13 Aug 2026 01:39:26 +0000
Message-ID: <552087.patch.830f73c651fc@nixpkgs.nixlore.dev>
In-Reply-To: <552087@nixpkgs.nixlore.dev>
References: <552087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552087/commits/830f73c651fca8973603bcaed2f87e6765c213e4
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC got confused about target and host, but we don't want our host
platform preference to be lost, so we better do this.
---
 .../compilers/gcc/ng/common/gcc/default.nix        | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
index 00695e241a2b..1e6a711b9acc 100644
--- a/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/gcc/default.nix
@@ -37,11 +37,10 @@
   libbacktrace,
   autoreconfHook269,
   bintools,
-  # Build the shared runtime libraries, and so have the driver's specs emit
-  # `-lgcc_s`. Derived the way the monolithic build derives it, including its
-  # exclusion of Cygwin: there the specs would also emit `-lgcc_eh`, and no
-  # stage of this package set produces one, so every C++ link performed while
-  # building the libc fails on a library that does not exist.
+  enableShared ? stdenv.hostPlatform.hasSharedLibraries,
+  # Whether the driver's specs emit `-lgcc_s`. Derived as the monolithic build
+  # derives it, Cygwin excluded: there they would also emit `-lgcc_eh`, which no
+  # stage of this package set produces.
   enableTargetShared ? stdenv.targetPlatform.hasSharedLibraries && !stdenv.targetPlatform.isCygwin,
 }:
 let
@@ -296,10 +295,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-install-libiberty"
     "--disable-multilib"
     "--disable-nls"
-    # Derived rather than forced off: the driver's specs only emit `-lgcc_s`
-    # for a target that has shared libraries, so hardcoding this leaves every
-    # throwing C++ program unlinkable even though `libgcc_s.so` is built and
-    # findable. Same predicate the monolithic build uses.
+    (lib.enableFeature enableShared "host-shared")
     (lib.enableFeature enableTargetShared "shared")
     "--enable-default-pie"
     "--enable-languages=${
