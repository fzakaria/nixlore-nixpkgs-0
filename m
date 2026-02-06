From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/68] ecdsautils: refactor
Date: Fri, 06 Feb 2026 21:29:48 +0000
Message-ID: <487760.patch.cc05943cb179@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/cc05943cb179137c3ddd2e4bbea7c02c0ab98a83
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ec/ecdsautils/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ec/ecdsautils/package.nix b/pkgs/by-name/ec/ecdsautils/package.nix
index e3d6138ada15..58c1056bcf59 100644
--- a/pkgs/by-name/ec/ecdsautils/package.nix
+++ b/pkgs/by-name/ec/ecdsautils/package.nix
@@ -9,17 +9,14 @@
   libuecc,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "ecdsautils";
   version = "0.4.2";
-in
-stdenv.mkDerivation {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "freifunk-gluon";
     repo = "ecdsautils";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-vGHLAX/XOtePvdT/rljCOdlILHVO20mCt6p+MUi13dg=";
   };
 
@@ -47,4 +44,4 @@ stdenv.mkDerivation {
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
-}
+})
