From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhwy: Extend EMU128 borked status to GCC16 on powerpc64-linux
Date: Wed, 04 Nov 2026 13:40:08 +0000
Message-ID: <583192.patch.a7c8d420dd2c@nixpkgs.nixlore.dev>
In-Reply-To: <583192@nixpkgs.nixlore.dev>
References: <583192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583192/commits/a7c8d420dd2c356d6153cb68b039eea8656614ad
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes failure in highway's own test suite, and >140 failures in libjxl.
---
 .../li/libhwy/extend-broken-emu128-check.patch      | 13 +++++++++++++
 pkgs/by-name/li/libhwy/package.nix                  | 10 ++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/li/libhwy/extend-broken-emu128-check.patch

diff --git a/pkgs/by-name/li/libhwy/extend-broken-emu128-check.patch b/pkgs/by-name/li/libhwy/extend-broken-emu128-check.patch
new file mode 100644
index 000000000000..71e092607987
--- /dev/null
+++ b/pkgs/by-name/li/libhwy/extend-broken-emu128-check.patch
@@ -0,0 +1,13 @@
+diff --git a/hwy/detect_targets.h b/hwy/detect_targets.h
+index 16d59c21..bf5b5ceb 100644
+--- a/hwy/detect_targets.h
++++ b/hwy/detect_targets.h
+@@ -408,7 +408,7 @@
+ // because it affects the fallback target, which must always be enabled. If 1,
+ // we instead choose HWY_SCALAR even without HWY_COMPILE_ONLY_SCALAR being set.
+ #if !defined(HWY_BROKEN_EMU128)  // allow overriding
+-#if (HWY_COMPILER_GCC_ACTUAL && HWY_COMPILER_GCC_ACTUAL < 1600) || \
++#if (HWY_COMPILER_GCC_ACTUAL && HWY_COMPILER_GCC_ACTUAL < @gccMajorVersionWithBorkedEmu128@00) || \
+     defined(HWY_NO_LIBCXX)
+ #define HWY_BROKEN_EMU128 1
+ #else
diff --git a/pkgs/by-name/li/libhwy/package.nix b/pkgs/by-name/li/libhwy/package.nix
index b9b9e612adab..5fd4b0dcdcdb 100644
--- a/pkgs/by-name/li/libhwy/package.nix
+++ b/pkgs/by-name/li/libhwy/package.nix
@@ -6,6 +6,7 @@
   gtest,
   fetchFromGitHub,
   fetchpatch,
+  replaceVars,
   testers,
   nix-update-script,
 }:
@@ -31,6 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./move-contrib-to-its-own-output.patch
 
+    # EMU128 still seems busted w/ GCC16 on at least powerpc64-linux
+    # https://github.com/google/highway/pull/3024
+    # https://github.com/google/highway/pull/3027
+    # Having it as the fallback w/ GCC16 causes >140 failures in libjxl test suite, all goes away with SCALAR
+    (replaceVars ./extend-broken-emu128-check.patch {
+      gccMajorVersionWithBorkedEmu128 =
+        if (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian) then "17" else "16";
+    })
+
     # backport GCC 16/aarch64 fix
     (fetchpatch {
       url = "https://github.com/google/highway/commit/8a0da774fe6b3f9ab02f5f33e763b8c2133f38fc.patch";
