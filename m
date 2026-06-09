From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] mldonkey: switch to finalAttrs, use structuredAttrs, move attribute out of top-level
Date: Tue, 09 Jun 2026 00:30:16 +0000
Message-ID: <529715.patch.6cde0df730fc@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/6cde0df730fc8e89f261617263b07726076d4c24
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../applications/networking/p2p/mldonkey/default.nix | 12 ++++++++----
 pkgs/top-level/all-packages.nix                      |  4 +---
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/p2p/mldonkey/default.nix b/pkgs/applications/networking/p2p/mldonkey/default.nix
index d32465afcf4a..310f4ff1c874 100644
--- a/pkgs/applications/networking/p2p/mldonkey/default.nix
+++ b/pkgs/applications/networking/p2p/mldonkey/default.nix
@@ -4,19 +4,22 @@
   fetchFromGitHub,
   autoreconfHook,
   autoconf-archive,
-  ocamlPackages,
+  ocaml-ng,
   pkg-config,
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+let
+ocamlPackages = ocaml-ng.ocamlPackages_4_14;
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "mldonkey";
   version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "ygrek";
     repo = "mldonkey";
-    tag = "release-${lib.replaceStrings [ "." ] [ "-" ] version}";
+    tag = "release-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
     hash = "sha256-Dbb7163CdqHY7/FJY2yWBFRudT+hTFT6fO4sFgt6C/A=";
   };
 
@@ -30,6 +33,7 @@ stdenv.mkDerivation rec {
   '';
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     autoreconfHook
@@ -70,4 +74,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1ec03dae34b..f2fa0061d953 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9375,9 +9375,7 @@ with pkgs;
 
   mercurialFull = mercurial.override { fullBuild = true; };
 
-  mldonkey = callPackage ../applications/networking/p2p/mldonkey {
-    ocamlPackages = ocaml-ng.ocamlPackages_4_14;
-  };
+  mldonkey = callPackage ../applications/networking/p2p/mldonkey { };
 
   monotone = callPackage ../applications/version-management/monotone {
     lua = lua5;
