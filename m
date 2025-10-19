From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lixPackageSets: disable updateScripts for overridden dependencies
Date: Sun, 19 Oct 2025 09:57:41 +0000
Message-ID: <453491.patch.501750b403c2@nixpkgs.nixlore.dev>
In-Reply-To: <453491@nixpkgs.nixlore.dev>
References: <453491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453491/commits/501750b403c227145d99d18cf399e74c127ddc6b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/default.nix | 90 +++++++++++--------
 1 file changed, 55 insertions(+), 35 deletions(-)

diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index c3cc1f9afc2d..633b280985ca 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -29,6 +29,9 @@
   confDir ? "/etc",
 }:
 let
+  # Remove updateScript from a package to prevent redundant updates.
+  removeUpdateScript = pkg: lib.removeAttrs pkg [ "updateScript" ];
+
   makeLixScope =
     {
       attrName,
@@ -57,10 +60,12 @@ let
           boehmgc =
             # TODO: Why is this called `boehmgc-nix_2_3`?
             let
-              boehmgc-nix_2_3 = boehmgc.override {
-                enableLargeConfig = true;
-                initialMarkStackSize = 1048576;
-              };
+              boehmgc-nix_2_3 = removeUpdateScript (
+                boehmgc.override {
+                  enableLargeConfig = true;
+                  initialMarkStackSize = 1048576;
+                }
+              );
             in
             # Since Lix 2.91 does not use boost coroutines, it does not need boehmgc patches either.
             if lib.versionOlder lix-args.version "2.91" then
@@ -73,7 +78,7 @@ let
             else
               boehmgc-nix_2_3;
 
-          aws-sdk-cpp =
+          aws-sdk-cpp = removeUpdateScript (
             (aws-sdk-cpp.override {
               apis = [
                 "s3"
@@ -84,12 +89,15 @@ let
               {
                 # only a stripped down version is build which takes a lot less resources to build
                 requiredSystemFeatures = [ ];
-              };
+              }
+          );
 
-          editline = editline.override {
-            inherit ncurses;
-            enableTermcap = true;
-          };
+          editline = removeUpdateScript (
+            editline.override {
+              inherit ncurses;
+              enableTermcap = true;
+            }
+          );
 
           # NOTE: The `common-*.nix` helpers contain a top-level function which
           # takes the Lix source to build and version information. We use the
@@ -102,40 +110,52 @@ let
             stdenv = lixStdenv;
           };
 
-          nixpkgs-review = nixpkgs-review.override {
-            nix = self.lix;
-          };
+          nixpkgs-review = removeUpdateScript (
+            nixpkgs-review.override {
+              nix = self.lix;
+            }
+          );
 
-          nix-direnv = nix-direnv.override {
-            nix = self.lix;
-          };
+          nix-direnv = removeUpdateScript (
+            nix-direnv.override {
+              nix = self.lix;
+            }
+          );
 
           nix-eval-jobs = self.callPackage (callPackage ./common-nix-eval-jobs.nix nix-eval-jobs-args) {
             stdenv = lixStdenv;
           };
 
-          nix-fast-build = nix-fast-build.override {
-            inherit (self) nix-eval-jobs;
-          };
+          nix-fast-build = removeUpdateScript (
+            nix-fast-build.override {
+              inherit (self) nix-eval-jobs;
+            }
+          );
 
-          nix-serve-ng = lib.pipe (nix-serve-ng.override { nix = self.lix; }) [
-            (haskell.lib.compose.enableCabalFlag "lix")
-            (haskell.lib.compose.overrideCabal (drv: {
-              # https://github.com/aristanetworks/nix-serve-ng/issues/46
-              # Resetting (previous) broken flag since it may be related to C++ Nix
-              broken = lib.versionAtLeast self.lix.version "2.93";
-            }))
-          ];
+          nix-serve-ng = removeUpdateScript (
+            lib.pipe (nix-serve-ng.override { nix = self.lix; }) [
+              (haskell.lib.compose.enableCabalFlag "lix")
+              (haskell.lib.compose.overrideCabal (drv: {
+                # https://github.com/aristanetworks/nix-serve-ng/issues/46
+                # Resetting (previous) broken flag since it may be related to C++ Nix
+                broken = lib.versionAtLeast self.lix.version "2.93";
+              }))
+            ]
+          );
 
-          colmena = colmena.override {
-            nix = self.lix;
-            inherit (self) nix-eval-jobs;
-          };
+          colmena = removeUpdateScript (
+            colmena.override {
+              nix = self.lix;
+              inherit (self) nix-eval-jobs;
+            }
+          );
 
-          nix-update = nix-update.override {
-            nix = self.lix;
-            inherit (self) nixpkgs-review;
-          };
+          nix-update = removeUpdateScript (
+            nix-update.override {
+              nix = self.lix;
+              inherit (self) nixpkgs-review;
+            }
+          );
         };
     };
 
