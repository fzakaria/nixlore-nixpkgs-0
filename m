From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/clickhouse: Fix service not restarting on config change
Date: Sun, 14 Jun 2026 21:30:22 +0000
Message-ID: <531790.patch.7b47649de58d@nixpkgs.nixlore.dev>
In-Reply-To: <531790@nixpkgs.nixlore.dev>
References: <531790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531790/commits/7b47649de58d5a5c6f6b1e200f468790c30116d9
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/clickhouse.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
index 50c291a10be6..ab6f59034c98 100644
--- a/nixos/modules/services/databases/clickhouse.nix
+++ b/nixos/modules/services/databases/clickhouse.nix
@@ -127,6 +127,14 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
 
+      # We generate fixed config file paths (names independent from content), so
+      # we need `restartTriggers` to ensure they are used when their contents change.
+      restartTriggers =
+        lib.optional (cfg.serverConfig != { }) serverConfigFile
+        ++ lib.optional (cfg.usersConfig != { }) usersConfigFile
+        ++ lib.optional (cfg.extraServerConfig != "") cfg.extraServerConfig
+        ++ lib.optional (cfg.extraUsersConfig != "") cfg.extraUsersConfig;
+
       serviceConfig = {
         Type = "notify";
         User = "clickhouse";
