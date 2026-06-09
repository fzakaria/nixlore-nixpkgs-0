From: "DerGrumpf" <phil.keier@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] nixos/gs1200-exporter: init module
Date: Tue, 09 Jun 2026 00:29:30 +0000
Message-ID: <529715.patch.db1d13a11270@nixpkgs.nixlore.dev>
In-Reply-To: <529715@nixpkgs.nixlore.dev>
References: <529715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529715/commits/db1d13a11270ed7119091ea3befc4612185e65c1
X-GitHub-Login: W1Z44RD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/monitoring/gs1200-exporter.nix   | 95 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/gs1200-exporter.nix               | 20 ++++
 4 files changed, 117 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/gs1200-exporter.nix
 create mode 100644 nixos/tests/gs1200-exporter.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1e72cd36c9bc..9f1374926b11 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1033,6 +1033,7 @@
   ./services/monitoring/grafana-to-ntfy.nix
   ./services/monitoring/grafana.nix
   ./services/monitoring/graphite.nix
+  ./services/monitoring/gs1200-exporter.nix
   ./services/monitoring/hdaps.nix
   ./services/monitoring/heapster.nix
   ./services/monitoring/incron.nix
diff --git a/nixos/modules/services/monitoring/gs1200-exporter.nix b/nixos/modules/services/monitoring/gs1200-exporter.nix
new file mode 100644
index 000000000000..96be5a9d659f
--- /dev/null
+++ b/nixos/modules/services/monitoring/gs1200-exporter.nix
@@ -0,0 +1,95 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.gs1200-exporter;
+in
+{
+  meta.maintainers = with lib.maintainers; [ DerGrumpf ];
+
+  options.services.gs1200-exporter = {
+    enable = lib.mkEnableOption "gs1200-exporter";
+
+    address = lib.mkOption {
+      type = lib.types.str;
+      description = "IP address or hostname of the GS1200 switch.";
+      example = "192.168.1.3";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 9934;
+      description = "Port on which to expose Prometheus metrics.";
+    };
+
+    passwordFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Path to a file containing the password to log in to the GS1200 web interface.
+        This is the recommended option as it avoids storing the password in the Nix store.
+        Compatible with sops-nix and agenix.
+      '';
+      example = "/run/secrets/gs1200-password";
+    };
+
+    debug = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable debug logging. Logs are accessible via journalctl -u gs1200-exporter.";
+    };
+
+    verbose = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Enable verbose logging. Logs are accessible via journalctl -u gs1200-exporter.";
+    };
+
+    json = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Output logs in JSON format. Logs are accessible via journalctl -u gs1200-exporter.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    systemd.services.gs1200-exporter = {
+      description = "Prometheus exporter for Zyxel GS1200 switches";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        DynamicUser = true;
+        Restart = "always";
+
+        # Hardening
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        CapabilityBoundingSet = "";
+      };
+
+      script =
+        let
+          args = lib.concatStringsSep " " (
+            [
+              "--address ${cfg.address}"
+              "--port ${toString cfg.port}"
+            ]
+            ++ lib.optional cfg.debug "--debug"
+            ++ lib.optional cfg.verbose "--verbose"
+            ++ lib.optional cfg.json "--json"
+          );
+        in
+        ''
+          export GS1200_PASSWORD=$(cat ${cfg.passwordFile})
+          exec ${lib.getExe pkgs.gs1200-exporter} ${args}
+        '';
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 87a361f8298a..362444eb8cbb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -697,6 +697,7 @@ in
   grocy = runTest ./grocy.nix;
   grow-partition = runTest ./grow-partition.nix;
   grub = runTest ./grub.nix;
+  gs1200-exporter = runTest ./gs1200-exporter.nix;
   guacamole-server = runTest ./guacamole-server.nix;
   guix = handleTest ./guix { };
   gvisor = runTest ./gvisor.nix;
diff --git a/nixos/tests/gs1200-exporter.nix b/nixos/tests/gs1200-exporter.nix
new file mode 100644
index 000000000000..5f4b4c611c36
--- /dev/null
+++ b/nixos/tests/gs1200-exporter.nix
@@ -0,0 +1,20 @@
+{ lib, ... }:
+{
+  name = "gs1200-exporter";
+  meta.maintainers = with lib.maintainers; [ DerGrumpf ];
+  nodes.machine = _: {
+    services.gs1200-exporter = {
+      enable = true;
+      address = "192.168.2.4";
+      passwordFile = "/run/secrets/gs1200-password";
+    };
+    systemd.tmpfiles.rules = [
+      "f /run/secrets/gs1200-password 0400 root root - testpassword"
+    ];
+  };
+  testScript = ''
+    machine.wait_for_unit("gs1200-exporter.service")
+    machine.wait_for_open_port(9934)
+    machine.succeed("curl -f http://localhost:9934/metrics")
+  '';
+}
