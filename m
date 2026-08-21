From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cudaPackages.nccl-ep: remove nccl4py from passthru.tests
Date: Fri, 21 Aug 2026 03:48:24 +0000
Message-ID: <554914.patch.365dd9ab4c56@nixpkgs.nixlore.dev>
In-Reply-To: <554914@nixpkgs.nixlore.dev>
References: <554914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554914/commits/365dd9ab4c56e71f282f65869be17da65b99b36c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nccl4py doesn't ship the ep extension anymore, so it has no relationship
with cudaPackages.nccl-ep anymore.
---
 pkgs/development/cuda-modules/packages/nccl-ep.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nccl-ep.nix b/pkgs/development/cuda-modules/packages/nccl-ep.nix
index a72f93e56321..91523468cf58 100644
--- a/pkgs/development/cuda-modules/packages/nccl-ep.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-ep.nix
@@ -7,7 +7,6 @@
   lib,
 
   # nativeBuildInputs
-  python3Packages,
   autoAddDriverRunpath,
   cuda_nvcc,
   which,
@@ -77,10 +76,6 @@ backendStdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.tests = {
-    inherit (python3Packages) nccl4py;
-  };
-
   meta = {
     description = "Expert-parallelism (MoE dispatch/combine) extension library for NCCL";
     homepage = "https://github.com/NVIDIA/nccl/blob/master/contrib/nccl_ep/README.md";
