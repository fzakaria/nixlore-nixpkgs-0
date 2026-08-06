From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tetragon: init module
Date: Thu, 06 Aug 2026 22:58:14 +0000
Message-ID: <550029.patch.f2e7727c8156@nixpkgs.nixlore.dev>
In-Reply-To: <550029@nixpkgs.nixlore.dev>
References: <550029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550029/commits/f2e7727c8156a45e6253f932511b90b9f4cb3814
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/security/tetragon.nix | 153 +++++++++++++++++++
 2 files changed, 154 insertions(+)
 create mode 100644 nixos/modules/services/security/tetragon.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ffc2a70a7fe..3c3273b7b965 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1570,6 +1570,7 @@
   ./services/security/sslmate-agent.nix
   ./services/security/step-ca.nix
   ./services/security/tang.nix
+  ./services/security/tetragon.nix
   ./services/security/timekpr.nix
   ./services/security/tinyauth.nix
   ./services/security/tor.nix
diff --git a/nixos/modules/services/security/tetragon.nix b/nixos/modules/services/security/tetragon.nix
new file mode 100644
index 000000000000..61514d38e22b
--- /dev/null
+++ b/nixos/modules/services/security/tetragon.nix
@@ -0,0 +1,153 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.tetragon;
+  filterEnabled = option: lib.filterAttrs (name: file: file.enable) option;
+  buildFilePath = name: file: lib.defaultTo (pkgs.writeText name file.text) file.source;
+in
+{
+  options = {
+    services.tetragon = {
+      enable = lib.mkEnableOption "Tetragon eBPF-based Security Observability and Runtime Enforcement";
+      package = lib.mkPackageOption pkgs "tetragon" { };
+
+      configs = lib.mkOption {
+        description = "Override default settings.";
+        example = lib.literalExpression ''
+          {
+            "enable-process-cred" = {
+              text = "true";
+            };
+          };
+        '';
+        type = lib.types.attrsOf (
+          lib.types.submodule {
+            options = {
+              enable = lib.mkOption {
+                description = ''
+                  Whether this config file should be generated. This
+                  option allows specific config files to be disabled.
+                '';
+                type = lib.types.bool;
+                default = true;
+              };
+
+              text = lib.mkOption {
+                description = "Text of the config file.";
+                type = lib.types.nullOr lib.types.lines;
+                default = null;
+              };
+
+              source = lib.mkOption {
+                description = "Path of the source config file.";
+                type = lib.types.nullOr lib.types.path;
+                default = null;
+              };
+            };
+          }
+        );
+        default = { };
+      };
+
+      tracingPolicies = lib.mkOption {
+        description = "Tracing policies.";
+        example = lib.literalExpression ''
+          {
+            "file_monitoring.yaml" = {
+              source = pkgs.fetchurl {
+                url = "https://raw.githubusercontent.com/cilium/tetragon/refs/heads/main/examples/quickstart/file_monitoring.yaml";
+                hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+              };
+            };
+          };
+        '';
+        type = lib.types.attrsOf (
+          lib.types.submodule {
+            options = {
+              enable = lib.mkOption {
+                description = ''
+                  Whether this policy file should be generated. This
+                  option allows specific policy files to be disabled.
+                '';
+                type = lib.types.bool;
+                default = true;
+              };
+
+              text = lib.mkOption {
+                description = "Text of the policy file.";
+                type = lib.types.nullOr lib.types.lines;
+                default = null;
+              };
+
+              source = lib.mkOption {
+                description = "Path of the source policy file.";
+                type = lib.types.nullOr lib.types.path;
+                default = null;
+              };
+            };
+          }
+        );
+        default = { };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc = {
+      "tetragon/tetragon.conf.d".source = pkgs.linkFarm "tetragon.conf.d" (
+        lib.mapAttrsToList (name: file: {
+          inherit name;
+          path = buildFilePath name file;
+        }) (filterEnabled cfg.configs)
+      );
+
+      "tetragon/tetragon.tp.d".source = pkgs.linkFarm "tetragon.tp.d" (
+        lib.mapAttrsToList (name: file: {
+          inherit name;
+          path = buildFilePath name file;
+        }) (filterEnabled cfg.tracingPolicies)
+      );
+    };
+
+    systemd.services = {
+      tetragon = {
+        description = "Tetragon eBPF-based Security Observability and Runtime Enforcement";
+        unitConfig.DefaultDependencies = "no";
+        after = [
+          "network.target"
+          "local-fs.target"
+        ];
+        documentation = [ "https://tetragon.io/" ];
+
+        startLimitBurst = 10;
+        startLimitIntervalSec = 120;
+
+        serviceConfig = {
+          User = "root";
+          Group = "root";
+          ExecStart = [
+            "${lib.getExe cfg.package}"
+          ];
+          Restart = "on-failure";
+          RestartSec = 5;
+        };
+
+        wantedBy = [ "multi-user.target" ];
+
+        restartTriggers = [
+          config.environment.etc."tetragon/tetragon.conf.d".source
+          config.environment.etc."tetragon/tetragon.tp.d".source
+        ];
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ RoGreat ];
+}
