From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xgboost: remove `cudatoolkit` in favor of explicit packages
Date: Tue, 08 Sep 2026 18:32:38 +0000
Message-ID: <561363.patch.4d8ed510d517@nixpkgs.nixlore.dev>
In-Reply-To: <561363@nixpkgs.nixlore.dev>
References: <561363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561363/commits/4d8ed510d517ebb960168226de7c3e6379a33b51
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/xg/xgboost/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index a1ccf09d81e9..1e88515648bc 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -64,8 +64,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     cmake
   ]
   ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [ llvmPackages.openmp ]
-  ++ lib.optionals cudaSupport [ cudaPackages.cudatoolkit ]
-  ++ lib.optionals cudaSupport [ autoAddDriverRunpath ]
+  ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+    autoAddDriverRunpath
+  ]
   ++ lib.optionals rLibrary [ R ];
 
   buildInputs = [
