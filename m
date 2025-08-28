From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/99] cudaPackages.autoAddCudaCompatRunpath: clean up enableHook
Date: Thu, 28 Aug 2025 00:24:22 +0000
Message-ID: <437723.patch.2ee10f484a1f@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/2ee10f484a1f201a05fdc548f5b960da4e7b2ae0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 .../cuda-modules/packages/autoAddCudaCompatRunpath/package.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
index 242323052563..75a279addf78 100644
--- a/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
+++ b/pkgs/development/cuda-modules/packages/autoAddCudaCompatRunpath/package.nix
@@ -13,7 +13,7 @@ let
   # cuda_compat can be null or broken, depending on the platform, CUDA release, and compute capability.
   # To avoid requiring all consumers of this hook to do these checks, we do them here; the hook is a no-op if
   # cuda_compat is not available.
-  enableHook = cuda_compat != null && cuda_compat.meta.available;
+  enableHook = cuda_compat.meta.available or false;
 in
 makeSetupHook {
   name = "auto-add-cuda-compat-runpath-hook";
