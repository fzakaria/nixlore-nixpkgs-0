From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] aws-ofi-nccl: limit platforms to Linux
Date: Tue, 27 Oct 2026 21:51:14 +0000
Message-ID: <579809.patch.e420ef450add@nixpkgs.nixlore.dev>
In-Reply-To: <579809@nixpkgs.nixlore.dev>
References: <579809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579809/commits/e420ef450add0a19679c7e28a3988609c1e4a241
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin needs CUDA and libfabric's rdma-core providers, which nixpkgs only has on Linux.

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/aw/aws-ofi-nccl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/aws-ofi-nccl/package.nix b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
index 9d7c26abf405..e7fc9d28c66d 100644
--- a/pkgs/by-name/aw/aws-ofi-nccl/package.nix
+++ b/pkgs/by-name/aw/aws-ofi-nccl/package.nix
@@ -64,6 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/aws/aws-ofi-nccl/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jlesquembre ];
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 })
