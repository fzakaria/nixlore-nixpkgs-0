From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/prometheus/exporters/oxidized: init
Date: Thu, 26 Nov 2026 15:01:25 +0000
Message-ID: <593676.patch.f7a277d4a047@nixpkgs.nixlore.dev>
In-Reply-To: <593676@nixpkgs.nixlore.dev>
References: <593676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593676/commits/f7a277d4a04769bb9a9e9fe3bac8652bc0ffed6e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/prometheus/exporters.nix       |  1 +
 .../prometheus/exporters/oxidized.nix         | 46 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/prometheus/exporters/oxidized.nix

diff --git a/nixos/modules/services/monitoring/prometheus/exporters.nix b/nixos/modules/services/monitoring/prometheus/exporters.nix
index b52686d0916d..78100616734b 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters.nix
@@ -102,6 +102,7 @@ let
         "nut"
         "nvidia-gpu"
         "opnsense"
+        "oxidized"
         "pgbouncer"
         "php-fpm"
         "pihole"
diff --git a/nixos/modules/services/monitoring/prometheus/exporters/oxidized.nix b/nixos/modules/services/monitoring/prometheus/exporters/oxidized.nix
new file mode 100644
index 000000000000..3fc1e35ecd25
--- /dev/null
+++ b/nixos/modules/services/monitoring/prometheus/exporters/oxidized.nix
@@ -0,0 +1,46 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    getExe
+    mkOption
+    types
+    ;
+
+  inherit (utils) escapeSystemdExecArgs;
+
+  cfg = config.services.prometheus.exporters.oxidized;
+in
+{
+  port = 10112;
+  extraOpts = with types; {
+    url = mkOption {
+      type = str;
+      default = "http://localhost:8888";
+      example = "https://oxidized.example.com";
+      description = ''
+        URL to the Oxidized application.
+      '';
+    };
+  };
+  serviceOpts = {
+    serviceConfig = {
+      ExecStart = escapeSystemdExecArgs (
+        [
+          (getExe pkgs.oxidized-exporter)
+          "--listen"
+          "${cfg.listenAddress}:${toString cfg.port}"
+          "--url"
+          cfg.url
+        ]
+        ++ cfg.extraFlags
+      );
+    };
+  };
+}
