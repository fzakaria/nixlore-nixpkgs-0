From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: reuse abseil-cpp and libhwy
Date: Wed, 16 Sep 2026 19:17:23 +0000
Message-ID: <563998.patch.adceae547956@nixpkgs.nixlore.dev>
In-Reply-To: <563998@nixpkgs.nixlore.dev>
References: <563998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563998/commits/adceae547956792e6eab6c4f183c784a3e3a92f5
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of building the vendored ones
---
 pkgs/development/web/nodejs/nodejs.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index a60775aab246..a4db0dbca592 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -5,12 +5,14 @@
   fetchpatch2,
   fetchFromGitHub,
   python,
+  abseil-cpp,
   ada,
   brotli,
   c-ares,
   gtest,
   hdrhistogram_c,
   libffiReal,
+  libhwy,
   libuv,
   lief,
   llhttp,
@@ -137,6 +139,7 @@ let
       null;
   # TODO: also handle MIPS flags (mips_arch, mips_fpu, mips_float_abi).
 
+  useSharedAbseilAndHighway = lib.versionAtLeast version "26.9";
   useSharedAdaAndSimd = lib.versionAtLeast version "22.2";
   useSharedFFI = lib.versionAtLeast version "26.1";
   useSharedGtestAndHistogram = lib.versionAtLeast version (
@@ -163,6 +166,10 @@ let
     cares = c-ares;
     http-parser = llhttp;
   }
+  // (lib.optionalAttrs useSharedAbseilAndHighway {
+    abseil = abseil-cpp;
+    highway = libhwy;
+  })
   // (lib.optionalAttrs useSharedAdaAndSimd {
     inherit
       ada
