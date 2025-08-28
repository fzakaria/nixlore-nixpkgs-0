From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/99] cudaPackages.cuda_cudart: don't symlink lib/stubs into lib
Date: Thu, 28 Aug 2025 00:24:23 +0000
Message-ID: <437723.patch.1b88b73416fc@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/1b88b73416fc85809db623fa59e18136143e1949
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/cuda_cudart.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
index 0143ad4c7123..8ec7c4f8b3c6 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cudart.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
@@ -83,8 +83,6 @@ buildRedist (finalAttrs: {
       nixLog "creating versioned symlink for libcuda.so stub"
       ln -srv libcuda.so libcuda.so.1
     fi
-    nixLog "creating symlinks for stubs in lib directory"
-    ln -srvt "''${!outputStubs:?}/lib/" *.so *.so.*
     popd >/dev/null
   '';
 
