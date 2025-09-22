From: "chun" <lamchunyu00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/scx-loader: init scx-loader at 1.0.16
Date: Mon, 22 Sep 2025 13:46:41 +0000
Message-ID: <445224.patch.3f36cf202abd@nixpkgs.nixlore.dev>
In-Reply-To: <445224@nixpkgs.nixlore.dev>
References: <445224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445224/commits/3f36cf202abdc822dda36548f3d7059c4ca579c4
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scx_loader is a service to dynamically configure and load scx
schedulers, and is meant to replace the original scx systemd service for
loading these scx schedulers on startup.

nixos/scx-loader: add assertion to prevent services.scx to be enabled simultaneously

nixos/scx: add assertion to prevent services.scx_loader to be ran simultaneously
---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/scheduling/scx-loader.nix        | 180 ++++++++++++++++++
 nixos/modules/services/scheduling/scx.nix     |   4 +
 4 files changed, 187 insertions(+)
 create mode 100644 nixos/modules/services/scheduling/scx-loader.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index adc084518d04..9c5b56bb0374 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -130,6 +130,8 @@
 
 - [Sshwifty](https://github.com/nirui/sshwifty), a Telnet and SSH client for your browser. Available as [services.sshwifty](#opt-services.sshwifty.enable).
 
+- [services.scx_loader](https://github.com/sched-ext/scx/tree/main/tools/scx_loader), an alternative service for loading and configuring scx schedulers on boot.
+
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7f1eb380cd40..6505a1849863 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1428,6 +1428,7 @@
   ./services/scheduling/cron.nix
   ./services/scheduling/fcron.nix
   ./services/scheduling/prefect.nix
+  ./services/scheduling/scx-loader.nix
   ./services/scheduling/scx.nix
   ./services/search/elasticsearch-curator.nix
   ./services/search/elasticsearch.nix
diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
new file mode 100644
index 000000000000..bf7179421712
--- /dev/null
+++ b/nixos/modules/services/scheduling/scx-loader.nix
@@ -0,0 +1,180 @@
+{
+  lib,
+  pkgs,
+  config,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.scx_loader;
+in
+{
+  options.services.scx_loader = {
+    enable = lib.mkEnableOption "Enable scx_loader";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.scx.full;
+      defaultText = lib.literalExpression "pkgs.scx.full";
+      example = lib.literalExpression "pkgs.scx.rustscheds";
+      description = ''
+        `scx` package to use. `scx.full`, which includes all schedulers, is the default.
+        You may choose a minimal package, such as `pkgs.scx.rustscheds`.
+
+        ::: {.note}
+        Overriding this does not change the default scheduler; you should set `services.scx_loader.default_sched` for it.
+        :::
+      '';
+    };
+
+    default_sched = lib.mkOption {
+      type = lib.types.enum [
+        "scx_bpfland"
+        "scx_cosmos"
+        "scx_flash"
+        "scx_lavd"
+        "scx_p2dq"
+        "scx_tickless"
+        "scx_rustland"
+        "scx_rusty"
+      ];
+      default = "scx_flash";
+      example = "scx_lavd";
+      description = ''
+        Which scheduler to use. See [SCX documentation](https://github.com/sched-ext/scx/tree/main/scheds)
+        for details on each scheduler and guidance on selecting the most suitable one.
+      '';
+    };
+
+    default_mode = lib.mkOption {
+      type = lib.types.enum [
+        "Auto"
+        "Gaming"
+        "LowLatency"
+        "PowerSave"
+        "Server"
+      ];
+      default = "Auto";
+      example = "Gaming";
+      description = ''
+        Which mode to use. See [scx_loader documentation](https://github.com/sched-ext/scx/blob/main/tools/scx_loader/configuration.md)
+        for details on how to the different modes.
+      '';
+    };
+
+    scheduler_config = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      example = ''
+        [scheds.scx_rustland]
+        auto_mode = []
+        gaming_mode = []
+        lowlatency_mode = []
+        powersave_mode = []
+        server_mode = []
+
+        [scheds.scx_lavd]
+        auto_mode = []
+        gaming_mode = ["--performance"]
+        lowlatency_mode = ["--performance"]
+        powersave_mode = ["--powersave"]
+        server_mode = []
+
+        [scheds.scx_flash]
+        auto_mode = []
+        gaming_mode = ["-m", "all"]
+        lowlatency_mode = ["-m", "performance", "-w", "-C", "0"]
+        powersave_mode = ["-m", "powersave", "-I", "10000", "-t", "10000", "-s", "10000", "-S", "1000"]
+        server_mode = ["-m", "all", "-s", "20000", "-S", "1000", "-I", "-1", "-D", "-L"]
+      '';
+      description = ''
+        Scheduler configuration in TOML format. This will be added to the generated config file
+        after the default_sched and default_mode settings.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.etc."scx_loader/config.toml".text = ''
+      default_sched = "${cfg.default_sched}"
+      default_mode = "${cfg.default_mode}"
+
+      ${cfg.scheduler_config}
+    '';
+
+    systemd.services.scx_loader = {
+      description = "DBUS on-demand loader of sched_ext schedulers";
+
+      # SCX service should be started only if the kernel supports sched-ext
+      unitConfig.ConditionPathIsDirectory = "/sys/kernel/sched_ext";
+
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "org.scx.Loader";
+        Environment = "RUST_LOG=trace";
+        ExecStart = utils.escapeSystemdExecArgs [
+          (lib.getExe' cfg.package "scx_loader")
+        ];
+        KillSignal = "SIGINT";
+      };
+
+      wantedBy = [ "graphical.target" ];
+    };
+
+    # D-Bus service configuration
+    services.dbus = {
+      enable = true;
+      packages = [
+        (pkgs.writeTextFile {
+          name = "scx-loader-dbus-service";
+          destination = "/share/dbus-1/system-services/org.scx.Loader.service";
+          text = ''
+            [D-BUS Service]
+            Name=org.scx.Loader
+            Exec=${
+              utils.escapeSystemdExecArgs [
+                (lib.getExe' cfg.package "scx_loader")
+              ]
+            }
+            User=root
+            SystemdService=scx_loader.service
+          '';
+        })
+        (pkgs.writeTextFile {
+          name = "scx-loader-dbus-conf";
+          destination = "/share/dbus-1/system.d/org.scx.Loader.conf";
+          text = ''
+            <!DOCTYPE busconfig PUBLIC
+             "-//freedesktop//DTD D-BUS Bus Configuration 1.0//EN"
+             "http://www.freedesktop.org/standards/dbus/1.0/busconfig.dtd">
+            <busconfig>
+                <policy user="root">
+                    <allow own="org.scx.Loader"/>
+                    <allow send_destination="org.scx.Loader"/>
+                    <allow receive_sender="org.scx.Loader"/>
+                </policy>
+                <policy context="default">
+                    <allow send_destination="org.scx.Loader"/>
+                    <allow receive_sender="org.scx.Loader"/>
+                </policy>
+            </busconfig>
+          '';
+        })
+      ];
+    };
+    assertions = [
+      {
+        assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.12";
+        message = "SCX is only supported on kernel version >= 6.12.";
+      }
+      {
+        assertion = !(cfg.enable && config.services.scx.enable);
+        message = "services.scx_loader and services.scx cannot be enabled simultaneously. Please enable only one.";
+      }
+    ];
+  };
+
+  meta = {
+    inherit (pkgs.scx.full.meta) maintainers;
+  };
+}
diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
index 2a83788adfd8..69bc8b5a58f9 100644
--- a/nixos/modules/services/scheduling/scx.nix
+++ b/nixos/modules/services/scheduling/scx.nix
@@ -118,6 +118,10 @@ in
         assertion = lib.versionAtLeast config.boot.kernelPackages.kernel.version "6.12";
         message = "SCX is only supported on kernel version >= 6.12.";
       }
+      {
+        assertion = !(cfg.enable && config.services.scx_loader.enable);
+        message = "services.scx and services.scx_loader cannot be enabled simultaneously. Please enable only one.";
+      }
     ];
   };
 
