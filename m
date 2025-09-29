From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ecdsautils: don't use pkgs
Date: Mon, 29 Sep 2025 08:39:37 +0000
Message-ID: <447115.patch.614ff062ae45@nixpkgs.nixlore.dev>
In-Reply-To: <447115@nixpkgs.nixlore.dev>
References: <447115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447115/commits/614ff062ae45812d46b9de8af8db8f645b4b8e2e
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is bad practise and probably breaks splicing
---
 pkgs/by-name/ec/ecdsautils/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ec/ecdsautils/package.nix b/pkgs/by-name/ec/ecdsautils/package.nix
index ee4560b82c0a..cd3088305ec3 100644
--- a/pkgs/by-name/ec/ecdsautils/package.nix
+++ b/pkgs/by-name/ec/ecdsautils/package.nix
@@ -1,7 +1,11 @@
 {
   lib,
   stdenv,
-  pkgs,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  doxygen,
+  libuecc,
 }:
 
 let
@@ -11,19 +15,19 @@ in
 stdenv.mkDerivation {
   inherit pname version;
 
-  src = pkgs.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "freifunk-gluon";
     repo = "ecdsautils";
     rev = "v${version}";
     sha256 = "sha256-vGHLAX/XOtePvdT/rljCOdlILHVO20mCt6p+MUi13dg=";
   };
 
-  nativeBuildInputs = with pkgs; [
+  nativeBuildInputs = [
     cmake
     pkg-config
     doxygen
   ];
-  buildInputs = with pkgs; [ libuecc ];
+  buildInputs = [ libuecc ];
 
   meta = with lib; {
     description = "Tiny collection of programs used for ECDSA (keygen, sign, verify)";
