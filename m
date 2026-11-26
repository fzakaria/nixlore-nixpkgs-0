From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockstream-electrs: use finalAttrs
Date: Thu, 26 Nov 2026 15:19:38 +0000
Message-ID: <593682.patch.cc3113bac95e@nixpkgs.nixlore.dev>
In-Reply-To: <593682@nixpkgs.nixlore.dev>
References: <593682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593682/commits/cc3113bac95ee0df2a3787c0758538fd6a219c60
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blockstream-electrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blockstream-electrs/package.nix b/pkgs/by-name/bl/blockstream-electrs/package.nix
index 9a104d5abc63..cf3fde3ea6c1 100644
--- a/pkgs/by-name/bl/blockstream-electrs/package.nix
+++ b/pkgs/by-name/bl/blockstream-electrs/package.nix
@@ -11,7 +11,7 @@
   stdenv,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "blockstream-electrs";
   version = "0.4.1-unstable-2026-04-20";
 
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   # Integration tests require us to pass in some external deps via env.
-  preCheck = lib.optionalString doCheck ''
+  preCheck = lib.optionalString finalAttrs.doCheck ''
     export BITCOIND_EXE=${bitcoind}/bin/bitcoind
     export ELECTRUMD_EXE=${electrum}/bin/electrum
   '';
@@ -99,4 +99,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ phlip9 ];
     mainProgram = "electrs";
   };
-}
+})
