From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncthing-multi: init module
Date: Sun, 02 Nov 2025 16:50:48 +0000
Message-ID: <457849.patch.e00256f711b8@nixpkgs.nixlore.dev>
In-Reply-To: <457849@nixpkgs.nixlore.dev>
References: <457849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457849/commits/e00256f711b851504460c3df8576ad01f032235c
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/syncthing-multi.nix   | 185 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/syncthing-multi.nix               |  29 +++
 .../networking/syncthing/default.nix          |   1 +
 5 files changed, 217 insertions(+)
 create mode 100644 nixos/modules/services/networking/syncthing-multi.nix
 create mode 100644 nixos/tests/syncthing-multi.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b7c5b0d507f9..bf83e6555918 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1373,6 +1373,7 @@
   ./services/networking/supybot.nix
   ./services/networking/suricata/default.nix
   ./services/networking/syncplay.nix
+  ./services/networking/syncthing-multi.nix
   ./services/networking/syncthing-relay.nix
   ./services/networking/syncthing.nix
   ./services/networking/tailscale-auth.nix
diff --git a/nixos/modules/services/networking/syncthing-multi.nix b/nixos/modules/services/networking/syncthing-multi.nix
new file mode 100644
index 000000000000..66b699e22bf5
--- /dev/null
+++ b/nixos/modules/services/networking/syncthing-multi.nix
@@ -0,0 +1,185 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.syncthing-multi;
+  inherit (lib) types;
+in
+{
+  options.services.syncthing-multi = {
+    enable = lib.mkEnableOption "Syncthing";
+
+    package = lib.mkPackageOption pkgs "syncthing" { };
+
+    instances = lib.mkOption {
+      description = ''
+        Syncthing instances to run.
+      '';
+      default = { };
+      type = types.attrsOf (
+        types.submodule (
+          let
+            globalConfig = config;
+          in
+          { name, config, ... }:
+          {
+            options = {
+              settings = lib.mkOption {
+                type =
+                  let
+                    simples = [
+                      types.bool
+                      types.str
+                      types.int
+                      types.float
+                    ];
+                  in
+                  types.attrsOf (
+                    types.oneOf (
+                      simples
+                      ++ [
+                        (types.listOf (types.oneOf simples))
+                      ]
+                    )
+                  );
+                default = { };
+                example = {
+                  gui-address = "localhost:8000";
+                };
+                description = ''
+                  Settings that should be passed to Syncthing via long options.
+                  See {manpage}`syncthing(1)` for available options.
+                '';
+              };
+
+              user = lib.mkOption {
+                type = types.str;
+                default = name;
+                defaultText = "<name>";
+                description = ''
+                  The name of an existing user account under which the Syncthing process should run.
+                  If the name of the user is "syncthing", then an account will be created automatically.
+                '';
+              };
+
+              group = lib.mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                description = ''
+                  The name of an existing user group under which the Syncthing process should run.
+                  If the name of the group is "syncthing", then a group will be created automatically.
+                '';
+              };
+
+              workDir = lib.mkOption {
+                type = types.str;
+                default = globalConfig.users.users.${config.user}.home;
+                defaultText = ''
+                  The user's home directory.
+                '';
+                description = ''
+                  The working directory of the Syncthing process.
+                '';
+              };
+            };
+          }
+        )
+      );
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services = lib.mkMerge (
+      lib.mapAttrsToList (
+        instanceName: instance:
+        let
+          systemdName = "syncthing-${instanceName}";
+        in
+        {
+          ${systemdName} = {
+            description = "Syncthing instance ${instanceName}";
+
+            after = [ "network.target" ];
+            wantedBy = [ "multi-user.target" ];
+
+            environment = {
+              STNORESTART = "yes";
+              STNOUPGRADE = "yes";
+            };
+
+            serviceConfig = {
+              Type = "simple";
+
+              User = instance.user;
+              Group = lib.mkIf (instance.group != null) instance.group;
+
+              WorkingDirectory = instance.workDir;
+
+              ExecStart =
+                let
+                  settingsToCommandLine = lib.cli.toCommandLineGNU {
+                    isLong = _: true;
+                  };
+                in
+                utils.escapeSystemdExecArgs (
+                  [
+                    (lib.getExe cfg.package)
+                    "serve"
+                    "--no-browser"
+                  ]
+                  ++ settingsToCommandLine instance.settings
+                );
+
+              MemoryDenyWriteExecute = true;
+              NoNewPrivileges = true;
+              PrivateDevices = true;
+              PrivateMounts = true;
+              PrivateTmp = true;
+              PrivateUsers = true;
+              ProtectControlGroups = true;
+              ProtectHostname = true;
+              ProtectKernelModules = true;
+              ProtectKernelTunables = true;
+              RestrictNamespaces = true;
+              RestrictRealtime = true;
+              RestrictSUIDSGID = true;
+              CapabilityBoundingSet = [
+                "~CAP_SYS_PTRACE"
+                "~CAP_SYS_ADMIN"
+                "~CAP_SETGID"
+                "~CAP_SETUID"
+                "~CAP_SETPCAP"
+                "~CAP_SYS_TIME"
+                "~CAP_KILL"
+              ];
+            };
+          };
+        }
+      ) cfg.instances
+    );
+
+    users = lib.mkMerge (
+      lib.mapAttrsToList (instanceName: instance: {
+        users = lib.mkIf (instance.user == "syncthing") {
+          syncthing = {
+            group = "syncthing";
+            home = "/var/lib/syncthing";
+            createHome = true;
+            uid = config.ids.uids.syncthing;
+            description = "Syncthing service user";
+          };
+        };
+
+        groups =
+          lib.mkIf (instance.group == "syncthing" || (instance.group == null && instance.user == "syncthing"))
+            {
+              syncthing.gid = config.ids.gids.syncthing;
+            };
+      }) cfg.instances
+    );
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 511e2101fa7b..7434a0967cab 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1436,6 +1436,7 @@ in
   # FIXME: Test has been failing since 2025-07-06:
   # https://github.com/NixOS/nixpkgs/issues/447674
   # syncthing-many-devices = runTest ./syncthing/many-devices.nix;
+  syncthing-multi = runTest ./syncthing-multi.nix;
   syncthing-no-settings = runTest ./syncthing/no-settings.nix;
   syncthing-relay = runTest ./syncthing/relay.nix;
   sysfs = runTest ./sysfs.nix;
diff --git a/nixos/tests/syncthing-multi.nix b/nixos/tests/syncthing-multi.nix
new file mode 100644
index 000000000000..94bd2820e864
--- /dev/null
+++ b/nixos/tests/syncthing-multi.nix
@@ -0,0 +1,29 @@
+{
+  name = "syncthing-multi";
+
+  nodes.machine = {
+    users.users.test.isNormalUser = true;
+
+    services.syncthing-multi = {
+      enable = true;
+      instances = {
+        syncthing.settings.gui-address = "localhost:8000";
+        test.settings.gui-address = "localhost:8010";
+      };
+    };
+  };
+
+  testScript = ''
+    machine.start()
+
+    machine.wait_for_unit("syncthing-syncthing.service")
+    machine.wait_for_open_port(8000)
+    machine.succeed("curl --fail http://localhost:8000/")
+
+    machine.wait_for_unit("syncthing-test.service")
+    machine.wait_for_open_port(8010)
+    machine.succeed("curl --fail http://localhost:8010/")
+
+    machine.shutdown()
+  '';
+}
diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 012a4a8b1661..27ff12caa00b 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -73,6 +73,7 @@ let
             syncthing-init
             syncthing-no-settings
             syncthing-relay
+            syncthing-multi
             ;
         };
         updateScript = nix-update-script { };
