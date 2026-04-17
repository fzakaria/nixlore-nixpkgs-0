From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus-postfix-exporter: add listenStream option
Date: Fri, 17 Apr 2026 14:15:25 +0000
Message-ID: <510919.patch.36107bfa79ef@nixpkgs.nixlore.dev>
In-Reply-To: <510919@nixpkgs.nixlore.dev>
References: <510919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510919/commits/36107bfa79ef1149f1c0a8fc971a565edf99b002
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows configuring the exporter's socket unit to listen on a Unix domain
socket (or any other `ListenStream=` value accepted by systemd) instead
of the default `listenAddress:port` TCP combination.
---
 .../services/monitoring/prometheus/exporters.nix    | 13 +++++++++++++
 .../monitoring/prometheus/exporters/postfix.nix     | 13 +++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index d4e3986ed122..28f3830702b4 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -588,6 +588,19 @@ in
               to a non-default value.
             '';
           }
+          {
+            assertion =
+              cfg.postfix.enable
+              ->
+                cfg.postfix.listenStream == "${cfg.postfix.listenAddress}:${toString cfg.postfix.port}"
+                || (cfg.postfix.listenAddress == "0.0.0.0" && cfg.postfix.port == 9154);
+            message = ''
+              `services.prometheus.exporters.postfix.listenAddress` and
+              `services.prometheus.exporters.postfix.port` have no effect
+              when `services.prometheus.exporters.postfix.listenStream` is set
+              to a non-default value.
+            '';
+          }
         ]
         ++ (flip map (attrNames exporterOpts) (exporter: {
           assertion = cfg.${exporter}.firewallFilter != null -> cfg.${exporter}.openFirewall;
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix b/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix
index e0abda068b2f..805fd2431903 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix
@@ -8,6 +8,7 @@
 let
   cfg = config.services.prometheus.exporters.postfix;
   inherit (lib)
+    literalExpression
     mkOption
     types
     mkIf
@@ -19,6 +20,18 @@ in
 {
   port = 9154;
   extraOpts = {
+    listenStream = mkOption {
+      type = types.str;
+      default = "${cfg.listenAddress}:${toString cfg.port}";
+      defaultText = literalExpression ''"''${config.services.prometheus.exporters.postfix.listenAddress}:''${toString config.services.prometheus.exporters.postfix.port}"'';
+      example = "/run/prometheus-postfix-exporter.sock";
+      description = ''
+        The value of `ListenStream=` in the exporter's socket unit.
+        Accepts any value supported by systemd, e.g. an IPv4/IPv6 address
+        with port, a Unix domain socket path (absolute), or an abstract
+        namespace socket prefixed with `@`.
+      '';
+    };
     package = lib.mkPackageOption pkgs "prometheus-postfix-exporter" { };
     group = mkOption {
       type = types.str;
