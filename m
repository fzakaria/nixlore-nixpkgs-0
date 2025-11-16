From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agdaPackages.lib: drop
Date: Sun, 16 Nov 2025 21:36:49 +0000
Message-ID: <462386.patch.390827ec1a01@nixpkgs.nixlore.dev>
In-Reply-To: <462386@nixpkgs.nixlore.dev>
References: <462386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462386/commits/390827ec1a01fd4a28c82eeb7303a5459b8f3a16
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was just extending regular lib with 2 functions
moved theses functions directly into agdaPackages
as to reduce the location lib gets exposed in
---
 pkgs/build-support/agda/default.nix | 4 ++--
 pkgs/build-support/agda/lib.nix     | 2 +-
 pkgs/top-level/agda-packages.nix    | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index fa7c7ff9fea6..b2ea7f1a23a9 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -60,7 +60,7 @@ let
             ;
           tests = {
             inherit (nixosTests) agda;
-            allPackages = withPackages (filter self.lib.isUnbrokenAgdaPackage (attrValues self));
+            allPackages = withPackages (filter self.isUnbrokenAgdaPackage (attrValues self));
           };
         };
         # Agda is a split package with multiple outputs; do not inherit them here.
@@ -150,7 +150,7 @@ let
         tests =
           passthru.tests or { }
           // filterAttrs (
-            name: pkg: self.lib.isUnbrokenAgdaPackage pkg && elem pname (map (pkg: pkg.pname) pkg.buildInputs)
+            name: pkg: self.isUnbrokenAgdaPackage pkg && elem pname (map (pkg: pkg.pname) pkg.buildInputs)
           ) self;
       };
     };
diff --git a/pkgs/build-support/agda/lib.nix b/pkgs/build-support/agda/lib.nix
index c11c17e668a9..b1c1e5796b13 100644
--- a/pkgs/build-support/agda/lib.nix
+++ b/pkgs/build-support/agda/lib.nix
@@ -21,5 +21,5 @@
     Takes an arbitrary derivation and says whether it is an agda library package
     *  that is not marked as broken.
   */
-  isUnbrokenAgdaPackage = pkg: pkg.isAgdaDerivation or false && !pkg.meta.broken;
+  isUnbrokenAgdaPackage = pkg: lib.isAttrs pkg && pkg.isAgdaDerivation or false && !pkg.meta.broken;
 }
diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
index b9fab48170a6..2f1ba0b93e57 100644
--- a/pkgs/top-level/agda-packages.nix
+++ b/pkgs/top-level/agda-packages.nix
@@ -25,7 +25,7 @@ let
     {
       inherit mkLibraryFile mkDerivation;
 
-      lib = lib.extend (final: prev: import ../build-support/agda/lib.nix { lib = prev; });
+      inherit (callPackage ../build-support/agda/lib.nix { }) interfaceFile isUnbrokenAgdaPackage;
 
       agda = withPackages [ ];
 
