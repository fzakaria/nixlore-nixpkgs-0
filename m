From: "Marton Boros" <martonboros@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/camilladsp: init module
Date: Thu, 03 Dec 2026 10:37:34 +0000
Message-ID: <597019.patch.9a49bc975d1c@nixpkgs.nixlore.dev>
In-Reply-To: <597019@nixpkgs.nixlore.dev>
References: <597019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597019/commits/9a49bc975d1c9d7fca5608648a3239c639cc4767
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (openrouter/deepseek/deepseek-v4.1-flash-1017)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/audio/camilladsp.nix   | 282 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/camilladsp.nix                    | 118 ++++++++
 5 files changed, 404 insertions(+)
 create mode 100644 nixos/modules/services/audio/camilladsp.nix
 create mode 100644 nixos/tests/camilladsp.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 1deed92ace20..03eab521b69a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -257,6 +257,8 @@
 
 - [Memgraph](https://memgraph.com/), a high performance, in-memory, transactional graph database. Available as [services.memgraph](#opt-services.memgraph.enable).
 
+- [CamillaDSP](https://github.com/HEnquist/camilladsp), a flexible audio processing engine for crossovers, room correction and similar DSP tasks. Supports immutable configs rendered from Nix and runtime-managed configs for tools such as CamillaGUI. Available as [services.camilladsp](#opt-services.camilladsp.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 60de0e6262b4..1a4d4c94ec5f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -458,6 +458,7 @@
   ./services/amqp/activemq/default.nix
   ./services/amqp/rabbitmq.nix
   ./services/audio/alsa.nix
+  ./services/audio/camilladsp.nix
   ./services/audio/gmediarender.nix
   ./services/audio/gonic.nix
   ./services/audio/goxlr-utility.nix
diff --git a/nixos/modules/services/audio/camilladsp.nix b/nixos/modules/services/audio/camilladsp.nix
new file mode 100644
index 000000000000..f2e8aa425fd7
--- /dev/null
+++ b/nixos/modules/services/audio/camilladsp.nix
@@ -0,0 +1,282 @@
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
+    escapeShellArg
+    getExe
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    optionalAttrs
+    optionalString
+    optionals
+    types
+    ;
+
+  cfg = config.services.camilladsp;
+
+  settingsFormat = pkgs.formats.yaml { };
+
+  configPath =
+    if cfg.mutableConfig != null then
+      cfg.mutableConfig.path
+    else if cfg.configFile != null then
+      cfg.configFile
+    else if cfg.settings != { } then
+      settingsFormat.generate "camilladsp.yml" cfg.settings
+    else
+      null;
+
+  waitForSystemdDeviceUnits = map (
+    path: "${utils.escapeSystemdPath path}.device"
+  ) cfg.waitForSystemdPaths;
+in
+{
+  options.services.camilladsp = {
+    enable = mkEnableOption "CamillaDSP audio processing daemon";
+
+    package = mkPackageOption pkgs "camilladsp" { };
+
+    settings = mkOption {
+      type = settingsFormat.type;
+      default = { };
+      description = ''
+        Immutable configuration rendered into the Nix store. Mutually
+        exclusive with {option}`configFile` and {option}`mutableConfig`.
+      '';
+    };
+
+    configFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Immutable configuration file, read as-is. Mutually exclusive with
+        {option}`settings` and {option}`mutableConfig`.
+
+        Use {option}`mutableConfig` instead when a tool updates the file at
+        runtime.
+      '';
+    };
+
+    mutableConfig = mkOption {
+      type = types.nullOr (
+        types.submodule {
+          options = {
+            path = mkOption {
+              type = types.path;
+              default = "/var/lib/camilladsp/config.yml";
+              description = ''
+                Writable configuration path. CamillaGUI and similar tools
+                rewrite this file.
+              '';
+            };
+
+            initial = mkOption {
+              type = types.nullOr settingsFormat.type;
+              default = null;
+              description = "Configuration copied to `path` on first start when the file is missing.";
+            };
+          };
+        }
+      );
+      default = null;
+      description = ''
+        Runtime-managed configuration at a writable path. `initial` seeds the
+        file once; tools such as CamillaGUI can save changes afterwards.
+
+        Mutually exclusive with {option}`settings` and {option}`configFile`.
+      '';
+    };
+
+    statePath = mkOption {
+      type = types.nullOr types.path;
+      default = "/var/lib/camilladsp/state.yml";
+      description = "Path to CamillaDSP's state file. Set to `null` to disable it.";
+    };
+
+    address = mkOption {
+      type = types.nullOr types.str;
+      default = "127.0.0.1";
+      example = "0.0.0.0";
+      description = "Address on which the CamillaDSP websocket server listens. Set to `null` to disable it.";
+    };
+
+    port = mkOption {
+      type = types.nullOr types.port;
+      default = 5005;
+      description = "Port on which the CamillaDSP websocket server listens. Set to `null` to disable it.";
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Open {option}`port` in the firewall. Only relevant when
+        {option}`address` is not `127.0.0.1` or `::1`.
+      '';
+    };
+
+    wait = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Start CamillaDSP with `--wait` to upload a configuration over the
+        websocket interface instead of loading a file.
+      '';
+    };
+
+    waitForSystemdPaths = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [
+        "/dev/snd/by-id/usb-Generic_USB_Audio_Device_000000000000-00"
+        "/sys/bus/pci/devices/0000:00:1f.3"
+      ];
+      description = ''
+        Device or sysfs paths converted to systemd `.device` units. The
+        CamillaDSP service waits for these units before starting, so a device
+        that is not ready yet delays startup instead of making CamillaDSP exit
+        with an error.
+      '';
+    };
+
+    logLevel = mkOption {
+      type = types.enum [
+        "trace"
+        "debug"
+        "info"
+        "warn"
+        "error"
+        "off"
+      ];
+      default = "info";
+      description = "CamillaDSP log level.";
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "camilladsp";
+      description = "User account under which CamillaDSP runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "camilladsp";
+      description = "Group under which CamillaDSP runs.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !(cfg.configFile != null && cfg.settings != { });
+        message = ''
+          services.camilladsp.configFile and services.camilladsp.settings are
+          mutually exclusive. Use one immutable configuration source.
+        '';
+      }
+      {
+        assertion = cfg.mutableConfig == null || (cfg.configFile == null && cfg.settings == { });
+        message = ''
+          services.camilladsp.mutableConfig is mutually exclusive with
+          services.camilladsp.settings and services.camilladsp.configFile.
+        '';
+      }
+      {
+        assertion = configPath != null || (cfg.wait && cfg.port != null);
+        message = ''
+          services.camilladsp requires settings, configFile, or mutableConfig,
+          or wait enabled together with port.
+        '';
+      }
+      {
+        assertion = !(cfg.wait && configPath != null);
+        message = ''
+          services.camilladsp.wait requires services.camilladsp.settings to be
+          empty, services.camilladsp.configFile to be `null`, and
+          services.camilladsp.mutableConfig to be `null`, because CamillaDSP
+          does not accept a config file when waiting for one over the
+          websocket.
+        '';
+      }
+    ];
+
+    users.groups = optionalAttrs (cfg.group == "camilladsp") {
+      camilladsp = { };
+    };
+    users.users = optionalAttrs (cfg.user == "camilladsp") {
+      camilladsp = {
+        isSystemUser = true;
+        group = cfg.group;
+        extraGroups = [ "audio" ];
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = optionals (cfg.openFirewall && cfg.port != null) [
+      cfg.port
+    ];
+
+    systemd.services.camilladsp = {
+      description = "CamillaDSP audio processing daemon";
+      documentation = [
+        "https://github.com/HEnquist/camilladsp"
+        "https://github.com/HEnquist/camilladsp/blob/master/README.md#how-to-run"
+      ];
+      wantedBy = [ "multi-user.target" ];
+      wants = waitForSystemdDeviceUnits;
+      after = [ "sound.target" ] ++ waitForSystemdDeviceUnits;
+
+      preStart = optionalString (cfg.mutableConfig != null && cfg.mutableConfig.initial != null) ''
+        if [[ ! -e ${escapeShellArg (toString cfg.mutableConfig.path)} ]]; then
+          ${pkgs.coreutils}/bin/install -Dm644 ${settingsFormat.generate "camilladsp-initial.yml" cfg.mutableConfig.initial} ${escapeShellArg (toString cfg.mutableConfig.path)}
+        fi
+      '';
+
+      serviceConfig = {
+        ExecStart = utils.escapeSystemdExecArgs (
+          [
+            (getExe cfg.package)
+            "--loglevel"
+            cfg.logLevel
+          ]
+          ++ optionals (cfg.statePath != null) [
+            "--statefile"
+            (toString cfg.statePath)
+          ]
+          ++ optionals (cfg.address != null) [
+            "--address"
+            cfg.address
+          ]
+          ++ optionals (cfg.port != null) [
+            "--port"
+            (toString cfg.port)
+          ]
+          ++ optionals cfg.wait [ "--wait" ]
+          ++ optionals (configPath != null) [ (toString configPath) ]
+        );
+        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+
+        Restart = "on-failure";
+        RestartSec = 3;
+
+        StateDirectory = "camilladsp";
+        User = cfg.user;
+        Group = cfg.group;
+        SupplementaryGroups = [ "audio" ];
+
+        PrivateTmp = true;
+      };
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ brainrape ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 07b421b81806..74effbcde6c2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -397,6 +397,7 @@ in
   cagebreak = runTest ./cagebreak.nix;
   calibre-server = import ./calibre-server.nix { inherit pkgs runTest; };
   calibre-web = runTest ./calibre-web.nix;
+  camilladsp = runTest ./camilladsp.nix;
   canaille = runTest ./canaille.nix;
   cardwire = runTest ./cardwire.nix;
   cassandra = runTest {
diff --git a/nixos/tests/camilladsp.nix b/nixos/tests/camilladsp.nix
new file mode 100644
index 000000000000..f1baf61f8eb7
--- /dev/null
+++ b/nixos/tests/camilladsp.nix
@@ -0,0 +1,118 @@
+{ lib, pkgs, ... }:
+let
+  settings = {
+    devices = {
+      samplerate = 48000;
+      chunksize = 1024;
+      capture = {
+        type = "Alsa";
+        device = "null";
+        channels = 2;
+        format = "S16_LE";
+      };
+      playback = {
+        type = "Alsa";
+        device = "null";
+        channels = 2;
+        format = "S16_LE";
+      };
+    };
+    filters = { };
+    mixers = { };
+    pipeline = [ ];
+  };
+
+  immutableConfig = (pkgs.formats.yaml { }).generate "camilladsp.yml" settings;
+  configFileConfig = (pkgs.formats.yaml { }).generate "camilladsp-extra.yml" settings;
+in
+{
+  name = "camilladsp";
+
+  meta.maintainers = with lib.maintainers; [ brainrape ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.camilladsp = {
+        enable = true;
+        inherit settings;
+      };
+
+      specialisation.mutable.configuration = {
+        services.camilladsp.settings = lib.mkForce { };
+        services.camilladsp.mutableConfig = {
+          path = "/var/lib/camilladsp/config.yml";
+          initial = settings;
+        };
+      };
+
+      specialisation.wait.configuration = {
+        services.camilladsp.settings = lib.mkForce { };
+        services.camilladsp.wait = true;
+        services.camilladsp.port = 5005;
+      };
+
+      specialisation.configFile.configuration = {
+        services.camilladsp.settings = lib.mkForce { };
+        services.camilladsp.configFile = configFileConfig;
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      specialisations = "${nodes.machine.system.build.toplevel}/specialisation";
+      switchTo = name: "${specialisations}/${name}/bin/switch-to-configuration test";
+    in
+    ''
+      start_all()
+      machine.wait_for_unit("camilladsp.service")
+
+      def cmdline():
+          pid = machine.succeed(
+              "systemctl show -p MainPID --value camilladsp.service"
+          ).strip()
+          return machine.succeed(f"tr '\\0' '\\n' < /proc/{pid}/cmdline").splitlines()
+
+      with subtest("immutable settings mode"):
+          assert "${immutableConfig}" in cmdline()
+          assert machine.succeed("getent passwd camilladsp")
+          assert machine.succeed("getent group camilladsp")
+          machine.succeed("id camilladsp | grep -qw audio")
+
+      with subtest("switching to mutable mode seeds a writable file"):
+          machine.succeed("${switchTo "mutable"}")
+          machine.wait_for_unit("camilladsp.service")
+          assert "/var/lib/camilladsp/config.yml" in cmdline()
+          assert "${immutableConfig}" not in cmdline()
+          machine.succeed("grep -q samplerate /var/lib/camilladsp/config.yml")
+          machine.succeed("grep -q 48000 /var/lib/camilladsp/config.yml")
+          machine.succeed("stat -c %U /var/lib/camilladsp/config.yml | grep -qx camilladsp")
+          machine.succeed('printf "\\n# modified\\n" >> /var/lib/camilladsp/config.yml')
+
+      with subtest("switching to wait mode drops the config file"):
+          machine.succeed("${switchTo "wait"}")
+          machine.wait_for_unit("camilladsp.service")
+          machine.wait_for_open_port(5005)
+          assert "--wait" in cmdline()
+          assert "/var/lib/camilladsp/config.yml" not in cmdline()
+
+      with subtest("switching back to mutable keeps runtime edits"):
+          machine.succeed("${switchTo "mutable"}")
+          machine.wait_for_unit("camilladsp.service")
+          assert "/var/lib/camilladsp/config.yml" in cmdline()
+          machine.succeed("grep -q '# modified' /var/lib/camilladsp/config.yml")
+
+      with subtest("switching to an immutable config file"):
+          machine.succeed("${switchTo "configFile"}")
+          machine.wait_for_unit("camilladsp.service")
+          assert "${configFileConfig}" in cmdline()
+          assert "/var/lib/camilladsp/config.yml" not in cmdline()
+          machine.succeed("grep -q '# modified' /var/lib/camilladsp/config.yml")
+
+      with subtest("switching back to generated settings"):
+          machine.succeed("${nodes.machine.system.build.toplevel}/bin/switch-to-configuration test")
+          machine.wait_for_unit("camilladsp.service")
+          assert "${immutableConfig}" in cmdline()
+    '';
+}
