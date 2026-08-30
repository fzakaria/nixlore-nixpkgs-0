From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] vzvm: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:51 +0000
Message-ID: <557896.patch.ddcccf79ca3c@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/ddcccf79ca3c681735d99fdc259f639447107400
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging no longer requires using a custom stdenv.
---
 pkgs/by-name/vz/vzvm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vz/vzvm/package.nix b/pkgs/by-name/vz/vzvm/package.nix
index 1d977008a91d..0dd81712992d 100644
--- a/pkgs/by-name/vz/vzvm/package.nix
+++ b/pkgs/by-name/vz/vzvm/package.nix
@@ -2,12 +2,12 @@
   lib,
   fetchFromGitHub,
   darwin,
+  stdenv,
   swift,
-  swiftPackages,
   nix-update-script,
 }:
 
-swiftPackages.stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vzvm";
   version = "1.0.0";
 
