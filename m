From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xeve: 0.5.1 -> 0.7.0
Date: Sun, 09 Aug 2026 12:17:44 +0000
Message-ID: <550765.patch.2a29d282d5ae@nixpkgs.nixlore.dev>
In-Reply-To: <550765@nixpkgs.nixlore.dev>
References: <550765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550765/commits/2a29d282d5ae968afa9697109c82f6880ac4ee3d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...txt-Disable-static-linking-on-Darwin.patch | 27 ----------
 .../0002-sse2neon-Cast-to-variable-type.patch | 27 ----------
 pkgs/by-name/xe/xeve/package.nix              | 50 +------------------
 3 files changed, 2 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/by-name/xe/xeve/0001-CMakeLists.txt-Disable-static-linking-on-Darwin.patch
 delete mode 100644 pkgs/by-name/xe/xeve/0002-sse2neon-Cast-to-variable-type.patch

diff --git a/pkgs/by-name/xe/xeve/0001-CMakeLists.txt-Disable-static-linking-on-Darwin.patch b/pkgs/by-name/xe/xeve/0001-CMakeLists.txt-Disable-static-linking-on-Darwin.patch
deleted file mode 100644
index 7f4c49562bdc..000000000000
--- a/pkgs/by-name/xe/xeve/0001-CMakeLists.txt-Disable-static-linking-on-Darwin.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From f3927c3cb05ffc77f62026bafd7cea1d25de1e72 Mon Sep 17 00:00:00 2001
-From: toonn <toonn@toonn.io>
-Date: Tue, 2 Jul 2024 19:23:11 +0200
-Subject: [PATCH 1/2] CMakeLists.txt: Disable static linking on Darwin
-
----
- CMakeLists.txt | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index e0873d5..1d639c4 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -64,7 +64,9 @@ if(NOT ARM)
- else()
-   add_definitions(-DARM=1)
-   set (CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -flax-vector-conversions")
--  set(CMAKE_EXE_LINKER_FLAGS "-static")
-+  if(NOT "${CMAKE_SYSTEM_NAME}" STREQUAL "Darwin")
-+    set(CMAKE_EXE_LINKER_FLAGS "-static")
-+  endif()
- endif()
- message("ARM=${ARM}")
- 
--- 
-2.44.1
-
diff --git a/pkgs/by-name/xe/xeve/0002-sse2neon-Cast-to-variable-type.patch b/pkgs/by-name/xe/xeve/0002-sse2neon-Cast-to-variable-type.patch
deleted file mode 100644
index b9a9995c8e2e..000000000000
--- a/pkgs/by-name/xe/xeve/0002-sse2neon-Cast-to-variable-type.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From d1a480867c0778ee46ff0213e2b1e494afcb67fc Mon Sep 17 00:00:00 2001
-From: toonn <toonn@toonn.io>
-Date: Mon, 1 Jul 2024 15:19:37 +0200
-Subject: [PATCH 2/2] sse2neon: Cast to variable type
-
-The `__m128d` type corresponds to `float32x4_t` or `float64x2_t`
-depending on the platform. The cast cannot explicitly use either type.
----
- src_base/neon/sse2neon.h | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src_base/neon/sse2neon.h b/src_base/neon/sse2neon.h
-index 490c0a4..3290fa3 100644
---- a/src_base/neon/sse2neon.h
-+++ b/src_base/neon/sse2neon.h
-@@ -6003,7 +6003,7 @@ FORCE_INLINE void _mm_storeu_si32(void *p, __m128i a)
- FORCE_INLINE void _mm_stream_pd(double *p, __m128d a)
- {
- #if __has_builtin(__builtin_nontemporal_store)
--    __builtin_nontemporal_store(a, (float32x4_t *) p);
-+    __builtin_nontemporal_store(a, (__m128d *) p);
- #elif defined(__aarch64__)
-     vst1q_f64(p, vreinterpretq_f64_m128d(a));
- #else
--- 
-2.44.1
-
diff --git a/pkgs/by-name/xe/xeve/package.nix b/pkgs/by-name/xe/xeve/package.nix
index 0b478314be39..71153bc92fb0 100644
--- a/pkgs/by-name/xe/xeve/package.nix
+++ b/pkgs/by-name/xe/xeve/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch2,
   gitUpdater,
   stdenv,
   cmake,
@@ -9,43 +8,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xeve";
-  version = "0.5.1";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "mpeg5";
     repo = "xeve";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/DcYv2fInr8MN1wpOgJHcFWEvW//7SIXccheRfeaTHM=";
+    hash = "sha256-QA9+0PsPyg3gQYR2TpIO1nwL5H/BFpOtCX8xBQ4Qjmg=";
   };
 
-  patches =
-    map fetchpatch2 [
-      {
-        url = "https://github.com/mpeg5/xeve/commit/954ed6e0494cd2438fd15c717c0146e88e582b33.patch?full_index=1";
-        hash = "sha256-//NtOUm1fqPFvOM955N6gF+QgmOdmuVunwx/3s/G/J8=";
-      }
-      {
-        url = "https://github.com/mpeg5/xeve/commit/07a6f2a6d13dfaa0f73c3752f8cd802c251d8252.patch?full_index=1";
-        hash = "sha256-P9J7Y9O/lb/MSa5oCfft7z764AbLBLZnMmrmPEZPcws=";
-      }
-      {
-        url = "https://github.com/mpeg5/xeve/commit/0a0f3bd397161253b606bdbeaa518fbe019d24e1.patch?full_index=1";
-        hash = "sha256-PoZpE64gWkTUS4Q+SK+DH1I1Ac0UEzwwnlvpYN16hsI=";
-      }
-      {
-        url = "https://github.com/mpeg5/xeve/commit/e029f1619ecedbda152b8680641fa10eea9eeace.patch?full_index=1";
-        hash = "sha256-ooIBzNtGSjDgYvTzA8T0KB+QzsUiy14mPpoRqrHF3Pg=";
-      }
-    ]
-    ++ [
-      # Backport to 0.5.0 of upstream patch c564ac77c103dbba472df3e13f4733691fd499ed
-      ./0001-CMakeLists.txt-Disable-static-linking-on-Darwin.patch
-
-      # Rejected upstream, can be dropped when a fix for
-      # https://github.com/mpeg5/xeve/pull/123 is in a version bump.
-      ./0002-sse2neon-Cast-to-variable-type.patch
-    ];
-
   postPatch = ''
     echo v$version > version.txt
   '';
@@ -60,23 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     optional isAarch64 (cmakeBool "ARM" true)
     ++ optional isDarwin (cmakeFeature "CMAKE_SYSTEM_NAME" "Darwin");
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    map (w: "-Wno-" + w) [
-      # Patch addressing an if without a body was rejected upstream, third
-      # line-based comment in this thread, https://github.com/mpeg5/xeve/pull/122#pullrequestreview-2187744305
-      # Evaluate on version bump whether still necessary.
-      "empty-body"
-
-      # Evaluate on version bump whether still necessary.
-      "parentheses-equality"
-      "unknown-warning-option"
-
-      # Fixed upstream in 325fd9f94f3fdf0231fa931a31ebb72e63dc3498 but might
-      # change behavior, therefore opted to leave it out for now.
-      "for-loop-analysis"
-    ]
-  );
-
   postInstall = ''
     ln $dev/include/xeve/* $dev/include/
   '';
