From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] aws-ofi-nccl: drop unused build inputs
Date: Tue, 27 Oct 2026 21:51:11 +0000
Message-ID: <579809.patch.b4048e6478c9@nixpkgs.nixlore.dev>
In-Reply-To: <579809@nixpkgs.nixlore.dev>
References: <579809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579809/commits/b4048e6478c98dc43666586a440c8b7c56ae8848
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/aw/aws-ofi-nccl/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
index 14f05f923d35..58b210e49553 100644
--- a/pkgs/by-name/aw/aws-ofi-nccl/package.nix
+++ b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
@@ -5,9 +5,6 @@
   nix-update-script,
   autoAddDriverRunpath,
   autoreconfHook,
-  numactl,
-  libuuid,
-  rdma-core,
   libfabric,
   hwloc,
   cudaPackages,
@@ -32,16 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    numactl
-    libuuid
-    rdma-core
     libfabric
     hwloc
-  ]
-  ++ (with cudaPackages; [
-    cuda_cudart
-    nccl
-  ]);
+    cudaPackages.cuda_cudart
+  ];
 
   postPatch = ''
     patchShebangs m4
