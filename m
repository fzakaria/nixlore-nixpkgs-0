From: "Fede Barcelona" <fede_rico_94@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] comfyui: support darwin
Date: Thu, 24 Sep 2026 13:32:18 +0000
Message-ID: <566509.patch.6ba24c8a5f2c@nixpkgs.nixlore.dev>
In-Reply-To: <566509@nixpkgs.nixlore.dev>
References: <566509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566509/commits/6ba24c8a5f2ccf2325a94d242b016cf5bbfc8f0c
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream supports Apple Silicon through PyTorch's MPS backend. The CUDA
overrides are no-ops on darwin, so the cached torch is used. Linux
derivations are unchanged.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/comfyui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 90de37186be1..50f3f4c9b2c9 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -135,6 +135,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       caniko
       SuperSandro2000
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
