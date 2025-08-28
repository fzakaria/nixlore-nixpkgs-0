From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/99] cudaPackages.tensorrt: properly condition inclusion of libcudla
Date: Thu, 28 Aug 2025 00:24:15 +0000
Message-ID: <437723.patch.02b3f483fd60@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/02b3f483fd60f8e0af1db1122236df4c9ccef8e3
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/tensorrt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/tensorrt.nix b/pkgs/development/cuda-modules/packages/tensorrt.nix
index 395fb494f1ba..0a1192090e90 100644
--- a/pkgs/development/cuda-modules/packages/tensorrt.nix
+++ b/pkgs/development/cuda-modules/packages/tensorrt.nix
@@ -46,7 +46,7 @@ buildRedist (
       (getLib cuda_nvrtc)
       cuda_cudart
     ]
-    ++ optionals hasJetsonCudaCapability [ libcudla ];
+    ++ optionals libcudla.meta.available [ libcudla ];
 
     preInstall =
       let
