From: "frederickshen" <frederickshen@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/oxidns: init module
Date: Wed, 21 Oct 2026 07:27:00 +0000
Message-ID: <576717.patch.423dbe8eb72d@nixpkgs.nixlore.dev>
In-Reply-To: <576717@nixpkgs.nixlore.dev>
References: <576717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576717/commits/423dbe8eb72d1f6a0b0570056990ccf5233dd677
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/networking/oxidns.nix | 104 +++++++++++++++++++
 nixos/tests/all-tests.nix                    |   1 +
 nixos/tests/oxidns.nix                       |  55 ++++++++++
 pkgs/by-name/ox/oxidns/package.nix           |  10 +-
 5 files changed, 169 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/networking/oxidns.nix
 create mode 100644 nixos/tests/oxidns.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bc5b59130144..b9e295787dff 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1404,6 +1404,7 @@
   ./services/networking/opkssh/opkssh.nix
   ./services/networking/ostinato.nix
   ./services/networking/owamp.nix
+  ./services/networking/oxidns.nix
   ./services/networking/p2pool.nix
   ./services/networking/pangolin.nix
   ./services/networking/pdns-recursor.nix
diff --git a/nixos/modules/services/networking/oxidns.nix b/nixos/modules/services/networking/oxidns.nix
new file mode 100644
index 000000000000..605823de7666
--- /dev/null
+++ b/nixos/modules/services/networking/oxidns.nix
@@ -0,0 +1,104 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.oxidns;
+
+  yaml = pkgs.formats.yaml { };
+
+  pluginSubmodule = lib.types.submodule {
+    options = {
+      tag = lib.mkOption {
+        type = lib.types.str;
+        description = "Unique identifier for this plugin instance.";
+      };
+      type = lib.mkOption {
+        type = lib.types.str;
+        description = "Plugin type, e.g. forward, domain_set, udp_server.";
+      };
+      args = lib.mkOption {
+        type = lib.types.anything;
+        default = { };
+        description = "Plugin-specific arguments, passed through to YAML verbatim.";
+      };
+    };
+  };
+
+  configFile = yaml.generate "oxidns.yaml" cfg.settings;
+in
+{
+  options.services.oxidns = {
+    enable = lib.mkEnableOption "OxiDNS";
+
+    package = lib.mkPackageOption pkgs "oxidns" { };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = yaml.type;
+
+        options = {
+          plugins = lib.mkOption {
+            type = lib.types.listOf pluginSubmodule;
+            default = [ ];
+            description = ''
+              Ordered list of plugin instances.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = ''
+        OxiDNS configuration. See the [OxiDNS documentation](https://github.com/svenshi/oxidns) for the full configuration schema.
+      '';
+    };
+
+    configFile = lib.mkOption {
+      type = lib.types.path;
+      readOnly = true;
+      description = "Generated YAML configuration path.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.oxidns.configFile = configFile;
+
+    systemd.services.oxidns = {
+      description = "OxiDNS DNS engine";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      serviceConfig = {
+        ExecStartPre = "${cfg.package}/bin/oxidns check -c ${cfg.configFile}";
+        ExecStart = "${cfg.package}/bin/oxidns start -c ${cfg.configFile}";
+        WorkingDirectory = "%S/oxidns";
+        Restart = "on-failure";
+        RestartSec = 5;
+
+        DynamicUser = true;
+
+        StateDirectory = "oxidns";
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+          "AF_NETLINK"
+        ];
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index df104759442b..fb347afce2f9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1425,6 +1425,7 @@ in
   owi = runTest ./owi.nix;
   owncast = runTest ./owncast.nix;
   oxidized = handleTest ./oxidized.nix { };
+  oxidns = handleTest ./oxidns.nix { };
   oxwm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./oxwm.nix;
   pacemaker = runTest ./pacemaker.nix;
   packagekit = runTest ./packagekit.nix;
diff --git a/nixos/tests/oxidns.nix b/nixos/tests/oxidns.nix
new file mode 100644
index 000000000000..50bc2657fde7
--- /dev/null
+++ b/nixos/tests/oxidns.nix
@@ -0,0 +1,55 @@
+{
+  system ? builtins.currentSystem,
+  pkgs ? import ../.. {
+    inherit system;
+    config = { };
+  },
+}:
+pkgs.testers.runNixOSTest {
+  name = "oxidns-module";
+
+  nodes.machine = {
+    services.oxidns = {
+      enable = true;
+
+      settings = {
+        log.level = "info";
+        plugins = [
+          {
+            tag = "test-forward";
+            type = "forward";
+            args = {
+              concurrent = 2;
+              response_selection = "prefer_positive";
+              upstreams = [
+                { addr = "udp://8.8.8.8:53"; }
+                { addr = "udp://1.1.1.1:53"; }
+              ];
+            };
+          }
+          {
+            tag = "udp-in";
+            type = "udp_server";
+            args = {
+              entry = "test-forward";
+              listen = "127.0.0.1:5353";
+            };
+          }
+        ];
+      };
+    };
+
+    networking.firewall.allowedUDPPorts = [ 5353 ];
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("oxidns.service")
+    machine.succeed("systemctl is-active oxidns.service")
+
+    machine.succeed("${pkgs.dig}/bin/dig @127.0.0.1 -p 5353 example.com A")
+
+    machine.stop_job("oxidns.service")
+    machine.wait_until_fails("systemctl is-active oxidns.service")
+  '';
+}
diff --git a/pkgs/by-name/ox/oxidns/package.nix b/pkgs/by-name/ox/oxidns/package.nix
index fdfa4460ee80..b6c6c78867c7 100644
--- a/pkgs/by-name/ox/oxidns/package.nix
+++ b/pkgs/by-name/ox/oxidns/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
+  nixosTests,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxidns";
@@ -21,13 +22,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Most tests need the internet
   doCheck = false;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      oxidns = nixosTests.oxidns;
+    };
+  };
 
   meta = {
     description = "A high-performance, programmable DNS engine in Rust with flexible pipeline-based routing";
     homepage = "https://github.com/svenshi/oxidns";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = [ ];
     mainProgram = "oxidns";
   };
 })
