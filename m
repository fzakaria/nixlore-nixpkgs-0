From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.torch: only set USE_STATIC_NCCL for CUDA builds
Date: Tue, 03 Nov 2026 23:56:25 +0000
Message-ID: <582897.patch.76de737d5058@nixpkgs.nixlore.dev>
In-Reply-To: <582897@nixpkgs.nixlore.dev>
References: <582897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582897/commits/76de737d50587eb952614f74c3723ddbbff7f412
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/torch/source/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index a1a3ddfbbb0f..8562a890677d 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -492,7 +492,8 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # Use NCCL when cudaSupport is enabled and nccl is available.
     USE_NCCL = setBool useSystemNccl;
     USE_SYSTEM_NCCL = finalAttrs.env.USE_NCCL;
-    USE_STATIC_NCCL = finalAttrs.env.USE_NCCL;
+    # Only read by FindNCCL.cmake (CUDA). ROCm finds RCCL through External/rccl.cmake.
+    USE_STATIC_NCCL = setBool (useSystemNccl && cudaSupport);
 
     USE_NVSHMEM = setBool withNvshmem;
 
