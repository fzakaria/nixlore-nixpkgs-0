From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/lasuite-docs: also await postgresql.target in lasuite-docs-yhub-server-setup-db
Date: Fri, 13 Nov 2026 23:18:18 +0000
Message-ID: <587885.patch.30d47e99cb36@nixpkgs.nixlore.dev>
In-Reply-To: <587885@nixpkgs.nixlore.dev>
References: <587885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587885/commits/30d47e99cb3690087b11f2cf67a4cbfea2cb780d
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lasuite-docs.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
index fc9a94e9bc9e..324b8a5e5d84 100644
--- a/nixos/modules/services/web-apps/lasuite-docs.nix
+++ b/nixos/modules/services/web-apps/lasuite-docs.nix
@@ -588,8 +588,12 @@ in
 
     systemd.services.lasuite-docs-yhub-server-setup-db = {
       description = "DB setup for Y collaboration server of LaSuite docs";
-      after = optional cfg.redis.createLocally "redis-lasuite-docs.service";
-      wants = optional cfg.redis.createLocally "redis-lasuite-docs.service";
+      after =
+        optional cfg.redis.createLocally "redis-lasuite-docs.service"
+        ++ optional cfg.postgresql.createLocally "postgresql.target";
+      wants =
+        optional cfg.redis.createLocally "redis-lasuite-docs.service"
+        ++ optional cfg.postgresql.createLocally "postgresql.target";
       environment = yhubEnv;
       serviceConfig = commonServiceConfigYhub // {
         Type = "oneshot";
