From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cuda-modules: cudatoolkit: Add cuda_crt to symlinkJoin
Date: Wed, 12 Nov 2025 17:29:36 +0000
Message-ID: <460989.patch.19cfbce3d51c@nixpkgs.nixlore.dev>
In-Reply-To: <460989@nixpkgs.nixlore.dev>
References: <460989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460989/commits/19cfbce3d51ca0cdae6fb08fd3f446f30648164f
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuda_crt was previously bundled in cuda_cudart but has moved into its
own redistributable starting with CUDA 13. Add it into the cudatoolkit
so packages depending on the symlinkJoin can still build.
---
 pkgs/development/cuda-modules/packages/cudatoolkit.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cudatoolkit.nix b/pkgs/development/cuda-modules/packages/cudatoolkit.nix
index 4df552d048cc..3309b31d01b0 100644
--- a/pkgs/development/cuda-modules/packages/cudatoolkit.nix
+++ b/pkgs/development/cuda-modules/packages/cudatoolkit.nix
@@ -2,8 +2,10 @@
   lib,
   symlinkJoin,
   backendStdenv,
+  cudaAtLeast,
   cudaMajorMinorVersion,
   cuda_cccl ? null,
+  cuda_crt ? null,
   cuda_cudart ? null,
   cuda_cuobjdump ? null,
   cuda_cupti ? null,
@@ -53,6 +55,9 @@ let
     libcusolver
     libcusparse
     libnpp
+  ]
+  ++ lib.optionals (cudaAtLeast "13") [
+    cuda_crt
   ];
 
   # This assumes we put `cudatoolkit` in `buildInputs` instead of `nativeBuildInputs`:
