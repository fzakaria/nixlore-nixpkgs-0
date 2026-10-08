From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] prjoxide: remove redundant strictDeps, use finalAttrs
Date: Thu, 08 Oct 2026 13:38:01 +0000
Message-ID: <571730.patch.9b31b24f238e@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/9b31b24f238ec687ea36bbd05bb972991f32388b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prjoxide/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/prjoxide/package.nix b/pkgs/by-name/pr/prjoxide/package.nix
index 007063309271..d626c3dd6605 100644
--- a/pkgs/by-name/pr/prjoxide/package.nix
+++ b/pkgs/by-name/pr/prjoxide/package.nix
@@ -5,7 +5,7 @@
   python3,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prjoxide";
   version = "0.1-unstable-2026-07-19";
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
     postFetch = "rm -rf $out/.git";
   };
 
-  sourceRoot = "${src.name}/libprjoxide";
+  sourceRoot = "${finalAttrs.src.name}/libprjoxide";
 
   cargoPatches = [ ./fix-cargo-lock.patch ];
 
@@ -36,8 +36,6 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = true;
 
-  strictDeps = true;
-
   meta = {
     description = "Documentation and tools for Lattice 28nm FPGA parts";
     longDescription = ''
@@ -50,4 +48,4 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ gitRaiku ];
     platforms = lib.platforms.all;
   };
-}
+})
