From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/99] cudaPackages.libcufile: fixup autoPatchelfHook for cuda_cudart stubs location
Date: Thu, 28 Aug 2025 00:24:31 +0000
Message-ID: <437723.patch.df2b636a0f9b@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/df2b636a0f9bd60768c3c55276d97f020f53a75a
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/libcufile.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libcufile.nix b/pkgs/development/cuda-modules/packages/libcufile.nix
index 1d5ed47ba60d..1d5fba212bec 100644
--- a/pkgs/development/cuda-modules/packages/libcufile.nix
+++ b/pkgs/development/cuda-modules/packages/libcufile.nix
@@ -25,6 +25,10 @@ buildRedist {
     rdma-core
   ];
 
+  extraAutoPatchelfLibs = [
+    "${lib.getOutput "stubs" cuda_cudart}/lib/stubs"
+  ];
+
   meta = {
     description = "Library to leverage GDS technology";
     homepage = "https://docs.nvidia.com/gpudirect-storage/api-reference-guide";
