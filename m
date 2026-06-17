From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages: drop mesa dependencies
Date: Wed, 17 Jun 2026 15:48:08 +0000
Message-ID: <532710.patch.ebadae9eaea1@nixpkgs.nixlore.dev>
In-Reply-To: <532710@nixpkgs.nixlore.dev>
References: <532710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532710/commits/ebadae9eaea16b598422203deccf783c87bd530f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those don't do anything. statistics tests still pass, image tests
also pass but the hook doesn't know how to handle xfail so the build
fails.
---
 pkgs/development/octave-modules/image/default.nix      | 2 --
 pkgs/development/octave-modules/statistics/default.nix | 2 --
 pkgs/top-level/octave-packages.nix                     | 1 -
 3 files changed, 5 deletions(-)

diff --git a/pkgs/development/octave-modules/image/default.nix b/pkgs/development/octave-modules/image/default.nix
index 3a5df2b848cd..e09b93e71bbe 100644
--- a/pkgs/development/octave-modules/image/default.nix
+++ b/pkgs/development/octave-modules/image/default.nix
@@ -2,7 +2,6 @@
   buildOctavePackage,
   lib,
   fetchurl,
-  mesa,
   gnuplot,
   makeFontsConf,
   writableTmpDirAsHomeHook,
@@ -18,7 +17,6 @@ buildOctavePackage rec {
   };
 
   nativeOctavePkgTestInputs = [
-    mesa
     gnuplot
     writableTmpDirAsHomeHook
   ];
diff --git a/pkgs/development/octave-modules/statistics/default.nix b/pkgs/development/octave-modules/statistics/default.nix
index e29b26e52230..dd7e397834f4 100644
--- a/pkgs/development/octave-modules/statistics/default.nix
+++ b/pkgs/development/octave-modules/statistics/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   io,
   datatypes,
-  mesa,
   gnuplot,
   makeFontsConf,
   writableTmpDirAsHomeHook,
@@ -27,7 +26,6 @@ buildOctavePackage rec {
   ];
 
   nativeOctavePkgTestInputs = [
-    mesa
     gnuplot
     writableTmpDirAsHomeHook
   ];
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 08dc904487d3..89a847c6dcea 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -118,7 +118,6 @@ makeScope newScope (
 
     image = callPackage ../development/octave-modules/image {
       inherit (pkgs)
-        mesa
         gnuplot
         makeFontsConf
         writableTmpDirAsHomeHook
