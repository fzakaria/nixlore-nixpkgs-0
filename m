From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] cudaPackages.buildRedist: conditionally use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:26 +0000
Message-ID: <585270.patch.d98d5ed20bf0@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/d98d5ed20bf0aa7ad55c99caac3f8ce1167fae06
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../cuda-modules/buildRedist/default.nix        | 17 ++++++++++++-----
 pkgs/development/cuda-modules/default.nix       |  1 +
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/cuda-modules/buildRedist/default.nix b/pkgs/development/cuda-modules/buildRedist/default.nix
index ad41a8a1c03b..44b38fcdcc39 100644
--- a/pkgs/development/cuda-modules/buildRedist/default.nix
+++ b/pkgs/development/cuda-modules/buildRedist/default.nix
@@ -20,6 +20,7 @@
   stdenv,
   stdenvNoCC,
   zstd,
+  pkgConfigCheckHook,
   testers,
 }:
 let
@@ -147,6 +148,7 @@ extendMkDerivation {
       # Checking
       doInstallCheck ? true,
       allowFHSReferences ? false,
+      nativeInstallCheckInputs ? [ ],
 
       # Fixups
       appendRunpaths ? [ ],
@@ -375,6 +377,16 @@ extendMkDerivation {
             "${getDev removeStubsFromRunpathHook}"
         '';
 
+      # most redist .pc files supply the first two digits yet our $version
+      # often has three digits
+      dontPkgConfigCheckVersion = true;
+      ${if meta ? pkgConfigModules then "pkgConfigModules" else null} = meta.pkgConfigModules;
+      nativeInstallCheckInputs =
+        lib.optionals (meta ? pkgConfigModules) [
+          pkgConfigCheckHook
+        ]
+        ++ nativeInstallCheckInputs;
+
       passthru = passthru // {
         inherit redistName release;
 
@@ -400,11 +412,6 @@ extendMkDerivation {
             cmake-config = testers.hasCmakeConfigModules {
               package = finalAttrs.finalPackage;
             };
-          }
-          // optionalAttrs (meta ? pkgConfigModules) {
-            pkg-config = testers.hasPkgConfigModules {
-              package = finalAttrs.finalPackage;
-            };
           };
 
         # NOTE: Downstream may expand this to include other outputs, but they must remember to set the appropriate
diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
index d003954ec587..76a1386ed09e 100644
--- a/pkgs/development/cuda-modules/default.nix
+++ b/pkgs/development/cuda-modules/default.nix
@@ -144,6 +144,7 @@ let
           stdenv
           stdenvNoCC
           zstd
+          pkgConfigCheckHook
           testers
           ;
         inherit (finalCudaPackages)
