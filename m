From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/99] cudaPackages.cuda_cccl: restrict to a single output to fix libnvshmem build
Date: Thu, 28 Aug 2025 00:24:46 +0000
Message-ID: <437723.patch.2811ae30af1d@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/2811ae30af1d3ed1566f804a6fe0c18be7eae269
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/cuda_cccl.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cuda_cccl.nix b/pkgs/development/cuda-modules/packages/cuda_cccl.nix
index 481970c39884..c4f39f875dd9 100644
--- a/pkgs/development/cuda-modules/packages/cuda_cccl.nix
+++ b/pkgs/development/cuda-modules/packages/cuda_cccl.nix
@@ -7,11 +7,12 @@ buildRedist {
   redistName = "cuda";
   pname = "cuda_cccl";
 
-  outputs = [
-    "out"
-    "dev"
-    "include"
-  ];
+  # Restrict header-only packages to a single output.
+  # Also, when using multiple outputs (i.e., `out`, `dev`, and `include`), something isn't being patched correctly,
+  # so libnvshmem fails to build, complaining about being unable to find the thrust include directory. This is likely
+  # because the `dev` output contains the CMake configuration and is written to assume it will share a parent
+  # directory with the include directory rather than be in a separate output.
+  outputs = [ "out" ];
 
   prePatch = lib.optionalString (cudaAtLeast "13.0") ''
     nixLog "removing top-level $PWD/include/nv directory"
