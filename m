From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/99] cudaPackages.cuquantum: fix libnvidia-ml.so stub linking
Date: Thu, 28 Aug 2025 00:24:38 +0000
Message-ID: <437723.patch.3728d487af5c@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/3728d487af5c521a99225cefef9ffa63e333dda5
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/cuquantum.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/cuquantum.nix b/pkgs/development/cuda-modules/packages/cuquantum.nix
index eec280fedb07..8f3c0a30d893 100644
--- a/pkgs/development/cuda-modules/packages/cuquantum.nix
+++ b/pkgs/development/cuda-modules/packages/cuquantum.nix
@@ -29,6 +29,10 @@ buildRedist {
     libcutensor
   ];
 
+  extraAutoPatchelfLibs = [
+    "${lib.getOutput "stubs" cuda_nvml_dev}/lib/stubs"
+  ];
+
   meta = {
     description = "Set of high-performance libraries and tools for accelerating quantum computing simulations at both the circuit and device level by orders of magnitude";
     longDescription = ''
