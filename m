From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] nodejs: move `gtest` to `checkInputs`
Date: Mon, 16 Nov 2026 08:24:42 +0000
Message-ID: <588926.patch.325691651105@nixpkgs.nixlore.dev>
In-Reply-To: <588926@nixpkgs.nixlore.dev>
References: <588926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588926/commits/32569165110597dc3d4b503092a50a7d57641667
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not really belong to `buildInputs`.
---
 pkgs/development/web/nodejs/nodejs.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 8d682600afd0..9afcf49766ed 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -163,7 +163,6 @@ let
     inherit temporal_capi;
   })
   // (lib.optionalAttrs useSharedGtestAndHistogram {
-    inherit gtest;
     hdr-histogram = hdrhistogram_c;
   })
   // (lib.optionalAttrs useSharedFFI {
@@ -182,6 +181,10 @@ let
   // (lib.optionalAttrs useSharedZstd {
     inherit zstd;
   });
+  sharedCheckLibDeps = lib.optionalAttrs useSharedGtestAndHistogram {
+    # Only linked into cctest, so only needed when running checks.
+    inherit gtest;
+  };
 
   sharedLibInputs = [ icu ] ++ builtins.attrValues sharedLibDeps;
 
@@ -228,6 +231,10 @@ let
         the final package fixed point, after potential overrides
       */
       self = finalAttrs.finalPackage;
+
+      allSharedLibDeps = sharedLibDeps // lib.optionalAttrs self.doCheck sharedCheckLibDeps;
+      pkgConfigSystemLibInputs =
+        finalAttrs.buildInputs ++ lib.optionals self.doCheck finalAttrs.checkInputs;
     in
     {
       inherit pname version;
@@ -252,10 +259,10 @@ let
         # in config.gypi, i.e. process.config in bin/node, which would keep the
         # -dev outputs in the runtime closure. The cc wrapper already passes these
         # paths, so have pkgconf treat them as system paths and omit them.
-        PKG_CONFIG_SYSTEM_INCLUDE_PATH = lib.makeSearchPathOutput "dev" "include" sharedLibInputs;
+        PKG_CONFIG_SYSTEM_INCLUDE_PATH = lib.makeSearchPathOutput "dev" "include" pkgConfigSystemLibInputs;
         PKG_CONFIG_SYSTEM_LIBRARY_PATH = lib.concatStringsSep ":" [
-          (lib.makeSearchPathOutput "dev" "lib" sharedLibInputs)
-          (lib.makeLibraryPath sharedLibInputs)
+          (lib.makeSearchPathOutput "dev" "lib" pkgConfigSystemLibInputs)
+          (lib.makeLibraryPath pkgConfigSystemLibInputs)
         ];
       }
       // lib.optionalAttrs (!canExecute && !canEmulate) {
@@ -321,7 +328,7 @@ let
       ++ lib.optional useSharedTemporal "--v8-enable-temporal-support"
       ++ lib.optionals (lib.versionOlder version "19") [ "--without-dtrace" ]
       ++ lib.optionals (lib.versionAtLeast version "22") [ "--use-prefix-to-find-headers" ]
-      ++ map (name: "--shared-${name}") (builtins.attrNames sharedLibDeps);
+      ++ map (name: "--shared-${name}") (builtins.attrNames allSharedLibDeps);
 
       configurePlatforms = [ ];
 
@@ -370,6 +377,7 @@ let
       __structuredAttrs = true; # for outputChecks
 
       doCheck = canExecute;
+      checkInputs = builtins.attrValues sharedCheckLibDeps;
 
       # See https://github.com/nodejs/node/issues/22006
       enableParallelChecking = false;
