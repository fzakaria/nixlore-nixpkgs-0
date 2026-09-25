From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: Adjust to cudatoolkit being moved to alias
Date: Fri, 25 Sep 2026 09:58:57 +0000
Message-ID: <566794.patch.5f58270b3c86@nixpkgs.nixlore.dev>
In-Reply-To: <566794@nixpkgs.nixlore.dev>
References: <566794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566794/commits/5f58270b3c86c1d144afdf973e3ae075a48ad080
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 399297c71260..4e2f8da62ee2 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -222,11 +222,11 @@ builtins.intersectAttrs super {
   cuda = overrideCabal (drv: {
     extraLibraries = (drv.extraLibraries or [ ]) ++ [ pkgs.linuxPackages.nvidia_x11 ];
     configureFlags = (drv.configureFlags or [ ]) ++ [
-      "--extra-lib-dirs=${pkgs.cudatoolkit.lib}/lib"
-      "--extra-include-dirs=${pkgs.cudatoolkit}/include"
+      "--extra-lib-dirs=${pkgs.cudaPackages.cudatoolkit.lib}/lib"
+      "--extra-include-dirs=${pkgs.cudaPackages.cudatoolkit}/include"
     ];
     preConfigure = ''
-      export CUDA_PATH=${pkgs.cudatoolkit}
+      export CUDA_PATH=${pkgs.cudaPackages.cudatoolkit}
     '';
   }) super.cuda;
 
@@ -244,7 +244,7 @@ builtins.intersectAttrs super {
 
   nvvm = overrideCabal (drv: {
     preConfigure = ''
-      export CUDA_PATH=${pkgs.cudatoolkit}
+      export CUDA_PATH=${pkgs.cudaPackages.cudatoolkit}
     '';
   }) super.nvvm;
 
@@ -296,7 +296,7 @@ builtins.intersectAttrs super {
 
   cufft = overrideCabal (drv: {
     preConfigure = ''
-      export CUDA_PATH=${pkgs.cudatoolkit}
+      export CUDA_PATH=${pkgs.cudaPackages.cudatoolkit}
     '';
   }) super.cufft;
 
