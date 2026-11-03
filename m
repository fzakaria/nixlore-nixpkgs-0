From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] apptainer: add tests.overridden-nixos; apptainer-overridden-nixos: fix spelling
Date: Tue, 03 Nov 2026 00:15:26 +0000
Message-ID: <582485.patch.b2d36c4dad39@nixpkgs.nixlore.dev>
In-Reply-To: <582485@nixpkgs.nixlore.dev>
References: <582485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582485/commits/b2d36c4dad393c9f9d565ddf93ebd860cbddaccc
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apptainer/package.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 25 insertions(+)

diff --git a/pkgs/by-name/ap/apptainer/package.nix b/pkgs/by-name/ap/apptainer/package.nix
index 9c072745f34b..91a44ff0e81a 100644
--- a/pkgs/by-name/ap/apptainer/package.nix
+++ b/pkgs/by-name/ap/apptainer/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nixos,
   replaceVars,
   # Native build inputs
   addDriverRunpath,
@@ -304,6 +305,28 @@ buildGoModule (
           memSize = 4096;
           singularity = finalAttrs.finalPackage;
         };
+        overridden-nixos =
+          # TODO(@ShamrockLee):
+          # * Rename the module to programs.apptainer
+          # * Fix the packageOverrid[d]en spelling.
+          (nixos {
+            programs.singularity = {
+              enable = true;
+              package = finalAttrs.finalPackage;
+            };
+          }).config.programs.singularity.packageOverriden.overrideAttrs
+            (oldAttrs: {
+              meta = oldAttrs.meta // {
+                description = "";
+                longDescription = ''
+                  This package produces identical store derivations to `pkgs.${projectName}`
+                  overridden and installed by the NixOS module `programs.singularity`
+                  with default configuration.
+
+                  This is for binary substitutes only. Use pkgs.${projectName} instead.
+                '';
+              };
+            });
       };
       gpuChecks = lib.optionalAttrs (projectName == "apptainer") {
         # Should be in tests, but Ofborg would skip image-hello-cowsay because
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e49f72f86cc2..9f0c92484fae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8364,6 +8364,8 @@ with pkgs;
     singularity-overriden-nixos
     ;
 
+  apptainer-overridden-nixos = apptainer.tests.overridden-nixos;
+
   inherit (callPackages ../development/libraries/wlroots { })
     wlroots_0_19
     wlroots_0_20
