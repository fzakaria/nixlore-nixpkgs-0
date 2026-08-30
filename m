From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] age-plugin-se: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:28 +0000
Message-ID: <557896.patch.485fbb2716b2@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/485fbb2716b27a72f4bf8fec72e5943c8a34db88
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The new Swift packaging no longer requires using a custom stdenv; and
- It no longer requires handling of libdispatch. It’s bundled in the
  toolchain.
---
 pkgs/by-name/ag/age-plugin-se/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
index 2e0261adfa32..cf49bdaeb314 100644
--- a/pkgs/by-name/ag/age-plugin-se/package.nix
+++ b/pkgs/by-name/ag/age-plugin-se/package.nix
@@ -1,16 +1,13 @@
 {
   lib,
   fetchFromGitHub,
-  llvmPackages,
-  swiftPackages,
   fetchSwiftPMDeps,
+  stdenv,
   swift,
   swiftpm,
   nix-update-script,
 }:
-let
-  inherit (llvmPackages) stdenv;
-in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "age-plugin-se";
   version = "0.2.1";
