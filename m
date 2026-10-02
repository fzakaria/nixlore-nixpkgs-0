From: "heki" <186204649+ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nvidia: enable acpid with mkDefault
Date: Fri, 02 Oct 2026 19:17:15 +0000
Message-ID: <569549.patch.23f2c6d04620@nixpkgs.nixlore.dev>
In-Reply-To: <569549@nixpkgs.nixlore.dev>
References: <569549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569549/commits/23f2c6d0462003145d3a81b8c8b248e38d73862b
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, one has to `lib.mkForce false`.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 68ed2cb3a3fb..91424fbb643d 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -777,7 +777,7 @@ in
               })
             ];
 
-          services.acpid.enable = true;
+          services.acpid.enable = lib.mkDefault true;
 
           services.dbus.packages = lib.optional cfg.dynamicBoost.enable nvidia_x11.bin;
 
