From: "Luca Ruperto" <lukelr2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/chaptarr: init module and test
Date: Thu, 20 Aug 2026 18:22:33 +0000
Message-ID: <554773.patch.1fa666f3666e@nixpkgs.nixlore.dev>
In-Reply-To: <554773@nixpkgs.nixlore.dev>
References: <554773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554773/commits/1fa666f3666e44705d51b0af1b6d576ca61075e7
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   4 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/misc/servarr/chaptarr.nix        | 162 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/chaptarr.nix                      |  64 +++++++
 pkgs/by-name/ch/chaptarr/package.nix          |   8 +-
 6 files changed, 239 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/misc/servarr/chaptarr.nix
 create mode 100644 nixos/tests/chaptarr.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 24921c79fa4c..a1804bd5a242 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -102,12 +102,16 @@
 
 - [Entropy](https://github.com/ergohaven/entropy), a configurator for programmable keyboards and input devices running Vial-QMK/RMK firmware. Available as [programs.entropy](#opt-programs.entropy.enable).
 
+
 - [Kvrocks](https://kvrocks.apache.org/), a distributed key value NoSQL database compatible with the Redis protocol. Available as [services.kvrocks](#opt-services.kvrocks.enable).
 
 - [kvrocks_exporter](https://github.com/RocksLabs/kvrocks_exporter), a Prometheus exporter for Kvrocks metrics. Available as [services.prometheus.exporters.kvrocks](#opt-services.prometheus.exporters.kvrocks.enable).
 
 - [Umbriel](https://docs.noctalia.dev/umbriel/), a Wayland compositor built on wlroots and SceneFX. Available as [programs.umbriel](#opt-programs.umbriel.enable).
 
+- [Chaptarr](https://github.com/Chaptarr/chaptarr), a Readarr fork for managing audiobook and eBook collections. Available as [services.chaptarr](options.html#opt-services.chaptarr.enable).
+
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a7a07eff0c22..9a9b20fe8420 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -988,6 +988,7 @@
   ./services/misc/safeeyes.nix
   ./services/misc/sdrplay.nix
   ./services/misc/seerr.nix
+  ./services/misc/servarr/chaptarr.nix
   ./services/misc/servarr/lidarr.nix
   ./services/misc/servarr/prowlarr.nix
   ./services/misc/servarr/radarr.nix
diff --git a/nixos/modules/services/misc/servarr/chaptarr.nix b/nixos/modules/services/misc/servarr/chaptarr.nix
new file mode 100644
index 000000000000..cbbdddc232a7
--- /dev/null
+++ b/nixos/modules/services/misc/servarr/chaptarr.nix
@@ -0,0 +1,162 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.chaptarr;
+  servarr = import ./settings-options.nix { inherit lib pkgs; };
+in
+{
+  meta.maintainers = [ lib.maintainers.lnk3 ];
+
+  options.services.chaptarr = {
+    enable = lib.mkEnableOption "Chaptarr";
+
+    package = lib.mkPackageOption pkgs "chaptarr" { };
+
+    extraPackages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression "[ pkgs.m4b-tool pkgs.ffmpeg ]";
+      description = "Extra packages available on Chaptarr systemd service's PATH for optional integrations .";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/chaptarr";
+      description = "The directory where Chaptarr stores its data files.";
+    };
+
+    extraReadWritePaths = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      example = lib.literalExpression ''
+        [
+          "/data/audiobooks"
+          "/data/ebooks"
+          "/data/downloads"
+          "''${services.qbittorrent.profileDir}"
+          "''${services.transmission.settings.download-dir}"
+        ]
+      '';
+      description = ''
+        Additional paths Chaptarr is allowed to write to.
+        Add your media library folders.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open the firewall for the Chaptarr web interface.";
+    };
+
+    settings = servarr.mkServarrSettingsOptions "chaptarr" 8789;
+
+    environmentFiles = servarr.mkServarrEnvironmentFiles "chaptarr";
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "chaptarr";
+      description = "User account under which Chaptarr runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "chaptarr";
+      description = "Group under which Chaptarr runs.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.settings."10-chaptarr".${cfg.dataDir}.d = {
+      user = cfg.user;
+      group = cfg.group;
+      mode = "0700";
+    };
+
+    systemd.services.chaptarr = {
+      description = "Chaptarr";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+      ]
+      ++ lib.optional (lib.attrByPath [ "postgres" "host" ] "" cfg.settings != "") "postgresql.service";
+      wants = lib.optional (
+        lib.attrByPath [ "postgres" "host" ] "" cfg.settings != ""
+      ) "postgresql.service";
+      environment = servarr.mkServarrSettingsEnvVars "chaptarr" cfg.settings;
+      path = cfg.extraPackages;
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${lib.getExe cfg.package} -nobrowser -data='${cfg.dataDir}'";
+        EnvironmentFile = cfg.environmentFiles;
+        Restart = "on-failure";
+        SyslogIdentifier = "chaptarr";
+        KillSignal = "SIGINT";
+        SuccessExitStatus = "0 156";
+        WorkingDirectory = cfg.dataDir;
+
+        # Hardening
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        ProtectSystem = "strict";
+        ReadWritePaths = [ cfg.dataDir ] ++ cfg.extraReadWritePaths;
+        ProtectHome = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        UMask = "0022";
+        ProtectHostname = true;
+        ProtectProc = "invisible";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+          "AF_NETLINK" # Required. Gives runtime error when not granted.
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        LockPersonality = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@debug"
+          "~@mount"
+          "@chown"
+        ];
+      };
+
+      unitConfig.RequiresMountsFor = [ cfg.dataDir ];
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.server.port ];
+    };
+
+    users.users = lib.mkIf (cfg.user == "chaptarr") {
+      chaptarr = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.dataDir;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "chaptarr") {
+      chaptarr = { };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d480c9263a77..560a58b6b74f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -364,6 +364,7 @@ in
   certmgr = import ./certmgr.nix { inherit pkgs runTest; };
   cfssl = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./cfssl.nix;
   cgit = runTest ./cgit.nix;
+  chaptarr = runTest ./chaptarr.nix;
   charliecloud = runTest ./charliecloud.nix;
   chhoto-url = runTest ./chhoto-url.nix;
   chromadb = runTest ./chromadb.nix;
diff --git a/nixos/tests/chaptarr.nix b/nixos/tests/chaptarr.nix
new file mode 100644
index 000000000000..48ee907bd233
--- /dev/null
+++ b/nixos/tests/chaptarr.nix
@@ -0,0 +1,64 @@
+{ lib, ... }:
+{
+  name = "chaptarr";
+  meta.maintainers = [ lib.maintainers.lnk3 ];
+
+  nodes.machine = { pkgs, ... }: {
+    services.chaptarr.enable = true;
+    services.chaptarr.openFirewall = true;
+    services.chaptarr.settings.server.port = 9999;
+
+    environment.systemPackages = [ pkgs.nftables ];
+
+    services.chaptarr.settings.postgres.host = "/run/postgresql";
+    services.postgresql.enable = true;
+    services.postgresql.initialScript = pkgs.writeText "chaptarr-init.sql" ''
+      CREATE ROLE chaptarr WITH LOGIN;
+      CREATE DATABASE "chaptarr-main" OWNER chaptarr;
+      CREATE DATABASE "chaptarr-log" OWNER chaptarr;
+      CREATE DATABASE "chaptarr-cache" OWNER chaptarr;
+    '';
+  };
+
+  testScript = ''
+    import re
+
+    machine.wait_for_unit("chaptarr.service")
+    machine.wait_for_open_port(9999, timeout=60)
+    machine.succeed("curl --fail http://localhost:9999/")
+    machine.succeed("nft list ruleset | grep 9999")
+
+    machine.succeed("id chaptarr")
+    machine.succeed("awk -F: '/^chaptarr:/{print $2}' /etc/shadow | grep -q '!'")
+
+    data_dir = "/var/lib/chaptarr"
+    machine.succeed(f"test -d {data_dir}")
+    machine.succeed(f"stat -c '%U %G %a' {data_dir} | grep 'chaptarr chaptarr 700'")
+
+    output = machine.succeed("systemd-analyze security chaptarr.service")
+    match = re.search(r"Overall exposure level.*?(\d+\.?\d*)", output)
+    assert match is not None, "Could not parse exposure level from systemd-analyze output"
+    score = float(match.group(1))
+    assert score <= 3.0, f"Exposure level too high: {score}"
+
+    journal = machine.succeed("journalctl -u chaptarr --no-pager -b")
+    assert "EPIC FAIL" not in journal, "Chaptarr logged a fatal error"
+    assert "Fatal" not in journal, "Chaptarr logged a fatal error"
+
+    after = machine.succeed("systemctl show chaptarr.service --property=After --value")
+    wants = machine.succeed("systemctl show chaptarr.service --property=Wants --value")
+    assert "postgresql.service" in after, "chaptarr.service missing After=postgresql.service"
+    assert "postgresql.service" in wants, "chaptarr.service missing Wants=postgresql.service"
+
+    table_count = machine.succeed(
+        "sudo -u postgres psql -d chaptarr-main -tAc "
+        "\"select count(*) from information_schema.tables where table_schema='public'\""
+        ).strip()
+    assert int(table_count) > 0, "chaptarr created no tables in postgres — likely didn't connect"
+
+    machine.succeed("systemctl restart chaptarr")
+    machine.wait_for_unit("chaptarr.service")
+    machine.wait_for_open_port(9999)
+    machine.succeed("curl --fail http://localhost:9999/")
+  '';
+}
diff --git a/pkgs/by-name/ch/chaptarr/package.nix b/pkgs/by-name/ch/chaptarr/package.nix
index 10fb45dcc011..aacd9ab0fb48 100644
--- a/pkgs/by-name/ch/chaptarr/package.nix
+++ b/pkgs/by-name/ch/chaptarr/package.nix
@@ -12,6 +12,7 @@
   prefetch-yarn-deps,
   writers,
   nix-update-script,
+  nixosTests,
 }:
 buildDotnetModule (finalAttrs: {
   pname = "chaptarr";
@@ -103,7 +104,12 @@ buildDotnetModule (finalAttrs: {
     "--property:Copyright=Copyright © 2026 Chaptarr contributors (GNU General Public v3)"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = {
+      inherit (nixosTests) chaptarr;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "An audiobook and eBook collection manager";
