From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] nodejs: fix shared dependencies
Date: Sat, 21 Mar 2026 14:59:24 +0000
Message-ID: <501962.patch.2e2583028dcf@nixpkgs.nixlore.dev>
In-Reply-To: <501962@nixpkgs.nixlore.dev>
References: <501962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501962/commits/2e2583028dcfecaea41e00fe4148e77fc3cdafd0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 111 ++++++++++++++-----------
 pkgs/development/web/nodejs/v24.nix    |   5 ++
 2 files changed, 67 insertions(+), 49 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 09df27d56b1e..85d23acf50a4 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -8,10 +8,13 @@
   ada,
   brotli,
   c-ares,
+  gtest,
+  hdrhistogram_c,
   libuv,
   lief,
   llhttp,
   merve,
+  nbytes,
   nghttp2,
   nghttp3,
   ngtcp2,
@@ -124,55 +127,65 @@ let
       null;
   # TODO: also handle MIPS flags (mips_arch, mips_fpu, mips_float_abi).
 
-  useSharedAdaAndSimd = !stdenv.hostPlatform.isStatic && lib.versionAtLeast version "22.2";
-  useSharedLief = !stdenv.hostPlatform.isStatic && lib.versionAtLeast version "25.6";
-  useSharedMerve = !stdenv.hostPlatform.isStatic && lib.versionAtLeast version "25.6.1";
-  useSharedSQLite = !stdenv.hostPlatform.isStatic && lib.versionAtLeast version "22.5";
-  useSharedZstd = !stdenv.hostPlatform.isStatic && lib.versionAtLeast version "22.15";
-
-  sharedLibDeps =
-    (lib.optionalAttrs (!stdenv.hostPlatform.isStatic) {
-      inherit
-        brotli
-        libuv
-        nghttp3
-        ngtcp2
-        openssl
-        uvwasi
-        zlib
-        ;
-      cares = c-ares;
-      http-parser = llhttp;
-      nghttp2 = nghttp2.overrideAttrs {
-        patches = [
-          (fetchpatch2 {
-            url = "https://github.com/nghttp2/nghttp2/commit/7784fa979d0bcf801a35f1afbb25fb048d815cd7.patch?full_index=1";
-            hash = "sha256-RG87Qifjpl7HTP9ac2JwHj2XAbDlFgOpAnpZX3ET6gU=";
-            excludes = [ "lib/includes/nghttp2/nghttp2.h" ];
-            revert = true;
-          })
-        ];
-      };
-    })
-    // (lib.optionalAttrs useSharedAdaAndSimd {
-      inherit
-        ada
-        simdjson
-        ;
-      simdutf = if lib.versionAtLeast version "25" then simdutf else simdutf_6;
-    })
-    // (lib.optionalAttrs useSharedSQLite {
-      inherit sqlite;
-    })
-    // (lib.optionalAttrs useSharedLief {
-      inherit lief;
-    })
-    // (lib.optionalAttrs useSharedMerve {
-      inherit merve;
-    })
-    // (lib.optionalAttrs useSharedZstd {
-      inherit zstd;
-    });
+  useSharedAdaAndSimd = lib.versionAtLeast version "22.2";
+  useSharedGtestAndHistogram = lib.versionAtLeast version (
+    if majorVersion == 24 then "24.14.0" else "25.4"
+  );
+  useSharedNBytes = lib.versionAtLeast version (if majorVersion == 24 then "24.14.0" else "25.5");
+  useSharedLief = lib.versionAtLeast version "25.6";
+  useSharedMerve = lib.versionAtLeast version (if majorVersion == 24 then "24.14.0" else "25.6.1");
+  useSharedSQLite = lib.versionAtLeast version "22.5";
+  useSharedZstd = lib.versionAtLeast version "22.15";
+
+  sharedLibDeps = {
+    inherit
+      brotli
+      libuv
+      nghttp3
+      ngtcp2
+      openssl
+      uvwasi
+      zlib
+      ;
+    cares = c-ares;
+    http-parser = llhttp;
+    nghttp2 = nghttp2.overrideAttrs {
+      patches = [
+        (fetchpatch2 {
+          url = "https://github.com/nghttp2/nghttp2/commit/7784fa979d0bcf801a35f1afbb25fb048d815cd7.patch?full_index=1";
+          hash = "sha256-RG87Qifjpl7HTP9ac2JwHj2XAbDlFgOpAnpZX3ET6gU=";
+          excludes = [ "lib/includes/nghttp2/nghttp2.h" ];
+          revert = true;
+        })
+      ];
+    };
+  }
+  // (lib.optionalAttrs useSharedAdaAndSimd {
+    inherit
+      ada
+      simdjson
+      ;
+    simdutf = if lib.versionAtLeast version "25" then simdutf else simdutf_6;
+  })
+  // (lib.optionalAttrs useSharedSQLite {
+    inherit sqlite;
+  })
+  // (lib.optionalAttrs useSharedGtestAndHistogram {
+    inherit gtest;
+    hdr-histogram = hdrhistogram_c;
+  })
+  // (lib.optionalAttrs useSharedLief {
+    inherit lief;
+  })
+  // (lib.optionalAttrs useSharedNBytes {
+    inherit nbytes;
+  })
+  // (lib.optionalAttrs useSharedMerve {
+    inherit merve;
+  })
+  // (lib.optionalAttrs useSharedZstd {
+    inherit zstd;
+  });
 
   copyLibHeaders = map (name: "${lib.getDev sharedLibDeps.${name}}/include/*") (
     builtins.attrNames sharedLibDeps
diff --git a/pkgs/development/web/nodejs/v24.nix b/pkgs/development/web/nodejs/v24.nix
index 872cbd4bf222..17f80bde081e 100644
--- a/pkgs/development/web/nodejs/v24.nix
+++ b/pkgs/development/web/nodejs/v24.nix
@@ -63,6 +63,11 @@ buildNodejs {
         hash = "sha256-4cr94fsJrq5iCAHOf60wJQQkP/K2YWYY5W7GHs8Sbxg=";
         includes = [ "test/*" ];
       })
+      (fetchpatch2 {
+        url = "https://github.com/nodejs/node/commit/59a522af24173b244cb86829de145d46b143a45c.patch?full_index=1";
+        hash = "sha256-mjxl4rIio8lgjvxqfKrVwdhOUHUUDH2PMh0n8BowXIQ=";
+        includes = [ "src/*" ];
+      })
     ]
     ++ gypPatches
     ++ lib.optionals (!stdenv.buildPlatform.isDarwin) [
