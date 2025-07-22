From: "Parnell Springmeyer" <parnell@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/55] terraform-cloud-agent: init at 1.13.0
Date: Tue, 22 Jul 2025 00:26:25 +0000
Message-ID: <427277.patch.d85ffa3ca294@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/d85ffa3ca294e9a099937442b68503b95411b12c
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds a derivation for the [`terraform-cloud-agent`][1]
executable and a NixOS module that defines a systemd service for
running that agent.

[1]: https://developer.hashicorp.com/terraform/cloud-docs/agents.

`stripRoot = false`

Specify the hash

Install tfc-agent binaries to `$out/bin`

Declare the `mainProgram` metadata for this package

... so that it can be used with `lib.getExe`.

Use `lib.getExe`

Suggested by @jsoo1.

Use freeformType for NixOS options that are turned into flags

Suggested by @jsoo1.

No need to guard on whether `cache-dir` and `data-dir` are null

Suggested by @jsoo1.

Ensure `/etc/terraform-cloud-agent/`

Suggested by @jsoo1.

Use the systemd-configured configuration directory

Use the standard systemd environment identifiers `%S` and `%C`

Suggested by @jsoo1.

Add `user` and `group` and drop privileges

Rider: add sandoxing arguments cribbed from the nginx module.

Just give the `flags` attrset as an argument

Sequence after `network-online.target` instead

... since that's what we really mean.

Add doc strings and examples
---
 nixos/modules/module-list.nix                 |   1 +
 .../terraform-cloud-agent/default.nix         | 188 ++++++++++++++++++
 .../terraform-cloud-agent/default.nix         |  31 +++
 pkgs/top-level/all-packages.nix               |   2 +
 4 files changed, 222 insertions(+)
 create mode 100644 nixos/modules/services/infrastructure/terraform-cloud-agent/default.nix
 create mode 100644 pkgs/tools/infrastructure/terraform-cloud-agent/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8ecdc692ef5d..d488c6d83d1e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -688,6 +688,7 @@
   ./services/home-automation/zigbee2mqtt.nix
   ./services/home-automation/zwave-js.nix
   ./services/home-automation/zwave-js-ui.nix
+  ./services/infrastructure/terraform-cloud-agent/default.nix
   ./services/logging/SystemdJournal2Gelf.nix
   ./services/logging/awstats.nix
   ./services/logging/filebeat.nix
