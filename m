From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kubo: only set programs.fuse.userAllowOther if required
Date: Wed, 22 Oct 2025 15:37:12 +0000
Message-ID: <454579.patch.e4cdf3a3a19d@nixpkgs.nixlore.dev>
In-Reply-To: <454579@nixpkgs.nixlore.dev>
References: <454579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454579/commits/e4cdf3a3a19d74f283ef13aed8b7e1e6073835e3
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `services.kubo.settings.Mounts.FuseAllowOther` is set to `false`, we don't need to set `programs.fuse.userAllowOther` to `true`.
---
 nixos/modules/services/network-filesystems/kubo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/kubo.nix b/nixos/modules/services/network-filesystems/kubo.nix
index 9f3d4cb0e88a..b2eeeb224e10 100644
--- a/nixos/modules/services/network-filesystems/kubo.nix
+++ b/nixos/modules/services/network-filesystems/kubo.nix
@@ -339,7 +339,7 @@ in
     boot.kernel.sysctl."net.core.rmem_max" = lib.mkDefault 2500000;
     boot.kernel.sysctl."net.core.wmem_max" = lib.mkDefault 2500000;
 
-    programs.fuse = lib.mkIf cfg.autoMount {
+    programs.fuse = lib.mkIf (cfg.autoMount && cfg.settings.Mounts.FuseAllowOther) {
       userAllowOther = true;
     };
 
