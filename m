From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "rPackages: strip dynamic libraries"
Date: Thu, 06 Aug 2026 21:30:33 +0000
Message-ID: <549997.patch.0c0b2a47c2ed@nixpkgs.nixlore.dev>
In-Reply-To: <549997@nixpkgs.nixlore.dev>
References: <549997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549997/commits/0c0b2a47c2ed77dc4546ab0a4b0530b1c15a617e
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 21020ff8377e7d0edc6909600d4aea45f4918811.
---
 pkgs/development/r-modules/default.nix         |  2 +-
 pkgs/development/r-modules/generic-builder.nix | 10 ++--------
 2 files changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7094a33d3e85..2f079bbfeba5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -25,7 +25,7 @@ let
 
   buildRPackage = pkgs.callPackage ./generic-builder.nix {
     inherit R;
-    inherit (pkgs) gettext;
+    inherit (pkgs) gettext gfortran;
   };
 
   # Generates package templates given per-repository settings
diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index 7a19bb41abdd..cda092362821 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -5,6 +5,7 @@
   xvfb-run,
   util-linux,
   gettext,
+  gfortran,
   libiconv,
 }:
 
@@ -16,12 +17,6 @@
 
 stdenv.mkDerivation (
   {
-    __structuredAttrs = true;
-    outputChecks.out.disallowedReferences = [
-      stdenv.cc
-      stdenv.cc.cc
-    ];
-
     buildInputs =
       buildInputs
       ++ [
@@ -33,6 +28,7 @@ stdenv.mkDerivation (
         xvfb-run
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        gfortran
         libiconv
       ];
 
@@ -75,8 +71,6 @@ stdenv.mkDerivation (
       runHook postInstall
     '';
 
-    stripDebugList = [ "library/${attrs.pname}/libs" ];
-
     postFixup = ''
       if test -e $out/nix-support/propagated-build-inputs; then
           ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