diff --git a/nixos/modules/services/infrastructure/terraform-cloud-agent/default.nix b/nixos/modules/services/infrastructure/terraform-cloud-agent/default.nix
new file mode 100644
index 000000000000..c2c329e2828d
--- /dev/null
+++ b/nixos/modules/services/infrastructure/terraform-cloud-agent/default.nix
@@ -0,0 +1,188 @@
+{ config, lib, pkgs, ... }:
+let
+  cfg = config.services.terraform-cloud-agent;
+
+  packageWithMain = lib.types.addCheck lib.types.package (x: x ? meta.mainProgram);
+in
+{
+  options.services.terraform-cloud-agent = {
+    enable = lib.mkEnableOption "terraform-cloud-agent";
+
+    tokenPath = lib.mkOption {
+      type = lib.types.str;
+      default = "$CONFIGURATION_DIRECTORY/token";
+      description = "Path to the Terraform Cloud token this agent should use.";
+      example = "/etc/terraform-cloud-agent/token";
+    };
+
+    hooks = lib.mkOption {
+      description = "Set of hooks the TFC agent should run (if any).";
+      default = {};
+      type = lib.types.submodule {
+        options = {
+          pre-plan = lib.mkOption {
+            type = lib.types.nullOr packageWithMain;
+            default = null;
+            description = "Terraform pre-plan hook script.";
+            example = lib.literalExpression ''
+              pkgs.writeShellApplication {
+                name = "pre-plan";
+                text = "echo 'TESTING 123'";
+              };
+            '';
+          };
+
+          post-plan = lib.mkOption {
+            type = lib.types.nullOr packageWithMain;
+            default = null;
+            description = "Terraform post-plan hook script.";
+          };
+
+          pre-apply = lib.mkOption {
+            type = lib.types.nullOr packageWithMain;
+            default = null;
+            description = "Terraform pre-apply hook script.";
+          };
+
+          post-apply = lib.mkOption {
+            type = lib.types.nullOr packageWithMain;
+            default = null;
+            description = "Terraform post-apply hook script.";
+          };
+        };
+      };
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "tfc-agent";
+      description = "User account under which terraform-cloud-agent runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "tfc-agent";
+      description = "Group account under which terraform-cloud-agent runs.";
+    };
+
+    flags = lib.mkOption {
+      description = "Set of NixOS options that are used as flags to the tfc-agent executable.";
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf lib.types.str;
+
+        options = {
+          name = lib.mkOption {
+            type = lib.types.str;
+            description = "Name of the tfc-agent process.";
+            example = "silly-rhino-balderdash";
+          };
+
+          log-level = lib.mkOption {
+            type = lib.types.nullOr (lib.types.enum [ "trace" "debug" "info" "warn" "error" ]);
+            default = null;
+            description = "Level at which log messages should be emitted.";
+            example = "warn";
+          };
+
+          address = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = null;
+            description = "HTTP or HTTPS address of the Terraform Cloud API.";
+            example = "https://app.terraform.io";
+          };
+
+          accept = lib.mkOption {
+            type = lib.types.commas;
+            default = "plan,apply,policy,assessment";
+            description = "Optional string of comma-separated job types that this agent may run. Acceptable job types are 'plan', 'apply', 'policy', and 'assessment'. Do not put whitespace in between entries.";
+            example = "plan,apply";
+          };
+
+          auto-update = lib.mkOption {
+            type = lib.types.str;
+            readOnly = true;
+            default = "disabled";
+            description = "Controls automatic core updates behavior. Not acceptable in NixOS, so disabled.";
+          };
+        };
+      };
+    };
+  };
+
+  config = {
+    systemd.services.terraform-cloud-agent = lib.mkIf cfg.enable {
+      description = "Agent that executes plans from Terraform Cloud";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      preStart =
+        let
+          linkHook = name: pkg: if (pkg != null) then ''
+            ln -f -s ${lib.getExe pkg} $STATE_DIRECTORY/hooks/terraform-${name}
+          '' else ''
+            rm -f $STATE_DIRECTORY/hooks/terraform-${name}
+          '';
+        in ''
+          mkdir -p $STATE_DIRECTORY/hooks
+
+          ${lib.concatStringsSep "\n" (lib.mapAttrsToList linkHook cfg.hooks)}
+        '';
+
+      script = ''
+        export TFC_AGENT_TOKEN=$(${pkgs.coreutils}/bin/cat ${cfg.tokenPath})
+        export TFC_AGENT_DATA_DIR=$STATE_DIRECTORY
+        export TFC_AGENT_CACHE_DIR=$CACHE_DIRECTORY
+    
+        ${lib.getExe pkgs.terraform-cloud-agent} ${lib.cli.toGNUCommandLineShell { mkOptionName = k: "-${k}"; } cfg.flags}
+      '';
+
+      serviceConfig = {
+        StateDirectory = "terraform-cloud-agent";
+        CacheDirectory = "terraform-cloud-agent";
+
+        ConfigurationDirectory = "terraform-cloud-agent";
+
+        # User and group
+        User = cfg.user;
+        Group = cfg.group;
+
+        # Below shamelessly cribbed from the nginx module: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/default.nix
+
+        # Security
+        NoNewPrivileges = true;
+
+        # Sandboxing (sorted by occurrence in https://www.freedesktop.org/software/systemd/man/systemd.exec.html)
+        ProtectSystem = "strict";
+        ProtectHome = lib.mkDefault true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
+        RestrictNamespaces = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        PrivateMounts = true;
+      };
+    };
+
+    users.users = lib.mkIf (cfg.user == "tfc-agent") {
+      "tfc-agent" = {
+        group = cfg.group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "tfc-agent") {
+      "tfc-agent" = { };
+    };
+  };
+}
diff --git a/pkgs/tools/infrastructure/terraform-cloud-agent/default.nix b/pkgs/tools/infrastructure/terraform-cloud-agent/default.nix
new file mode 100644
index 000000000000..560057aa362b
--- /dev/null
+++ b/pkgs/tools/infrastructure/terraform-cloud-agent/default.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, fetchzip }:
+
+stdenv.mkDerivation rec {
+  pname = "tfc-agent";
+  version = "1.13.0";
+  src = fetchzip {
+    url = "https://releases.hashicorp.com/tfc-agent/${version}/tfc-agent_${version}_linux_amd64.zip";
+    sha256 = "sha256-juhTmxf5+6pGare598HKu8ha5Mxs5RaGWQima/jpf2o=";
+    stripRoot = false;
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install tfc-agent* $out/bin/
+  '';
+
+  meta = {
+    description = "Polling Terraform Cloud Agent";
+    license = lib.licenses.unfree;
+    homepage = "https://developer.hashicorp.com/terraform/cloud-docs/agents";
+    sourceProvenance = [
+      lib.sourceTypes.binaryNativeCode
+    ];
+
+    platforms = [
+      "x86_64-linux"
+    ];
+
+    mainProgram = "tfc-agent";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fca56a4d2353..aacc01edf0b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19132,6 +19132,8 @@ with pkgs;
 
   terraforming = callPackage ../applications/networking/cluster/terraforming { };
 
+  terraform-cloud-agent = callPackage ../tools/infrastructure/terraform-cloud-agent { };
+
   terraform-landscape = callPackage ../applications/networking/cluster/terraform-landscape { };
 
   tftui = callPackage ../applications/networking/cluster/tftui { };
