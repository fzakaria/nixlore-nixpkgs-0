From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.mysql: if galeraCluster.enable wait for network-online.target
Date: Wed, 22 Jul 2026 22:39:55 +0000
Message-ID: <544710.patch.0a8672d9160f@nixpkgs.nixlore.dev>
In-Reply-To: <544710@nixpkgs.nixlore.dev>
References: <544710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544710/commits/0a8672d9160f2eb97fe329662e9534405725562f
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index cfd7c8c76af3..7f7afe639f54 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -527,7 +527,8 @@ in
     systemd.services.mysql = {
       description = "MySQL Server";
 
-      after = [ "network.target" ];
+      after = [ "network.target" ] ++ lib.optional cfg.galeraCluster.enable "network-online.target";
+      wants = lib.optional cfg.galeraCluster.enable "network-online.target";
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [ cfg.configFile ];
 
