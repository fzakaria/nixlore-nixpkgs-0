From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/pyload: remove
Date: Sat, 21 Mar 2026 21:10:40 +0000
Message-ID: <502033.patch.98fd970562ec@nixpkgs.nixlore.dev>
In-Reply-To: <502033@nixpkgs.nixlore.dev>
References: <502033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502033/commits/98fd970562ec811c40699a2689497b99de23daff
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the pyload-ng package had vulnerabilities and was unmaintained in nixpkgs
---
 .../manual/release-notes/rl-2405.section.md   |   2 +-
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   3 +
 nixos/modules/services/networking/pyload.nix  | 176 ------------------
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/pyload.nix                        |  36 ----
 7 files changed, 6 insertions(+), 215 deletions(-)
 delete mode 100644 nixos/modules/services/networking/pyload.nix
 delete mode 100644 nixos/tests/pyload.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 4a6081ea0561..bbbe172038d5 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -164,7 +164,7 @@ The pre-existing `services.ankisyncd` has been marked deprecated and will be dro
 
 - [prometheus-nats-exporter](https://github.com/nats-io/prometheus-nats-exporter), a Prometheus exporter for NATS. Available as [services.prometheus.exporters.nats](#opt-services.prometheus.exporters.nats.enable).
 
-- [pyLoad](https://pyload.net/), a FOSS download manager written in Python. Available as [services.pyload](#opt-services.pyload.enable).
+- [pyLoad](https://pyload.net/), a FOSS download manager written in Python. Available as `services.pyload`.
 
 - [Python Matter Server](https://github.com/home-assistant-libs/python-matter-server), a
   Matter Controller Server exposing websocket connections for use with other services, notably Home Assistant.
diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index cd59164990eb..f6297f834bd2 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -94,6 +94,8 @@
 
 - `services.statsd` has been removed because the packages it relies on do not exist anymore in nixpkgs.
 
+- `services.pyload` has been removed because the package it relies on does not exist anymore in nixpkgs due to vulnerabilities and being unmaintained.
+
 - `services.tandoor-recipes` now uses a sub-directory for media files by default starting with `26.05`. Existing setups should move media files out of the data directory and adjust `services.tandoor-recipes.extraConfig.MEDIA_ROOT` accordingly. See [Migrating media files for pre 26.05 installations](#module-services-tandoor-recipes-migrating-media).
 
 - `rustic` was upgraded to `0.11.x`, which contains breaking [changes to command-line parameters and configuration file](https://rustic.cli.rs/docs/breaking_changes.html#0110).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7ed613ef87f0..60f6788b552e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1346,7 +1346,6 @@
   ./services/networking/pptpd.nix
   ./services/networking/privoxy.nix
   ./services/networking/prosody.nix
-  ./services/networking/pyload.nix
   ./services/networking/quassel.nix
   ./services/networking/quicktun.nix
   ./services/networking/r53-ddns.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 5b5eccc96788..c46ce2a5f556 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -482,6 +482,9 @@ in
     (mkRemovedOptionModule [ "programs" "spacefm" ] ''
       spacefm has been removed since it was unmaintained upstream.
     '')
+    (mkRemovedOptionModule [ "services" "pyload" ] ''
+      services.pyload has been removed since the pyload-ng package had vulnerabilities and was unmaintained in nixpkgs.
+    '')
     # Do NOT add any option renames here, see top of the file
   ];
 }
diff --git a/nixos/modules/services/networking/pyload.nix b/nixos/modules/services/networking/pyload.nix
deleted file mode 100644
index 858c97fdf54e..000000000000
--- a/nixos/modules/services/networking/pyload.nix
+++ /dev/null
@@ -1,176 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  utils,
-  ...
-}:
-let
-  cfg = config.services.pyload;
-
-  stateDir = "/var/lib/pyload";
-in
-{
-  meta.maintainers = with lib.maintainers; [ ambroisie ];
-
-  options = with lib; {
-    services.pyload = {
-      enable = mkEnableOption "pyLoad download manager";
-
-      package = mkPackageOption pkgs "pyLoad" { default = [ "pyload-ng" ]; };
-
-      listenAddress = mkOption {
-        type = types.str;
-        default = "localhost";
-        example = "0.0.0.0";
-        description = "Address to listen on for the web UI.";
-      };
-
-      port = mkOption {
-        type = types.port;
-        default = 8000;
-        example = 9876;
-        description = "Port to listen on for the web UI.";
-      };
-
-      downloadDirectory = mkOption {
-        type = types.path;
-        default = "${stateDir}/downloads";
-        example = "/mnt/downloads";
-        description = "Directory to store downloads.";
-      };
-
-      user = mkOption {
-        type = types.str;
-        default = "pyload";
-        description = "User under which pyLoad runs, and which owns the download directory.";
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = "pyload";
-        description = "Group under which pyLoad runs, and which owns the download directory.";
-      };
-
-      credentialsFile = mkOption {
-        type = with types; nullOr path;
-        default = null;
-        example = "/run/secrets/pyload-credentials.env";
-        description = ''
-          File containing {env}`PYLOAD_DEFAULT_USERNAME` and
-          {env}`PYLOAD_DEFAULT_PASSWORD` in the format of an `EnvironmentFile=`,
-          as described by {manpage}`systemd.exec(5)`.
-
-          If not given, they default to the username/password combo of
-          pyload/pyload.
-        '';
-      };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.tmpfiles.settings.pyload = {
-      ${cfg.downloadDirectory}.d = { inherit (cfg) user group; };
-    };
-
-    systemd.services.pyload = {
-      description = "pyLoad download manager";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-
-      # NOTE: unlike what the documentation says, it looks like `HOME` is not
-      # defined with this service definition...
-      # Since pyload tries to do the equivalent of `cd ~`, it needs to be able
-      # to resolve $HOME, which fails when `RootDirectory` is set.
-      # FIXME: check if `SetLoginEnvironment` fixes this issue in version 255
-      environment = {
-        HOME = stateDir;
-        PYLOAD__WEBUI__HOST = cfg.listenAddress;
-        PYLOAD__WEBUI__PORT = toString cfg.port;
-      };
-
-      serviceConfig = {
-        ExecStart = utils.escapeSystemdExecArgs [
-          (lib.getExe cfg.package)
-          "--userdir"
-          "${stateDir}/config"
-          "--storagedir"
-          cfg.downloadDirectory
-        ];
-
-        User = cfg.user;
-        Group = cfg.group;
-
-        EnvironmentFile = lib.optional (cfg.credentialsFile != null) cfg.credentialsFile;
-
-        StateDirectory = "pyload";
-        WorkingDirectory = stateDir;
-        RuntimeDirectory = "pyload";
-        RuntimeDirectoryMode = "0700";
-        RootDirectory = "/run/pyload";
-        BindReadOnlyPaths = [
-          builtins.storeDir # Needed to run the python interpreter
-        ];
-        BindPaths = [
-          cfg.downloadDirectory
-        ];
-
-        # Hardening options
-        LockPersonality = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateMounts = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProcSubset = "pid";
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "invisible";
-        ProtectSystem = "strict";
-        RemoveIPC = true;
-        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-          "~@resources"
-          "~@privileged"
-        ];
-        UMask = "0002";
-        CapabilityBoundingSet = [
-          "~CAP_BLOCK_SUSPEND"
-          "~CAP_BPF"
-          "~CAP_CHOWN"
-          "~CAP_IPC_LOCK"
-          "~CAP_KILL"
-          "~CAP_LEASE"
-          "~CAP_LINUX_IMMUTABLE"
-          "~CAP_NET_ADMIN"
-          "~CAP_SYS_ADMIN"
-          "~CAP_SYS_BOOT"
-          "~CAP_SYS_CHROOT"
-          "~CAP_SYS_NICE"
-          "~CAP_SYS_PACCT"
-          "~CAP_SYS_PTRACE"
-          "~CAP_SYS_RESOURCE"
-          "~CAP_SYS_TTY_CONFIG"
-        ];
-      };
-    };
-
-    users.users.pyload = lib.mkIf (cfg.user == "pyload") {
-      isSystemUser = true;
-      group = cfg.group;
-      home = stateDir;
-    };
-
-    users.groups.pyload = lib.mkIf (cfg.group == "pyload") { };
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0e9ae55b4f16..1ff8b7662fd9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1369,7 +1369,6 @@ in
   pulseaudio = discoverTests (import ./pulseaudio.nix);
   pulseaudio-tcp = runTest ./pulseaudio-tcp.nix;
   pykms = runTest ./pykms.nix;
-  pyload = runTest ./pyload.nix;
   qbittorrent = runTest ./qbittorrent.nix;
   qboot = handleTestOn [ "x86_64-linux" "i686-linux" ] ./qboot.nix { };
   qemu-vm-credentials-fwcfg = runTest {
diff --git a/nixos/tests/pyload.nix b/nixos/tests/pyload.nix
deleted file mode 100644
index 317f1c43a53d..000000000000
--- a/nixos/tests/pyload.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, ... }:
-{
-  name = "pyload";
-  meta.maintainers = with lib.maintainers; [ ambroisie ];
-
-  nodes = {
-    machine =
-      { ... }:
-      {
-        services.pyload = {
-          enable = true;
-
-          listenAddress = "0.0.0.0";
-          port = 9876;
-        };
-
-        networking.firewall.allowedTCPPorts = [ 9876 ];
-      };
-
-    client = { };
-  };
-
-  testScript = ''
-    start_all()
-
-    machine.wait_for_unit("pyload.service")
-
-    with subtest("Web interface accessible locally"):
-        machine.wait_until_succeeds("curl -fs localhost:9876")
-
-    client.wait_for_unit("network.target")
-
-    with subtest("Web interface accessible from a different machine"):
-        client.wait_until_succeeds("curl -fs machine:9876")
-  '';
-}
