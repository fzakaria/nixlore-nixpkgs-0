From: "Xela" <git@xela.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/weewx: init module and test
Date: Thu, 29 Oct 2026 15:52:37 +0000
Message-ID: <580566.patch.3b9db5de5ebf@nixpkgs.nixlore.dev>
In-Reply-To: <580566@nixpkgs.nixlore.dev>
References: <580566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580566/commits/3b9db5de5ebf05616d68ed1132d651bb5183fe08
X-GitHub-Login: xela-zone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/home-automation/weewx.nix        | 243 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/weewx.nix                         | 141 ++++++++++
 5 files changed, 388 insertions(+)
 create mode 100644 nixos/modules/services/home-automation/weewx.nix
 create mode 100644 nixos/tests/weewx.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index dae016bf8d0e..0c174268b4c2 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [WeeWX](https://weewx.com/), an open source weather station reader / logger / report generator. Available as [services.weewx](#opt-services.weewx.enable).
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f75edbcbf59b..526d85f570bf 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -784,6 +784,7 @@
   ./services/home-automation/matter-server.nix
   ./services/home-automation/matterjs-server.nix
   ./services/home-automation/openthread-border-router.nix
+  ./services/home-automation/weewx.nix
   ./services/home-automation/wyoming/faster-whisper.nix
   ./services/home-automation/wyoming/openwakeword.nix
   ./services/home-automation/wyoming/piper.nix
diff --git a/nixos/modules/services/home-automation/weewx.nix b/nixos/modules/services/home-automation/weewx.nix
new file mode 100644
index 000000000000..c64b1ca2410d
--- /dev/null
+++ b/nixos/modules/services/home-automation/weewx.nix
@@ -0,0 +1,243 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.weewx;
+
+  # WeeWX package extended with user-requested extra python libraries (e.g. paho-mqtt, psycopg2)
+  weewxPackage =
+    let
+      extraPkgs = cfg.extraPythonPackages pkgs.python3Packages;
+    in
+    if extraPkgs == [ ] then
+      cfg.package
+    else
+      cfg.package.overridePythonAttrs (old: {
+        dependencies = (old.dependencies or [ ]) ++ extraPkgs;
+      });
+
+  # Runtime configuration file (rendered via envsubst if environmentFile is set)
+  activeConfigFile = if cfg.environmentFile != null then "/run/weewx/weewx.conf" else cfg.configFile;
+in
+{
+  meta.maintainers = with lib.maintainers; [ xela-zone ];
+
+  options.services.weewx = {
+    enable = lib.mkEnableOption "WeeWX weather station daemon";
+
+    package = lib.mkPackageOption pkgs "weewx" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "weewx";
+      description = "User account under which WeeWX runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "weewx";
+      description = "Group account under which WeeWX runs.";
+    };
+
+    configFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = lib.literalExpression "./weewx.conf";
+      description = ''
+        Path to the {file}`weewx.conf` configuration file.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = with lib.types; nullOr (either path str);
+      default = null;
+      example = "/run/secrets/weewx.env";
+      description = ''
+        Environment file as defined in {manpage}`systemd.exec(5)`.
+        Variables matching `$VARIABLE` in {option}`services.weewx.configFile` will be substituted at service startup.
+      '';
+    };
+
+    extraPythonPackages = lib.mkOption {
+      type = lib.types.functionTo (lib.types.listOf lib.types.package);
+      default = ps: [ ];
+      defaultText = lib.literalExpression "ps: [ ]";
+      example = lib.literalExpression "ps: [ ps.paho-mqtt ]";
+      description = ''
+        Extra Python packages available to WeeWX at runtime.
+        Useful for third-party extensions such as MQTT or database drivers.
+      '';
+    };
+
+    skins = lib.mkOption {
+      type = lib.types.attrsOf lib.types.path;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          neowx-material = pkgs.fetchzip {
+            url = "https://github.com/neoground/neowx-material/releases/download/v1.11/neowx-material-1.11.zip";
+            hash = "sha256-1111111111111111111111111111111111111111111=";
+            stripRoot = false;
+          };
+        }
+      '';
+      description = ''
+        Additional WeeWX skins to link into {file}`/var/lib/weewx/skins/<name>`.
+        Each attribute value must evaluate to a directory containing a {file}`skin.conf` file.
+      '';
+    };
+
+    userModules = lib.mkOption {
+      type = lib.types.attrsOf lib.types.path;
+      default = { };
+      example = lib.literalExpression ''
+        {
+          "mqtt.py" = ./mqtt.py;
+        }
+      '';
+      description = ''
+        Additional WeeWX user extensions or drivers to link into {file}`/var/lib/weewx/bin/user/<name>`.
+      '';
+    };
+
+    checkConfig = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to validate the configuration file using {command}`weectl` debug
+        before starting the service.
+      '';
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "--exit" ];
+      description = "Extra command-line arguments passed to {command}`weewxd`.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.configFile != null;
+        message = "services.weewx: 'configFile' must be specified.";
+      }
+    ];
+
+    # Expose weewx CLI tools in system environment
+    environment.systemPackages = [ weewxPackage ];
+
+    # Automatically install udev rules for all recognized weather stations
+    services.udev.packages = [ cfg.package ];
+
+    users.users.${cfg.user} = {
+      isSystemUser = true;
+      group = cfg.group;
+      # dialout gives permission to serial/USB weather station devices
+      extraGroups = [ "dialout" ];
+      home = "/var/lib/weewx";
+      description = "WeeWX daemon user";
+    };
+
+    users.groups.${cfg.group} = { };
+
+    systemd.services.weewx = {
+      description = "WeeWX weather software system";
+      documentation = [ "https://weewx.com/docs/" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network-online.target"
+        "time-sync.target"
+      ]
+      ++ lib.optional config.services.mysql.enable "mysql.service";
+      wants = [
+        "network-online.target"
+        "time-sync.target"
+      ];
+
+      preStart = ''
+        mkdir -p /var/lib/weewx/skins
+        ${pkgs.findutils}/bin/find /var/lib/weewx/skins -maxdepth 1 -type l -delete
+        for skin_dir in ${weewxPackage}/lib/python*/site-packages/weewx_data/skins/*; do
+          if [ -d "$skin_dir" ]; then
+            skin_name=$(${pkgs.coreutils}/bin/basename "$skin_dir")
+            ln -sfn -T "$skin_dir" "/var/lib/weewx/skins/$skin_name"
+          fi
+        done
+        ${lib.concatStringsSep "\n" (
+          lib.mapAttrsToList (name: path: ''
+            ln -sfn -T ${lib.escapeShellArg "${path}"} ${lib.escapeShellArg "/var/lib/weewx/skins/${name}"}
+          '') cfg.skins
+        )}
+        mkdir -p /var/lib/weewx/bin/user
+        touch /var/lib/weewx/bin/user/__init__.py
+        ${pkgs.findutils}/bin/find /var/lib/weewx/bin/user -maxdepth 1 -type l -delete
+        ${lib.concatStringsSep "\n" (
+          lib.mapAttrsToList (name: path: ''
+            ln -sfn -T ${lib.escapeShellArg "${path}"} ${lib.escapeShellArg "/var/lib/weewx/bin/user/${name}"}
+          '') cfg.userModules
+        )}
+        ${lib.optionalString (cfg.environmentFile != null) ''
+          ${lib.getExe pkgs.envsubst} -i ${lib.escapeShellArg cfg.configFile} -o /run/weewx/weewx.conf
+          chmod 0600 /run/weewx/weewx.conf
+        ''}
+        ${lib.optionalString cfg.checkConfig ''
+          ${weewxPackage}/bin/weectl debug --config=${activeConfigFile} --output=/dev/null
+        ''}
+      '';
+
+      serviceConfig = {
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        ExecStart = utils.escapeSystemdExecArgs (
+          [
+            "${weewxPackage}/bin/weewxd"
+            activeConfigFile
+          ]
+          ++ cfg.extraArgs
+        );
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "on-failure";
+        RestartSec = "30s";
+        UMask = "0022";
+
+        # Standard directories
+        StateDirectory = "weewx";
+        RuntimeDirectory = "weewx";
+        RuntimeDirectoryMode = "0700";
+
+        # Hardening
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectHostname = true;
+        PrivateTmp = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+          "AF_NETLINK"
+        ];
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        LockPersonality = true;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 07b421b81806..379781d54d05 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2036,6 +2036,7 @@ in
   watt = runTest ./watt.nix;
   webhook = runTest ./webhook.nix;
   weblate = runTest ./web-apps/weblate.nix;
+  weewx = runTest ./weewx.nix;
   whisparr_2 = runTest {
     imports = [ ./whisparr.nix ];
     _module.args.getPackage = pkgs: pkgs.whisparr_2;
diff --git a/nixos/tests/weewx.nix b/nixos/tests/weewx.nix
new file mode 100644
index 000000000000..7ac6e51a7e50
--- /dev/null
+++ b/nixos/tests/weewx.nix
@@ -0,0 +1,141 @@
+{ pkgs, ... }:
+let
+  testConfig = pkgs.writeText "weewx-test.conf" ''
+    # Minimal WeeWX test configuration using Simulator driver
+    WEEWX_ROOT = /var/lib/weewx
+    socket_timeout = 20
+    debug = 1
+
+    [Station]
+        location = "NixOS Test Weather Station"
+        latitude = 61.32
+        longitude = -149.32
+        altitude = 29, meter
+        station_type = Simulator
+        station_url = $STATION_SECRET_URL
+        rain_year_start = 1
+        week_start = 6
+
+    [Simulator]
+        driver = weewx.drivers.simulator
+        mode = simulator
+        start = 2026-10-31T20:00
+        loop_interval = 1
+
+    [StdArchive]
+        archive_interval = 5
+        record_generation = software
+        loop_hilo = True
+        data_binding = wx_binding
+
+    [DataBindings]
+        [[wx_binding]]
+            database = archive_sqlite
+            table_name = archive
+            manager = weewx.manager.DaySummaryManager
+            schema = schemas.wview.schema
+
+    [Databases]
+        [[archive_sqlite]]
+            database_name = weewx.sdb
+            database_type = SQLite
+
+    [DatabaseTypes]
+        [[SQLite]]
+            driver = weedb.sqlite
+            SQLITE_ROOT = %(WEEWX_ROOT)s/archive
+
+    [StdReport]
+        SKIN_ROOT = skins
+        HTML_ROOT = /var/lib/weewx/public_html
+        data_binding = wx_binding
+
+        [[SeasonsReport]]
+            skin = Seasons
+            enable = true
+
+    [Engine]
+        [[Services]]
+            prep_services = weewx.engine.StdTimeSynch
+            data_services = ,
+            process_services = weewx.engine.StdConvert, weewx.engine.StdCalibrate, weewx.engine.StdQC, weewx.wxservices.StdWXCalculate
+            xtype_services = weewx.wxxtypes.StdWXXTypes, weewx.wxxtypes.StdPressureCooker, weewx.wxxtypes.StdRainRater, weewx.wxxtypes.StdDelta
+            archive_services = weewx.engine.StdArchive
+            restful_services = ,
+            report_services = weewx.engine.StdPrint, weewx.engine.StdReport
+  '';
+in
+{
+  name = "weewx";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ xela-zone ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.weewx = {
+        enable = true;
+        configFile = testConfig;
+        extraPythonPackages = ps: [ ps.paho-mqtt ];
+        environmentFile = pkgs.writeText "weewx-secrets.env" ''
+          STATION_SECRET_URL="https://nixos.org"
+        '';
+        skins = {
+          custom-test = pkgs.writeTextDir "skin.conf" ''
+            [CheetahGenerator]
+                encoding = html_entities
+          '';
+        };
+      };
+    };
+
+  testScript = ''
+    machine.start()
+
+    with subtest("Udev rules installed for weather station hardware"):
+        machine.succeed("test -e /etc/udev/rules.d/60-weewx.rules")
+
+    with subtest("WeeWX service starts and enters running state"):
+        machine.wait_for_unit("weewx.service")
+
+    with subtest("Process isolation and secret protection"):
+        # Daemon must run as 'weewx', not root
+        machine.succeed("pgrep -u weewx weewxd")
+
+        # Secret file must be protected in 0700 runtime directory with 0600 file mode
+        machine.succeed("test $(stat -c '%a' /run/weewx) = '700'")
+        machine.succeed("test $(stat -c '%a' /run/weewx/weewx.conf) = '600'")
+        machine.fail("su -s /bin/sh nobody -c 'cat /run/weewx/weewx.conf'")
+
+    with subtest("Extra Python packages available to WeeWX"):
+        # Verify weectl binary is available on PATH and paho-mqtt was injected into runtime wrapper
+        machine.succeed("weectl --help")
+        machine.succeed("grep -q 'paho-mqtt' $(dirname $(realpath $(which weectl)))/.weectl-wrapped")
+
+    with subtest("Secrets substitution via environmentFile"):
+        # Verify secrets were substituted into /run/weewx/weewx.conf
+        machine.succeed("grep 'station_url = https://nixos.org' /run/weewx/weewx.conf")
+
+    with subtest("WeeWX creates archive database and writes records"):
+        # Wait for the sqlite database to be created
+        machine.wait_for_file("/var/lib/weewx/archive/weewx.sdb")
+
+        # Verify database integrity using weectl
+        machine.succeed("weectl database check --config=/run/weewx/weewx.conf")
+
+    with subtest("WeeWX generates HTML report and assets"):
+        # Wait for the Seasons skin report to be rendered
+        machine.wait_for_file("/var/lib/weewx/public_html/index.html")
+        machine.wait_for_file("/var/lib/weewx/public_html/seasons.css")
+        machine.succeed("grep -q 'NixOS Test Weather Station' /var/lib/weewx/public_html/index.html")
+
+    with subtest("Built-in and custom skins symlinked into /var/lib/weewx/skins"):
+        # Built-in Seasons skin
+        machine.succeed("test -L /var/lib/weewx/skins/Seasons")
+        machine.succeed("test -f /var/lib/weewx/skins/Seasons/skin.conf")
+        # Custom configured skin
+        machine.succeed("test -L /var/lib/weewx/skins/custom-test")
+        machine.succeed("test -f /var/lib/weewx/skins/custom-test/skin.conf")
+  '';
+}
