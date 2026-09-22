From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages_13_3.cccl: don't patch 13.3+
Date: Tue, 22 Sep 2026 17:12:26 +0000
Message-ID: <565934.patch.b01001ac7e20@nixpkgs.nixlore.dev>
In-Reply-To: <565934@nixpkgs.nixlore.dev>
References: <565934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565934/commits/b01001ac7e2065cfeff84c9675ee5538bd562b9e
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the conditional added in
73e3f315263cf81076ac42d118e8012ad6c30bbd.
---
 pkgs/development/cuda-modules/packages/cccl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/cccl.nix b/pkgs/development/cuda-modules/packages/cccl.nix
index 181d073c47a9..7b86ad2e0aec 100644
--- a/pkgs/development/cuda-modules/packages/cccl.nix
+++ b/pkgs/development/cuda-modules/packages/cccl.nix
@@ -37,7 +37,7 @@ buildRedist {
         hash = "sha256-hYfMFsd7Y8CwuNGaPYG6uEB+lg1TmWSIIU5ToVMULKY=";
       })
     ]
-    ++ lib.optionals (cudaAtLeast "13.2" && cudaOlder "13.4") [
+    ++ lib.optionals (cudaAtLeast "13.2" && cudaOlder "13.3") [
       # Fix onnxruntime compilation error: https://github.com/microsoft/onnxruntime/issues/28023
       # Backport: https://github.com/NVIDIA/cccl/pull/8771
       (fetchpatch {
