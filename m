From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level/relase-cuda.nix: drop 'variant' argument
Date: Tue, 11 Nov 2025 14:56:05 +0000
Message-ID: <460680.patch.03d8812af7f1@nixpkgs.nixlore.dev>
In-Reply-To: <460680@nixpkgs.nixlore.dev>
References: <460680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460680/commits/03d8812af7f13bb00a20badc535621f1b85332d3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 9ca2ab7dc30f..6b9dd068ca9a 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -20,12 +20,11 @@ in
     "x86_64-linux"
     "aarch64-linux"
   ],
-  variant ? "cuda",
   # Attributes passed to nixpkgs.
   nixpkgsArgs ? {
     config = {
       allowUnfreePredicate = cudaLib.allowUnfreeCudaPredicate;
-      "${variant}Support" = true;
+      cudaSupport = true;
       inHydra = true;
 
       # Don't evaluate duplicate and/or deprecated attributes
@@ -37,12 +36,6 @@ in
   ...
 }@args:
 
-assert builtins.elem variant [
-  "cuda"
-  "rocm"
-  null
-];
-
 let
   mkReleaseLib = import ./release-lib.nix;
   release-lib = mkReleaseLib (
