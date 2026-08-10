From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: strip dynamic libraries and binaries
Date: Mon, 10 Aug 2026 08:50:19 +0000
Message-ID: <551056.patch.b58883fe3687@nixpkgs.nixlore.dev>
In-Reply-To: <551056@nixpkgs.nixlore.dev>
References: <551056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551056/commits/b58883fe36875fe0dcbb4c277a77218563d19c50
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix         |  2 +-
 pkgs/development/r-modules/generic-builder.nix | 13 +++++++++++--
 2 files changed, 12 insertions(+), 3 deletions(-)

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
index cda092362821..81c5e7bdbc45 100644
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
 
@@ -71,6 +75,11 @@ stdenv.mkDerivation (
       runHook postInstall
     '';
 
+    stripDebugList = [
+      "library/${attrs.pname}/libs"
+      "library/${attrs.pname}/bin"
+    ];
+
     postFixup = ''
       if test -e $out/nix-support/propagated-build-inputs; then
           ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
