From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.cuda: remove cudatoolkit
Date: Sat, 26 Sep 2026 21:38:23 +0000
Message-ID: <567250.patch.ab8e891a54a9@nixpkgs.nixlore.dev>
In-Reply-To: <567250@nixpkgs.nixlore.dev>
References: <567250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567250/commits/ab8e891a54a9e377e92d4fe306abc00ff32aa43d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/haskell-modules/configuration-nix.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 4e2f8da62ee2..9bf0f2843357 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -222,11 +222,13 @@ builtins.intersectAttrs super {
   cuda = overrideCabal (drv: {
     extraLibraries = (drv.extraLibraries or [ ]) ++ [ pkgs.linuxPackages.nvidia_x11 ];
     configureFlags = (drv.configureFlags or [ ]) ++ [
-      "--extra-lib-dirs=${pkgs.cudaPackages.cudatoolkit.lib}/lib"
-      "--extra-include-dirs=${pkgs.cudaPackages.cudatoolkit}/include"
+      "--extra-lib-dirs=${pkgs.cudaPackages.cuda_cudart}/lib/stubs"
+      "--extra-include-dirs=${pkgs.cudaPackages.cuda_cudart}/include"
+      "--extra-include-dirs=${pkgs.cudaPackages.cuda_nvcc}/include"
+      "--extra-include-dirs=${pkgs.cudaPackages.cuda_profiler_api.include}/include"
     ];
     preConfigure = ''
-      export CUDA_PATH=${pkgs.cudaPackages.cudatoolkit}
+      export CUDA_PATH=${pkgs.cudaPackages.cuda_cudart}
     '';
   }) super.cuda;
 
