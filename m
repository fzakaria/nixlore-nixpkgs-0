From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/docker: move autoPrune options and service into a shared file
Date: Wed, 24 Sep 2025 10:18:59 +0000
Message-ID: <445757.patch.e6bfb04c7a90@nixpkgs.nixlore.dev>
In-Reply-To: <445757@nixpkgs.nixlore.dev>
References: <445757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445757/commits/e6bfb04c7a9080cd2f31df6a634fedee52c3974b
X-GitHub-Login: georgkrause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the autoPrune option declarations, the docker-prune service and
timer definitions and the allVolumes assertion into
docker-autoprune-lib.nix, so the docker-rootless module can reuse them
instead of duplicating them. The file is a plain helper imported with
`import`, not a NixOS module.

The generated docker-prune.service and docker-prune.timer units are
identical. The only user-visible difference is the assertion message,
which now names the full option path
(virtualisation.docker.autoPrune.allVolumes.enable) instead of
autoPrune.allVolumes.enable.

Assisted-by: claude-opus-5-5
---
 .../virtualisation/docker-autoprune-lib.nix   | 151 ++++++++++++++++++
 nixos/modules/virtualisation/docker.nix       | 142 +---------------
 2 files changed, 158 insertions(+), 135 deletions(-)
 create mode 100644 nixos/modules/virtualisation/docker-autoprune-lib.nix

diff --git a/nixos/modules/virtualisation/docker-autoprune-lib.nix b/nixos/modules/virtualisation/docker-autoprune-lib.nix
new file mode 100644
index 000000000000..dd9f7e8f3e81
--- /dev/null
+++ b/nixos/modules/virtualisation/docker-autoprune-lib.nix
@@ -0,0 +1,151 @@
+# Shared `autoPrune` options and service for the docker and docker-rootless modules.
+{ lib, utils }:
+
+{
+  # `optionPath` is the path of the parent option set, e.g. "virtualisation.docker",
+  # used to build links between the generated options in the manual.
+  mkOptions = optionPath: {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to periodically prune Docker resources. If enabled, a
+        systemd timer will run `docker system prune -f`
+        as specified by the `dates` option.
+
+        NOTE: by default this does not prune volumes. Anonymous volumes
+        can be pruned by passing "--volumes" to [autoPrune.flags](#opt-${optionPath}.autoPrune.flags).
+
+        To prune all volumes (not just anonymous ones) [`autoPrune.allVolumes.enable`](#opt-${optionPath}.autoPrune.allVolumes.enable)
+        must be used.
+
+        See [upstream documentation](https://docs.docker.com/reference/cli/docker/system/prune/#description) for further information.
+      '';
+    };
+
+    flags = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "--all" ];
+      description = ''
+        Any additional flags passed to {command}`docker system prune`.
+      '';
+    };
+
+    dates = lib.mkOption {
+      default = "weekly";
+      type = lib.types.str;
+      description = ''
+        Specification (in the format described by
+        {manpage}`systemd.time(7)`) of the time at
+        which the prune will occur.
+      '';
+    };
+
+    randomizedDelaySec = lib.mkOption {
+      default = "0";
+      type = lib.types.singleLineStr;
+      example = "45min";
+      description = ''
+        Add a randomized delay before each auto prune.
+        The delay will be chosen between zero and this value.
+        This value must be a time span in the format specified by
+        {manpage}`systemd.time(7)`
+      '';
+    };
+
+    persistent = lib.mkOption {
+      default = true;
+      type = lib.types.bool;
+      example = false;
+      description = ''
+        Takes a boolean argument. If true, the time when the service
+        unit was last triggered is stored on disk. When the timer is
+        activated, the service unit is triggered immediately if it
+        would have been triggered at least once during the time when
+        the timer was inactive. Such triggering is nonetheless
+        subject to the delay imposed by RandomizedDelaySec=. This is
+        useful to catch up on missed runs of the service when the
+        system was powered down.
+      '';
+    };
+
+    allVolumes = {
+      enable = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to periodically prune all Docker volumes when auto pruning other docker resources
+          by running {command}`docker volume prune --force --all`
+
+          To prune only anonymous volumes, instead pass `--volumes` to `autoPrune.flags`
+        '';
+      };
+
+      flags = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = [ "--filter=label=<label>" ];
+        description = ''
+          Any additional flags passed to {command}`docker volume prune --force --all`.
+        '';
+      };
+    };
+  };
+
+  # Arguments for `systemd.services.docker-prune` or `systemd.user.services.docker-prune`.
+  mkService =
+    { package, autoPrune }:
+    {
+      description = "Prune docker resources";
+
+      restartIfChanged = false;
+      unitConfig.X-StopOnRemoval = false;
+
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = [
+          (utils.escapeSystemdExecArgs (
+            [
+              (lib.getExe package)
+              "system"
+              "prune"
+              "-f"
+            ]
+            ++ autoPrune.flags
+          ))
+        ]
+        ++ lib.optionals autoPrune.allVolumes.enable [
+          (utils.escapeSystemdExecArgs (
+            [
+              (lib.getExe package)
+              "volume"
+              "prune"
+              "--force"
+              "--all"
+            ]
+            ++ autoPrune.allVolumes.flags
+          ))
+        ];
+      };
+
+      startAt = lib.optional autoPrune.enable autoPrune.dates;
+      after = [ "docker.service" ];
+      requires = [ "docker.service" ];
+    };
+
+  # Arguments for `systemd.timers.docker-prune` or `systemd.user.timers.docker-prune`.
+  mkTimer = autoPrune: {
+    timerConfig = {
+      RandomizedDelaySec = autoPrune.randomizedDelaySec;
+      Persistent = autoPrune.persistent;
+    };
+  };
+
+  mkAssertions = optionPath: autoPrune: [
+    {
+      assertion = autoPrune.allVolumes.enable -> autoPrune.enable;
+      message = "Option ${optionPath}.autoPrune.allVolumes.enable requires ${optionPath}.autoPrune.enable";
+    }
+  ];
+}
diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 26b9e9cbaf73..40e40248a318 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -16,6 +16,7 @@ let
   proxy_env = config.networking.proxy.envVars;
   settingsFormat = pkgs.formats.json { };
   daemonSettingsFile = settingsFormat.generate "daemon.json" cfg.daemon.settings;
