From: "Nicolas Dumazet" <nicdumz.commits@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bazarr: fix unit: add RequiresMountsFor for data directory
Date: Tue, 31 Mar 2026 20:20:05 +0000
Message-ID: <505446.patch.8d982dd6ca4f@nixpkgs.nixlore.dev>
In-Reply-To: <505446@nixpkgs.nixlore.dev>
References: <505446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505446/commits/8d982dd6ca4f91c8c31c641fb90eb7843457cfb1
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps correctness for systems which need to mount particular
directories (impermanence, preservation). This option has no effect if
the system does not need to mount directories / if no mountpoints exist
for this directory or its parents.

Signed-off-by: Nicolas Dumazet <nicdumz.commits@gmail.com>
---
 nixos/modules/services/misc/bazarr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
index bfd708c8bbd4..e0c15f158133 100644
--- a/nixos/modules/services/misc/bazarr.nix
+++ b/nixos/modules/services/misc/bazarr.nix
@@ -72,6 +72,7 @@ in
         KillSignal = "SIGINT";
         SuccessExitStatus = "0 156";
       };
+      unitConfig.RequiresMountsFor = [ cfg.dataDir ];
     };
 
     networking.firewall = lib.mkIf cfg.openFirewall {
