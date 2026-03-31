From: "Nicolas Dumazet" <nicdumz.commits@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/seerr: fix unit: RequiresMountsFor for config directory
Date: Tue, 31 Mar 2026 20:29:03 +0000
Message-ID: <505450.patch.617918980fc8@nixpkgs.nixlore.dev>
In-Reply-To: <505450@nixpkgs.nixlore.dev>
References: <505450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505450/commits/617918980fc826f8f92330fb1300204d4ae3f90e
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
 nixos/modules/services/misc/seerr.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
index 8728371f1683..fc91fd8ba30d 100644
--- a/nixos/modules/services/misc/seerr.nix
+++ b/nixos/modules/services/misc/seerr.nix
@@ -75,6 +75,7 @@ in
         RemoveIPC = true;
         PrivateMounts = true;
       };
+      unitConfig.RequiresMountsFor = [ cfg.configDir ];
     };
 
     networking.firewall = lib.mkIf cfg.openFirewall {