+  autoPrune = import ./docker-autoprune-lib.nix { inherit lib utils; };
 in
 
 {
@@ -149,94 +150,7 @@ in
       '';
     };
 
-    autoPrune = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to periodically prune Docker resources. If enabled, a
-          systemd timer will run `docker system prune -f`
-          as specified by the `dates` option.
-
-          NOTE: by default this does not prune volumes. Anonymous volumes
-          can be pruned by passing "--volumes" to [autoPrune.flags](#opt-virtualisation.docker.autoPrune.flags).
-
-          To prune all volumes (not just anonymous ones) [`autoPrune.allVolumes.enable`](#opt-virtualisation.docker.autoPrune.allVolumes.enable)
-          must be used.
-
-          See [upstream documentation](https://docs.docker.com/reference/cli/docker/system/prune/#description) for further information.
-        '';
-      };
-
-      flags = mkOption {
-        type = types.listOf types.str;
-        default = [ ];
-        example = [ "--all" ];
-        description = ''
-          Any additional flags passed to {command}`docker system prune`.
-        '';
-      };
-
-      dates = mkOption {
-        default = "weekly";
-        type = types.str;
-        description = ''
-          Specification (in the format described by
-          {manpage}`systemd.time(7)`) of the time at
-          which the prune will occur.
-        '';
-      };
-
-      randomizedDelaySec = mkOption {
-        default = "0";
-        type = types.singleLineStr;
-        example = "45min";
-        description = ''
-          Add a randomized delay before each auto prune.
-          The delay will be chosen between zero and this value.
-          This value must be a time span in the format specified by
-          {manpage}`systemd.time(7)`
-        '';
-      };
-
-      persistent = mkOption {
-        default = true;
-        type = types.bool;
-        example = false;
-        description = ''
-          Takes a boolean argument. If true, the time when the service
-          unit was last triggered is stored on disk. When the timer is
-          activated, the service unit is triggered immediately if it
-          would have been triggered at least once during the time when
-          the timer was inactive. Such triggering is nonetheless
-          subject to the delay imposed by RandomizedDelaySec=. This is
-          useful to catch up on missed runs of the service when the
-          system was powered down.
-        '';
-      };
-
-      allVolumes = {
-        enable = mkOption {
-          type = types.bool;
-          default = false;
-          description = ''
-            Whether to periodically prune all Docker volumes when auto pruning other docker resources
-            by running {command}`docker volume prune --force --all`
-
-            To prune only anonymous volumes, instead pass `--volumes` to `autoPrune.flags`
-          '';
-        };
-
-        flags = mkOption {
-          type = types.listOf types.str;
-          default = [ ];
-          example = [ "--filter=label=<label>" ];
-          description = ''
-            Any additional flags passed to {command}`docker volume prune --force --all`.
-          '';
-        };
-      };
-    };
+    autoPrune = autoPrune.mkOptions "virtualisation.docker";
 
     package = mkPackageOption pkgs "docker" { };
 
@@ -334,50 +248,11 @@ in
         };
       };
 
-      systemd.services.docker-prune = {
-        description = "Prune docker resources";
-
-        restartIfChanged = false;
-        unitConfig.X-StopOnRemoval = false;
-
-        serviceConfig = {
-          Type = "oneshot";
-          ExecStart = [
-            (utils.escapeSystemdExecArgs (
-              [
-                (lib.getExe cfg.package)
-                "system"
-                "prune"
-                "-f"
-              ]
-              ++ cfg.autoPrune.flags
-            ))
-          ]
-          ++ (optionals cfg.autoPrune.allVolumes.enable [
-            (utils.escapeSystemdExecArgs (
-              [
-                (lib.getExe cfg.package)
-                "volume"
-                "prune"
-                "--force"
-                "--all"
-              ]
-              ++ cfg.autoPrune.allVolumes.flags
-            ))
-          ]);
-        };
-
-        startAt = optional cfg.autoPrune.enable cfg.autoPrune.dates;
-        after = [ "docker.service" ];
-        requires = [ "docker.service" ];
+      systemd.services.docker-prune = autoPrune.mkService {
+        inherit (cfg) package autoPrune;
       };
 
-      systemd.timers.docker-prune = mkIf cfg.autoPrune.enable {
-        timerConfig = {
-          RandomizedDelaySec = cfg.autoPrune.randomizedDelaySec;
-          Persistent = cfg.autoPrune.persistent;
-        };
-      };
+      systemd.timers.docker-prune = mkIf cfg.autoPrune.enable (autoPrune.mkTimer cfg.autoPrune);
 
       assertions = [
         {
@@ -386,11 +261,8 @@ in
             -> config.hardware.graphics.enable32Bit or false;
           message = "Option enableNvidia on x86_64 requires 32-bit support libraries";
         }
-        {
-          assertion = cfg.autoPrune.allVolumes.enable -> cfg.autoPrune.enable;
-          message = "Option autoPrune.allVolumes.enable requires autoPrune.enable";
-        }
-      ];
+      ]
+      ++ autoPrune.mkAssertions "virtualisation.docker" cfg.autoPrune;
 
       virtualisation.docker.daemon.settings = {
         group = "docker";
