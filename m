From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] xcodes: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:53 +0000
Message-ID: <557896.patch.282292d48ec8@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/282292d48ec8f36feafd33ad69563e9594029735
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/by-name/xc/xcodes/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xcodes/package.nix b/pkgs/by-name/xc/xcodes/package.nix
index 1fad5edafa02..9c8f30b64131 100644
--- a/pkgs/by-name/xc/xcodes/package.nix
+++ b/pkgs/by-name/xc/xcodes/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  swiftPackages,
+  stdenv,
   swift,
   swiftpm,
   swiftpm2nix,
@@ -10,7 +10,6 @@
 }:
 let
   generated = swiftpm2nix.helpers ./generated;
-  stdenv = swiftPackages.stdenv;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xcodes";
