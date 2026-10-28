From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/clickhouse: reload on configuration change
Date: Wed, 28 Oct 2026 23:43:54 +0000
Message-ID: <580299.patch.f5ebbee429e8@nixpkgs.nixlore.dev>
In-Reply-To: <580299@nixpkgs.nixlore.dev>
References: <580299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580299/commits/f5ebbee429e844219ebcffc811708113140b218f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ClickHouse reloads a configuration file when its modification time
changes. Store paths all have the same one, so a switch never reached
the running server.

Reload the unit with SYSTEM RELOAD CONFIG when a generated file changes.
Settings that need a restart, like listen_host, still do.
---
 nixos/modules/services/databases/clickhouse.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
index 50c291a10be6..fcce4736a861 100644
--- a/nixos/modules/services/databases/clickhouse.nix
+++ b/nixos/modules/services/databases/clickhouse.nix
@@ -137,6 +137,15 @@ in
         TimeoutStartSec = "infinity";
       };
 
+      # the server watches modification times, which store paths never change
+      reloadTriggers = [
+        serverConfigFile
+        usersConfigFile
+        cfg.extraServerConfig
+        cfg.extraUsersConfig
+      ];
+      reload = "${cfg.package}/bin/clickhouse-client --query 'SYSTEM RELOAD CONFIG'";
+
       environment = {
         # Switching off watchdog is very important for sd_notify to work correctly.
         CLICKHOUSE_WATCHDOG_ENABLE = "0";
