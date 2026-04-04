From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/intel-lpmd: init
Date: Sat, 04 Apr 2026 13:44:26 +0000
Message-ID: <506626.patch.b5ff83e0a2ac@nixpkgs.nixlore.dev>
In-Reply-To: <506626@nixpkgs.nixlore.dev>
References: <506626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506626/commits/b5ff83e0a2aca60bb5c9986d53f67311c640fecc
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ali Rizvi <perm-iterate-0b@icloud.com>
Assisted-by: OpenAI Codex (GPT-6)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/hardware/intel-lpmd.nix  | 135 ++++++++++++++++++
 3 files changed, 138 insertions(+)
 create mode 100644 nixos/modules/services/hardware/intel-lpmd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e9def64cc19a..b6a8aea30708 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -106,6 +106,8 @@
 
 - [Forgejo Runner](https://forgejo.org/docs/latest/admin/actions/), a daemon for Forgejo Actions. Available as [services.forgejo-runner](#opt-services.forgejo-runner.instances).
 
+- [Intel Low Power Mode Daemon](https://github.com/intel/intel-lpmd), a daemon that optimizes active idle power on supported Intel CPUs. Available as [services.intel-lpmd](#opt-services.intel-lpmd.enable).
+
 - [Koito](https://koito.io/), a modern, themeable scrobbler that you can use with any program that scrobbles to a custom ListenBrainz URL. Available as [services.koito](#opt-services.koito.enable).
 
 - [Zapret2](https://github.com/bol-van/zapret2), an extensible DPI bypass program. Available as [services.zapret2](#opt-services.zapret2.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9492fbce5953..92d6e0ba6369 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -711,6 +711,7 @@
   ./services/hardware/hddfancontrol.nix
   ./services/hardware/illum.nix
   ./services/hardware/inputplumber.nix
+  ./services/hardware/intel-lpmd.nix
   ./services/hardware/interception-tools.nix
   ./services/hardware/iptsd.nix
   ./services/hardware/irqbalance.nix
diff --git a/nixos/modules/services/hardware/intel-lpmd.nix b/nixos/modules/services/hardware/intel-lpmd.nix
new file mode 100644
index 000000000000..76e2128ecf3a
--- /dev/null
+++ b/nixos/modules/services/hardware/intel-lpmd.nix
@@ -0,0 +1,135 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.intel-lpmd;
+
+  shippedConfigFiles = [
+    "intel_lpmd_config.xml"
+    "intel_lpmd_config_F6_M170.xml"
+    "intel_lpmd_config_F6_M181.xml"
+    "intel_lpmd_config_F6_M189.xml"
+    "intel_lpmd_config_F6_M204.xml"
+    "intel_lpmd_config_F6_M213.xml"
+    "process_cpuset.xml"
+  ];
+
+  packageConfigDir = "${cfg.package}/share/intel-lpmd";
+
+  # Set each top-level element, appending it where a file lacks it.
+  overriddenConfigDir =
+    pkgs.runCommand "intel-lpmd-configs" { nativeBuildInputs = [ pkgs.xmlstarlet ]; }
+      ''
+        cp -r ${packageConfigDir} $out
+        chmod -R u+w $out
+        for file in $out/intel_lpmd_config*.xml; do
+          xmlstarlet ed --inplace --pf ${
+            lib.escapeShellArgs (
+              lib.concatLists (
+                lib.mapAttrsToList (name: val: [
+                  "-s"
+                  "/Configuration[not(${name})]"
+                  "-t"
+                  "elem"
+                  "-n"
+                  name
+                  "-v"
+                  (toString val)
+                  "-u"
+                  "/Configuration/${name}"
+                  "-v"
+                  (toString val)
+                ]) cfg.configOverrides
+              )
+            )
+          } "$file"
+        done
+      '';
+
+  configDir = if cfg.configOverrides == { } then packageConfigDir else overriddenConfigDir;
+in
+{
+  options = {
+    services.intel-lpmd = {
+      enable = lib.mkEnableOption "Intel's low power mode daemon";
+      package = lib.mkPackageOption pkgs "intel-lpmd" { };
+
+      configOverrides = lib.mkOption {
+        type = with lib.types; attrsOf (either int str);
+        default = { };
+        example = {
+          BalancedDef = 0;
+          PowersaverDef = 0;
+        };
+        description = ''
+          Top-level elements to set in every shipped platform configuration file,
+          `intel_lpmd_config*.xml`. Elements missing from a file are added to it.
+          The daemon refuses to start if an element is unknown or has an invalid value.
+
+          See {manpage}`intel_lpmd_config.xml(5)` and the
+          [shipped configuration files](https://github.com/intel/intel-lpmd/tree/main/data)
+          for available elements.
+          Use {option}`services.intel-lpmd.configFile` to change nested elements such as `States`.
+        '';
+      };
+
+      configFile = lib.mkOption {
+        type = with lib.types; nullOr path;
+        default = null;
+        example = lib.literalExpression "./intel_lpmd_config.xml";
+        description = ''
+          XML configuration file passed to the daemon with `--config`.
+          It takes precedence over the platform configuration files in `/etc/intel_lpmd`.
+          Process classification rules still load from `/etc/intel_lpmd`.
+
+          The module links the shipped configuration files into `/etc/intel_lpmd`.
+          Use {option}`environment.etc` to replace or disable individual files.
+        '';
+      };
+
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.configFile == null || cfg.configOverrides == { };
+        message = "services.intel-lpmd.configOverrides has no effect when services.intel-lpmd.configFile is set.";
+      }
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc = lib.genAttrs' shippedConfigFiles (name: {
+      name = "intel_lpmd/${name}";
+      value.source = "${configDir}/${name}";
+    });
+
+    services.dbus.packages = [ cfg.package ];
+
+    systemd = {
+      packages = [ cfg.package ];
+      services.intel_lpmd = {
+        wantedBy = [ "multi-user.target" ];
+        aliases = [ "org.freedesktop.intel_lpmd.service" ];
+        serviceConfig.ExecStart = [
+          ""
+          (lib.escapeShellArgs (
+            [
+              (lib.getExe' cfg.package "intel_lpmd")
+              "--systemd"
+              "--dbus-enable"
+            ]
+            ++ lib.optionals (cfg.configFile != null) [
+              "--config"
+              "${cfg.configFile}"
+            ]
+          ))
+        ];
+      };
+    };
+  };
+}
