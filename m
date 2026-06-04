From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/iocaine: init module
Date: Thu, 04 Jun 2026 02:21:27 +0000
Message-ID: <527821.patch.cd3f02d26a4e@nixpkgs.nixlore.dev>
In-Reply-To: <527821@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821/commits/cd3f02d26a4e2948b777c0b14a8c2bb453e5ff50
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/iocaine.nix | 226 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/iocaine.nix                       |  61 +++++
 5 files changed, 291 insertions(+)
 create mode 100644 nixos/modules/services/networking/iocaine.nix
 create mode 100644 nixos/tests/iocaine.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e7b31bc1d418..1a89b32a19d9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -100,6 +100,8 @@
 
 - [vellum](https://github.com/greyxp1/vellum) is a live screen annotation overlay for Wayland. Available as [programs.vellum](#opt-programs.vellum.enable).
 
+- [iocaine](https://git.madhouse-project.org/iocaine/iocaine) is a defense mechanism against unwanted scrapers. Available as [services.iocaine](#opt-services.iocaine.enable).
+
 - [stash-clipboard](https://github.com/NotAShelf/stash), a Wayland clipboard "manager" with fast persistent history and multi-media support. Available as [services.stash-clipboard](#opt-services.stash-clipboard.enable).
 
 - [OO7](https://github.com/linux-credentials/oo7) is a desktop-agnostic Secret Service provider. Available as [services.oo7](#opt-services.oo7.enable)
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9908b69a1f32..2a6641c237f4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1282,6 +1282,7 @@
   ./services/networking/imaginary.nix
   ./services/networking/inadyn.nix
   ./services/networking/inspircd.nix
+  ./services/networking/iocaine.nix
   ./services/networking/iodine.nix
   ./services/networking/iperf3.nix
   ./services/networking/ircd-hybrid/default.nix
diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
new file mode 100644
index 000000000000..9ac0a8a12659
--- /dev/null
+++ b/nixos/modules/services/networking/iocaine.nix
@@ -0,0 +1,226 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    any
+    getExe
+    hasPrefix
+    mapAttrsToList
+    mkIf
+    literalExpression
+    mkEnableOption
+    mkMerge
+    mkOption
+    mkPackageOption
+    optional
+    optionals
+    ;
+
+  inherit (lib.types)
+    attrsOf
+    bool
+    listOf
+    nullOr
+    path
+    str
+    submodule
+    ;
+
+  cfg = config.services.iocaine;
+
+  jsonFormat = pkgs.formats.json { };
+
+  hasUDSbind = any (hasPrefix "/") (
+    mapAttrsToList (_server: cfg: cfg.bind) (cfg.settings.server or { })
+  );
+
+  ifHasSettings = optional (cfg.settings != null);
+
+  hasFirewall = cfg.settings.firewall.enable;
+
+  description = "iocaine, the deadliest poison known to AI";
+in
+{
+  options.services.iocaine = {
+    enable = mkEnableOption description;
+
+    package = mkPackageOption pkgs "iocaine" { };
+
+    environment = mkOption {
+      default = { };
+      type = attrsOf str;
+      description = "Environment variables for iocaine.";
+      example = literalExpression ''
+        {
+          RUST_LOG = "info";
+          RUST_BACKTRACE = "1";
+        }
+      '';
+    };
+
+    settings = mkOption {
+      type = nullOr (submodule {
+        freeformType = jsonFormat.type;
+
+        options = {
+          firewall.enable = mkOption {
+            default = false;
+            type = bool;
+            description = "Enables the firewall";
+            example = true;
+          };
+        };
+      });
+      default = null;
+      description = ''
+        The configuration for iocaine.
+        See [the configuration reference](https://iocaine.madhouse-project.org/documentation/3/configuration/)
+        for full documentation on the fields.
+      '';
+      example = literalExpression ''
+        {
+          server.default = {
+            bind = "localhost:2137";
+            mode = "http";
+            use.handler-from = "default";
+          };
+
+          handler.default = {
+            settings = {
+              "ai-robots-txt-path" = "/etc/iocaine/data/ai.robots.txt-robots.json";
+              sources = {
+                training-corpus = [
+                  "/data/corpus/1984.txt"
+                  "/data/corpus/brave-new-world.txt"
+                ];
+                wordlists = [ "/data/corpus/words.txt" ];
+              };
+            };
+          };
+        }
+      '';
+    };
+
+    extraSettingsPaths = mkOption {
+      type = listOf path;
+      default = [ ];
+      description = "Configuration paths to run iocaine with. Useful for secrets";
+      example = literalExpression ''
+        [
+          "/etc/iocaine/iocaine.json"
+          ./iocaine.json
+        ]
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.etc."iocaine/iocaine.json" = mkIf (cfg.settings != null) {
+      source = jsonFormat.generate "iocaine.json" cfg.settings;
+    };
+
+    systemd.services = mkMerge [
+      {
+        iocaine = {
+          inherit description;
+
+          wantedBy = [ "multi-user.target" ];
+          after = [ "network.target" ];
+
+          environment = {
+            HOME = "%S/home";
+          }
+          // cfg.environment;
+
+          restartTriggers =
+            (ifHasSettings config.environment.etc."iocaine/iocaine.json".source) ++ cfg.extraSettingsPaths;
+
+          stopIfChanged = false;
+
+          serviceConfig = {
+            Type = "notify";
+            ExecStart = toString (
+              [
+                (getExe cfg.package)
+              ]
+              ++ (map (path: "--config-path=${path}") (
+                (ifHasSettings "/etc/iocaine/iocaine.json") ++ cfg.extraSettingsPaths
+              ))
+              ++ [ "start" ]
+            );
+
+            Restart = "on-failure";
+            DynamicUser = true;
+            UMask = "0077";
+            LimitNOFILE = 524288;
+
+            StateDirectory = "iocaine";
+            WorkingDirectory = "%S/iocaine";
+            RuntimeDirectory = "iocaine";
+
+            ProtectSystem = "strict";
+            ProtectClock = true;
+            ProtectHostname = true;
+            ProtectProc = "invisible";
+            ProtectControlGroups = true;
+            ProtectKernelModules = true;
+            ProtectKernelTunables = true;
+            ProtectKernelLogs = true;
+            ProtectHome = true;
+
+            PrivateTmp = true;
+            PrivateDevices = true;
+            PrivateUsers = !hasFirewall;
+
+            SystemCallArchitectures = "native";
+            DevicePolicy = "closed";
+            LockPersonality = true;
+            MemoryDenyWriteExecute = false;
+            NoNewPrivileges = true;
+
+            RestrictAddressFamilies =
+              (optionals hasUDSbind [
+                "AF_INET"
+                "AF_INET6"
+                "AF_UNIX"
+              ])
+              ++ (optionals hasFirewall [ "AF_NETLINK" ]);
+
+            RestrictNamespaces = true;
+            RestrictRealtime = true;
+            SystemCallFilter = [
+              "@system-service"
+              "~@privileged"
+              "~@resources"
+            ];
+
+            CapabilityBoundingSet = mkIf hasFirewall [ "CAP_NET_ADMIN" ];
+            AmbientCapabilities = mkIf hasFirewall [ "CAP_NET_ADMIN" ];
+          };
+        };
+      }
+
+      (
+        let
+          iocaineDep = {
+            requires = [ "iocaine.service" ];
+            after = [ "iocaine.service" ];
+            serviceConfig.SupplementaryGroups = [ "iocaine" ];
+          };
+        in
+        {
+          nginx = mkIf (config.services.nginx.enable && hasUDSbind) iocaineDep;
+          caddy = mkIf (config.services.caddy.enable && hasUDSbind) iocaineDep;
+        }
+      )
+    ];
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ poz ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 392b9d75e892..6816d382391d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -927,6 +927,7 @@ in
   inventree = runTest ./inventree.nix;
   invidious = runTest ./invidious.nix;
   invoiceplane = runTest ./invoiceplane.nix;
+  iocaine = runTest ./iocaine.nix;
   iodine = runTest ./iodine.nix;
   iosched = runTest ./iosched.nix;
   ipget = runTest ./ipget.nix;
diff --git a/nixos/tests/iocaine.nix b/nixos/tests/iocaine.nix
new file mode 100644
index 000000000000..ace4652ce0d4
--- /dev/null
+++ b/nixos/tests/iocaine.nix
@@ -0,0 +1,61 @@
+{ lib, ... }:
+{
+  name = "iocaine";
+  meta.maintainers = with lib.maintainers; [ poz ];
+
+  nodes = {
+    iocaine_default = {
+      services.iocaine = {
+        enable = true;
+      };
+    };
+
+    reverse_proxy_integration = {
+      services.iocaine = {
+        enable = true;
+        settings.server.main = {
+          bind = "/run/iocaine/iocaine.socket";
+          unix-socket-access = "group";
+          mode = "http";
+          use = {
+            handler-from = "default";
+          };
+        };
+        settings.handler.default = { };
+      };
+
+      services.caddy = {
+        enable = true;
+        globalConfig = ''
+          http_port 8080
+          https_port 8081
+        '';
+      };
+
+      services.nginx.enable = true;
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    iocaine_default.wait_for_unit("iocaine.service")
+    iocaine_default.fail("curl -s --show-error --fail http://127.0.0.1:42069/random-path/yes/")
+    iocaine_default.fail("curl -s --show-error --fail http://127.0.0.1:42069/ -A 'Googlebot'")
+    iocaine_default.succeed("curl -s --show-error --fail http://127.0.0.1:42069/a/path/very/deep/into/the/forest/ -A 'Perplexity'")
+    iocaine_default.fail("curl -s --show-error --fail http://127.0.0.1:42042/metrics")
+
+    reverse_proxy_integration.wait_for_unit("iocaine.service")
+    reverse_proxy_integration.wait_for_unit("caddy.service")
+    reverse_proxy_integration.wait_for_unit("nginx.service")
+    reverse_proxy_integration.stop_job("nginx")
+    reverse_proxy_integration.stop_job("caddy")
+    reverse_proxy_integration.stop_job("iocaine")
+    reverse_proxy_integration.start_job("nginx")
+    reverse_proxy_integration.succeed("systemctl is-active iocaine.service")
+    reverse_proxy_integration.stop_job("nginx")
+    reverse_proxy_integration.stop_job("iocaine")
+    reverse_proxy_integration.start_job("caddy")
+    reverse_proxy_integration.succeed("systemctl is-active iocaine.service")
+  '';
+}
