From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cudaPackages.cuda_cudart: use meta.pkgConfigModules
Date: Tue, 06 Oct 2026 05:14:14 +0000
Message-ID: <570754.patch.9e01051ae9ca@nixpkgs.nixlore.dev>
In-Reply-To: <570754@nixpkgs.nixlore.dev>
References: <570754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570754/commits/9e01051ae9ca070f478d345b619a39d1b7e5a759
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/cuda_cudart.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cudart.nix b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
index 1b6a488c968c..3a935affb6fa 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cudart.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cudart.nix
@@ -95,5 +95,11 @@ buildRedist (finalAttrs: {
   # "Never again", cf. https://github.com/NixOS/nixpkgs/pull/457424
   disallowedRequisites = [ (lib.getBin cuda_nvcc) ];
 
-  meta.description = "CUDA Runtime";
+  meta = {
+    description = "CUDA Runtime";
+    pkgConfigModules = [
+      "cuda"
+      "cudart"
+    ];
+  };
 })
