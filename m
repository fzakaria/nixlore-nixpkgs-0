From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/99] xgboost: properly condition ncclSupport
Date: Thu, 28 Aug 2025 00:23:21 +0000
Message-ID: <437723.patch.e64f45158b16@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/e64f45158b161744c138f2c497c0ac83acf9be3d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/by-name/xg/xgboost/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index fe0e48d2f95c..dade3dfebf3d 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -16,7 +16,7 @@
   rPackages,
 }@inputs:
 
-assert ncclSupport -> (cudaSupport && !cudaPackages.nccl.meta.unsupported);
+assert ncclSupport -> (cudaSupport && cudaPackages.nccl.meta.available);
 # Disable regular tests when building the R package
 # because 1) the R package runs its own tests and
 # 2) the R package creates a different binary shared
