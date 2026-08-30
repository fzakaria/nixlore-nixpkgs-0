From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] swipeaerospace: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:50 +0000
Message-ID: <557896.patch.a62b12e78d96@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/a62b12e78d96eb8e9d6497cc8116c6bea09d9acd
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/by-name/sw/swipeaerospace/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index d4266145e591..f4cb8edd4a8c 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -4,12 +4,11 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
-  swiftPackages,
+  stdenv,
+  swift,
 }:
 
 let
-  inherit (swiftPackages) stdenv swift;
-
   blueSocket = stdenv.mkDerivation (finalAttrs: {
     pname = "blue-socket";
     version = "2.0.4";
