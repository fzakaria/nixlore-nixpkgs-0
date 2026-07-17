From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: strip dynamic libraries
Date: Fri, 17 Jul 2026 09:19:31 +0000
Message-ID: <542871.patch.21020ff8377e@nixpkgs.nixlore.dev>
In-Reply-To: <542871@nixpkgs.nixlore.dev>
References: <542871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542871/commits/21020ff8377e7d0edc6909600d4aea45f4918811
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Justin Bedo <cu@cua0.org>
---
 pkgs/development/r-modules/default.nix         |  2 +-
 pkgs/development/r-modules/generic-builder.nix | 10 ++++++++--
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2f079bbfeba5..7094a33d3e85 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -25,7 +25,7 @@ let
 
   buildRPackage = pkgs.callPackage ./generic-builder.nix {
     inherit R;
-    inherit (pkgs) gettext gfortran;
+    inherit (pkgs) gettext;
   };
 
   # Generates package templates given per-repository settings
diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index cda092362821..7a19bb41abdd 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -5,7 +5,6 @@
   xvfb-run,
   util-linux,
   gettext,
-  gfortran,
   libiconv,
 }:
 
@@ -17,6 +16,12 @@
 
 stdenv.mkDerivation (
   {
+    __structuredAttrs = true;
+    outputChecks.out.disallowedReferences = [
+      stdenv.cc
+      stdenv.cc.cc
+    ];
+
     buildInputs =
       buildInputs
       ++ [
@@ -28,7 +33,6 @@ stdenv.mkDerivation (
         xvfb-run
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        gfortran
         libiconv
       ];
 
@@ -71,6 +75,8 @@ stdenv.mkDerivation (
       runHook postInstall
     '';
 
+    stripDebugList = [ "library/${attrs.pname}/libs" ];
+
     postFixup = ''
       if test -e $out/nix-support/propagated-build-inputs; then
           ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
