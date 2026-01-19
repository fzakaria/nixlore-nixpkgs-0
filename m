From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] nixos/telegraf: replace bash wrapper in `ExecStartPre`
Date: Mon, 19 Jan 2026 14:25:21 +0000
Message-ID: <481640.patch.0b7d9eb206d5@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/0b7d9eb206d5848e1e15242595b9e73b91bfad5c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/telegraf.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/monitoring/telegraf.nix b/nixos/modules/services/monitoring/telegraf.nix
index bcdd2ece5718..6f768ded26c4 100644
--- a/nixos/modules/services/monitoring/telegraf.nix
+++ b/nixos/modules/services/monitoring/telegraf.nix
@@ -72,15 +72,13 @@ in
           ++ lib.optional (config.services.telegraf.extraConfig.inputs ? ping) pkgs.iputils;
         serviceConfig = {
           EnvironmentFile = config.services.telegraf.environmentFiles;
-          ExecStartPre = lib.optional (config.services.telegraf.environmentFiles != [ ]) (
-            pkgs.writeShellScript "pre-start" ''
-              umask 077
-              ${pkgs.envsubst}/bin/envsubst -i "${configFile}" > /var/run/telegraf/config.toml
-            ''
-          );
+          ExecStartPre = lib.optional (
+            config.services.telegraf.environmentFiles != [ ]
+          ) "${pkgs.envsubst}/bin/envsubst -i '${configFile}' -o /var/run/telegraf/config.toml";
           ExecStart = "${cfg.package}/bin/telegraf -config ${finalConfigFile}";
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
           RuntimeDirectory = "telegraf";
+          RuntimeDirectoryMode = "0700";
           User = "telegraf";
           Group = "telegraf";
           Restart = "on-failure";
