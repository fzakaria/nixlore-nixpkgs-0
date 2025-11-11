From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: set a default location for configuration argument for better diagnostics
Date: Tue, 11 Nov 2025 20:26:46 +0000
Message-ID: <460762.patch.b73f5d2cf369@nixpkgs.nixlore.dev>
In-Reply-To: <460762@nixpkgs.nixlore.dev>
References: <460762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460762/commits/b73f5d2cf3695e5cd045d54626d988abd6e455c6
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, if the module passed into release.nix was inline, any
diagnostics would report that release.nix itself was the source of the
warnings, which is subpar UX at best.
---
 nixos/release.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 0fcc22981be5..436ea6a16242 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -28,6 +28,8 @@ with import ../pkgs/top-level/release-lib.nix { inherit supportedSystems; };
 
 let
 
+  configuration' = lib.setDefaultModuleLocation "<argument to nixos/release.nix>" configuration;
+
   version = fileContents ../.version;
   versionSuffix =
     (if stableBranch then "." else "pre") + "${toString nixpkgs.revCount}.${nixpkgs.shortRev}";
@@ -84,7 +86,7 @@ let
     };
 
   makeModules = module: rest: [
-    configuration
+    configuration'
     versionModule
     module
     rest
@@ -335,7 +337,7 @@ rec {
       (import lib/eval-config.nix {
         inherit system;
         modules = [
-          configuration
+          configuration'
           versionModule
           ./maintainers/scripts/ec2/amazon-image.nix
         ];
@@ -352,7 +354,7 @@ rec {
       (import lib/eval-config.nix {
         inherit system;
         modules = [
-          configuration
+          configuration'
           versionModule
           ./maintainers/scripts/ec2/amazon-image-zfs.nix
         ];
@@ -376,7 +378,7 @@ rec {
           (import lib/eval-config.nix {
             inherit system;
             modules = [
-              configuration
+              configuration'
               versionModule
               ./maintainers/scripts/incus/incus-container-image.nix
             ];
@@ -400,7 +402,7 @@ rec {
           (import lib/eval-config.nix {
             inherit system;
             modules = [
-              configuration
+              configuration'
               versionModule
               ./maintainers/scripts/incus/incus-container-image.nix
             ];
@@ -424,7 +426,7 @@ rec {
           (import lib/eval-config.nix {
             inherit system;
             modules = [
-              configuration
+              configuration'
               versionModule
               ./maintainers/scripts/incus/incus-virtual-machine-image.nix
             ];
@@ -448,7 +450,7 @@ rec {
           (import lib/eval-config.nix {
             inherit system;
             modules = [
-              configuration
+              configuration'
               versionModule
               ./maintainers/scripts/incus/incus-virtual-machine-image.nix
             ];
