From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] xcodegen: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:52 +0000
Message-ID: <557896.patch.82648095101f@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/82648095101fee4e7a90bebb3e215eb6a7ab6d18
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/by-name/xc/xcodegen/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xc/xcodegen/package.nix b/pkgs/by-name/xc/xcodegen/package.nix
index 2cc6595d8361..7fa42c144709 100644
--- a/pkgs/by-name/xc/xcodegen/package.nix
+++ b/pkgs/by-name/xc/xcodegen/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  swiftPackages,
   swift,
   swiftpm,
   swiftpm2nix,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  stdenv,
 }:
 
 let
@@ -14,7 +14,7 @@ let
   generated = swiftpm2nix.helpers ./nix;
 in
 
-swiftPackages.stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xcodegen";
   version = "2.44.1";
 
@@ -33,10 +33,6 @@ swiftPackages.stdenv.mkDerivation (finalAttrs: {
     swiftpm
   ];
 
-  buildInputs = [
-    swiftPackages.XCTest
-  ];
-
   # The helper provides a configure snippet that will prepare all dependencies
   # in the correct place, where SwiftPM expects them.
   configurePhase = generated.configure + ''
