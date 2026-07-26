From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: disable NCCL per default as it fails to compile since the last update
Date: Sun, 26 Jul 2026 20:15:29 +0000
Message-ID: <546053.patch.a9bd0db5fbb7@nixpkgs.nixlore.dev>
In-Reply-To: <546053@nixpkgs.nixlore.dev>
References: <546053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546053/commits/a9bd0db5fbb77f471bf1f21ced347b1e9828221e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index b1a972d4d220..9cd81cb98993 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -24,7 +24,12 @@
   darwinMinVersionHook,
   pythonSupport ? (stdenv.buildPlatform.canExecute stdenv.hostPlatform),
   cudaSupport ? config.cudaSupport,
-  ncclSupport ? cudaSupport && cudaPackages.nccl.meta.available,
+  # CUDA+NCCL fail to compile since 1.27.0
+  # onnxruntime> /build/source/onnxruntime/contrib_ops/cuda/collective/sharded_moe.h:6:10: fatal error: contrib_ops/cuda/moe/ft_moe/moe_kernel.h: No such file or directory
+  # onnxruntime>     6 | #include "contrib_ops/cuda/moe/ft_moe/moe_kernel.h"
+  # onnxruntime>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+  # onnxruntime> compilation terminated
+  ncclSupport ? cudaSupport && cudaPackages.nccl.meta.available && false,
   openvinoSupport ? stdenv.isLinux,
   rocmSupport ? config.rocmSupport,
   coremlSupport ? stdenv.hostPlatform.isDarwin,
