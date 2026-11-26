From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.cuda: fix build with cuda 13
Date: Thu, 26 Nov 2026 21:22:37 +0000
Message-ID: <593857.patch.77b2007adb3a@nixpkgs.nixlore.dev>
In-Reply-To: <593857@nixpkgs.nixlore.dev>
References: <593857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593857/commits/77b2007adb3a9504cb94942a8a805a926df68df6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../haskell-modules/configuration-nix.nix       | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index ba807521addf..d66f66171d91 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -236,12 +236,17 @@ builtins.intersectAttrs super {
   # CUDA needs help finding the SDK headers and libraries.
   cuda = overrideCabal (drv: {
     extraLibraries = (drv.extraLibraries or [ ]) ++ [ pkgs.linuxPackages.nvidia_x11 ];
-    configureFlags = (drv.configureFlags or [ ]) ++ [
-      "--extra-lib-dirs=${pkgs.cudaPackages.cuda_cudart}/lib/stubs"
-      "--extra-include-dirs=${pkgs.cudaPackages.cuda_cudart}/include"
-      "--extra-include-dirs=${pkgs.cudaPackages.cuda_nvcc}/include"
-      "--extra-include-dirs=${pkgs.cudaPackages.cuda_profiler_api.include}/include"
-    ];
+    configureFlags =
+      (drv.configureFlags or [ ])
+      ++ [
+        "--extra-lib-dirs=${pkgs.cudaPackages.cuda_cudart}/lib/stubs"
+        "--extra-include-dirs=${pkgs.cudaPackages.cuda_cudart}/include"
+        "--extra-include-dirs=${pkgs.cudaPackages.cuda_nvcc}/include"
+        "--extra-include-dirs=${pkgs.cudaPackages.cuda_profiler_api.include}/include"
+      ]
+      ++ lib.optionals (pkgs.cudaPackages.cudaAtLeast "13.0") [
+        "--extra-include-dirs=${pkgs.cudaPackages.cuda_crt}/include"
+      ];
     preConfigure = ''
       export CUDA_PATH=${pkgs.cudaPackages.cuda_cudart}
     '';
