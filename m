From: "Nicolas Dumazet" <nicdumz.commits@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grocy: enforce data directory presence
Date: Tue, 17 Mar 2026 20:30:06 +0000
Message-ID: <500821.patch.10183441d061@nixpkgs.nixlore.dev>
In-Reply-To: <500821@nixpkgs.nixlore.dev>
References: <500821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500821/commits/10183441d061a972f33975746fc78f49d439eaa6
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of mounted directories, systemd needs to know that this
script depends on this path to add the adequate dependency.
---
 nixos/modules/services/web-apps/grocy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
index d6095b50fa8a..8106cc06fd2b 100644
--- a/nixos/modules/services/web-apps/grocy.nix
+++ b/nixos/modules/services/web-apps/grocy.nix
@@ -216,6 +216,7 @@ in
     systemd.services.grocy-setup = {
       wantedBy = [ "multi-user.target" ];
       before = [ "phpfpm-grocy.service" ];
+      unitConfig.RequiresMountsFor = [ cfg.dataDir ];
       script = ''
         rm -rf ${cfg.dataDir}/viewcache/*
       '';
