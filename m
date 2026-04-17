From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/prometheus-node-exporter: add listenStream option
Date: Fri, 17 Apr 2026 14:15:24 +0000
Message-ID: <510919.patch.eddbb28f5281@nixpkgs.nixlore.dev>
In-Reply-To: <510919@nixpkgs.nixlore.dev>
References: <510919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510919/commits/eddbb28f52810bffdef15f1656cbdbf838f20e34
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows configuring the exporter's socket unit to listen on a Unix domain
socket (or any other `ListenStream=` value accepted by systemd) instead
of the default `listenAddress:port` TCP combination.
---
 .../services/monitoring/prometheus/exporters.nix   | 13 +++++++++++++
 .../monitoring/prometheus/exporters/node.nix       | 14 +++++++++++++-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index a6317a032235..d4e3986ed122 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -575,6 +575,19 @@ in
               `services.prometheus.exporters.pgbouncer.connectionString` are mutually exclusive!
             '';
           }
+          {
+            assertion =
+              cfg.node.enable
+              ->
+                cfg.node.listenStream == "${cfg.node.listenAddress}:${toString cfg.node.port}"
+                || (cfg.node.listenAddress == "0.0.0.0" && cfg.node.port == 9100);
+            message = ''
+              `services.prometheus.exporters.node.listenAddress` and
+              `services.prometheus.exporters.node.port` have no effect
+              when `services.prometheus.exporters.node.listenStream` is set
+              to a non-default value.
+            '';
+          }
         ]
         ++ (flip map (attrNames exporterOpts) (exporter: {
           assertion = cfg.${exporter}.firewallFilter != null -> cfg.${exporter}.openFirewall;
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/node.nix b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
index 82bb7c804294..db89cee068ff 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/node.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/node.nix
@@ -2,13 +2,13 @@
   config,
   lib,
   pkgs,
-  options,
   ...
 }:
 
 let
   cfg = config.services.prometheus.exporters.node;
   inherit (lib)
+    literalExpression
     mkOption
     types
     concatStringsSep
@@ -22,6 +22,18 @@ in
 {
   port = 9100;
   extraOpts = {
+    listenStream = mkOption {
+      type = types.str;
+      default = "${cfg.listenAddress}:${toString cfg.port}";
+      defaultText = literalExpression ''"''${config.services.prometheus.exporters.node.listenAddress}:''${toString config.services.prometheus.exporters.node.port}"'';
+      example = "/run/prometheus-node-exporter.sock";
+      description = ''
+        The value of `ListenStream=` in the exporter's socket unit.
+        Accepts any value supported by systemd, e.g. an IPv4/IPv6 address
+        with port, a Unix domain socket path (absolute), or an abstract
+        namespace socket prefixed with `@`.
+      '';
+    };
     enabledCollectors = mkOption {
       type = types.listOf types.str;
       default = [ ];
