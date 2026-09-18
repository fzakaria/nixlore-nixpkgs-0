From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: use shared simdutf only on versions that do not force-use the vendored one
Date: Fri, 18 Sep 2026 17:05:01 +0000
Message-ID: <564657.patch.eaed4506c460@nixpkgs.nixlore.dev>
In-Reply-To: <564657@nixpkgs.nixlore.dev>
References: <564657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564657/commits/eaed4506c4606187e46c8779897a8c6fd9b10d14
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 29 ++++++--------------------
 1 file changed, 6 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index a4db0dbca592..c604603382dd 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -24,26 +24,6 @@
   openssl,
   simdjson,
   simdutf,
-  simdutf_6 ? (
-    simdutf.overrideAttrs (
-      {
-        version = "6.5.0";
-
-        src = fetchFromGitHub {
-          owner = "simdutf";
-          repo = "simdutf";
-          rev = "v6.5.0";
-          hash = "sha256-bZ4r62GMz2Dkd3fKTJhelitaA8jUBaDjG6jOysEg8Nk=";
-        };
-      }
-      // (lib.optionalAttrs stdenv.buildPlatform.isDarwin {
-        # Fix build on darwin
-        postPatch = ''
-          substituteInPlace tools/CMakeLists.txt --replace-fail '-Wl,--gc-sections' ""
-        '';
-      })
-    )
-  ),
   sqlite,
   temporal_capi,
   uvwasi,
@@ -140,7 +120,8 @@ let
   # TODO: also handle MIPS flags (mips_arch, mips_fpu, mips_float_abi).
 
   useSharedAbseilAndHighway = lib.versionAtLeast version "26.9";
-  useSharedAdaAndSimd = lib.versionAtLeast version "22.2";
+  useSharedAdaAndSimdjson = lib.versionAtLeast version "22.2";
+  useSharedSimdutf = lib.versionAtLeast version "26.10";
   useSharedFFI = lib.versionAtLeast version "26.1";
   useSharedGtestAndHistogram = lib.versionAtLeast version (
     if majorVersion == "24" then "24.14.0" else "25.4"
@@ -170,12 +151,14 @@ let
     abseil = abseil-cpp;
     highway = libhwy;
   })
-  // (lib.optionalAttrs useSharedAdaAndSimd {
+  // (lib.optionalAttrs useSharedAdaAndSimdjson {
     inherit
       ada
       simdjson
       ;
-    simdutf = if lib.versionAtLeast version "25" then simdutf else simdutf_6;
+  })
+  // (lib.optionalAttrs useSharedSimdutf {
+    inherit simdutf;
   })
   // (lib.optionalAttrs useSharedSQLite {
     inherit sqlite;
