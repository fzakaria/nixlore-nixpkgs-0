From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mediathekarr: init
Date: Sun, 23 Nov 2025 22:00:11 +0000
Message-ID: <464398.patch.62378b3381fd@nixpkgs.nixlore.dev>
In-Reply-To: <464398@nixpkgs.nixlore.dev>
References: <464398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464398/commits/62378b3381fd1fbf009c05fb674bb7bcc934f76e
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/mediathekarr.nix  | 242 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/mediathekarr.nix                  |  22 ++
 5 files changed, 268 insertions(+)
 create mode 100644 nixos/modules/services/misc/mediathekarr.nix
 create mode 100644 nixos/tests/mediathekarr.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 645fd1e4771d..6daeec600b9c 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -12,6 +12,8 @@
 
 - Create the first release note entry in this section!
 
+- [MediathekArr](https://github.com/PCJones/MediathekArr/), a download client for the ARD/ZDF mediathek for Sonarr. Available as [services.mediathekarr](#opt-services.mediathekarr).
+
 ## Backward Incompatibilities {#sec-release-26.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0e27de7945bf..f7bce075a594 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -877,6 +877,7 @@
   ./services/misc/logkeys.nix
   ./services/misc/mame.nix
   ./services/misc/mbpfan.nix
+  ./services/misc/mediathekarr.nix
   ./services/misc/mediatomb.nix
   ./services/misc/memos.nix
   ./services/misc/metabase.nix
diff --git a/nixos/modules/services/misc/mediathekarr.nix b/nixos/modules/services/misc/mediathekarr.nix
new file mode 100644
index 000000000000..f24855d9d57f
--- /dev/null
+++ b/nixos/modules/services/misc/mediathekarr.nix
@@ -0,0 +1,242 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.mediathekarr;
+
+  serviceEnvironment = {
+    DOWNLOAD_COMPLETE_PATH = cfg.completePath;
+    DOWNLOAD_INCOMPLETE_PATH = cfg.incompletePath;
+    CATEGORIES = lib.concatStringsSep "," cfg.categories;
+    CONFIG_PATH = cfg.configPath;
+  };
+
+  commonHardening = {
+    ProtectSystem = "strict";
+    ProtectHome = true;
+    PrivateTmp = true;
+    PrivateDevices = true;
+    ProtectHostname = true;
+    ProtectClock = true;
+    ProtectKernelTunables = true;
+    ProtectKernelModules = true;
+    ProtectKernelLogs = true;
+    ProtectControlGroups = true;
+    ProtectProc = "invisible";
+    ProcSubset = "pid";
+    DevicePolicy = "closed";
+    LockPersonality = true;
+    RestrictRealtime = true;
+    RestrictNamespaces = true;
+    SystemCallArchitectures = "native";
+    NoNewPrivileges = true;
+    RestrictSUIDSGID = true;
+    RemoveIPC = true;
+    CapabilityBoundingSet = "";
+    SystemCallFilter = [ "@system-service" ];
+
+    PrivateNetwork = false;
+    RestrictAddressFamilies = [
+      "AF_INET"
+      "AF_INET6"
+    ];
+
+    # Required for Dotnet (explicitly disabled for documentation here)
+    MemoryDenyWriteExecute = false;
+  };
+in
+{
+  options.services.mediathekarr = {
+    enable = lib.mkEnableOption "mediathekarr service";
+
+    package = lib.mkPackageOption pkgs "mediathekarr" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "mediathekarr";
+      description = "User account under which mediathekarr runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "mediathekarr";
+      description = "Group under which mediathekarr runs.";
+    };
+
+    categories = lib.mkOption {
+      type = with lib.types; listOf str;
+      default = [
+        "tv"
+        "movies"
+        "sonarr-blackhole"
+        "radarr-blackhole"
+      ];
+      description = "Download categories.";
+    };
+
+    configPath = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/mediathekarr";
+      description = "Path to configuration directory.";
+    };
+
+    completePath = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/mediathekarr/complete";
+      description = "Path for completed downloads.";
+    };
+
+    incompletePath = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/mediathekarr/incomplete";
+      description = "Path for downloads in progress.";
+    };
+
+    downloaderListenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "http://localhost:5007";
+      description = "Downloader listen address.";
+    };
+
+    serverListenAddress = lib.mkOption {
+      type = lib.types.str;
+      default = "http://localhost:5008";
+      description = "Server listen address.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    users.users = lib.mkIf (cfg.user == "mediathekarr") {
+      mediathekarr = {
+        isSystemUser = true;
+        description = "mediathekarr user";
+        home = cfg.configPath;
+        group = cfg.group;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "mediathekarr") {
+      ${cfg.group} = { };
+    };
+
+    systemd.targets.mediathekarr = {
+      description = "Mediathekarr target";
+      after = [
+        "network.target"
+        "network-online.target"
+        "nss-lookup.target"
+      ];
+      wants = [
+        "network.target"
+        "network-online.target"
+        "nss-lookup.target"
+      ];
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    systemd.services.mediathekarr = {
+      description = "Mediathekarr server";
+
+      environment = serviceEnvironment // {
+        ASPNETCORE_URLS = cfg.serverListenAddress;
+      };
+
+      after = [
+        "network-online.target"
+      ];
+      wants = [
+        "network-online.target"
+      ];
+
+      wantedBy = [ "mediathekarr.target" ];
+
+      confinement = {
+        enable = true;
+        mode = "full-apivfs";
+      };
+
+      serviceConfig = commonHardening // {
+        Type = "exec";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "mediathekarr";
+        ExecStart = "${lib.getExe' cfg.package "MediathekArrServer"}";
+        WorkingDirectory = "${lib.getLib cfg.package}/lib/mediathekarr-server";
+        Restart = "on-failure";
+
+        # Strictly speaking not necessary if they are the default paths, but include them anyway for simplicity.
+        BindPaths = [
+          cfg.completePath
+          cfg.incompletePath
+        ];
+
+        BindReadOnlyPaths = [
+          "${config.security.pki.caBundle}:/etc/ssl/certs/ca-certificates.crt"
+          "/etc/resolv.conf"
+        ];
+      };
+    };
+
+    systemd.services.mediathekarr-downloader = {
+      description = "Mediathekarr downloader";
+
+      environment = serviceEnvironment // {
+        ASPNETCORE_URLS = cfg.downloaderListenAddress;
+      };
+
+      # nss-lookup.target: Required because downloader process tries to resolve API hostname during startup.
+      after = [
+        "network-online.target"
+        "nss-lookup.target"
+      ];
+      wants = [
+        "network-online.target"
+        "nss-lookup.target"
+      ];
+
+      wantedBy = [ "mediathekarr.target" ];
+
+      confinement = {
+        enable = true;
+        mode = "full-apivfs";
+      };
+
+      serviceConfig = commonHardening // {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "mediathekarr";
+        ExecStart = "${lib.getExe' cfg.package "MediathekArrDownloader"}";
+        WorkingDirectory = "${lib.getLib cfg.package}/lib/mediathekarr-downloader";
+        Restart = "on-failure";
+
+        # Strictly speaking not necessary if they are the default paths, but include them anyway for simplicity.
+        BindPaths = [
+          cfg.completePath
+          cfg.incompletePath
+        ];
+
+        BindReadOnlyPaths = [
+          "${config.security.pki.caBundle}:/etc/ssl/certs/ca-certificates.crt"
+          "/etc/resolv.conf"
+        ];
+      };
+    };
+
+    systemd.tmpfiles.settings."51-mediathekarr" = {
+      "${cfg.completePath}"."d" = lib.mkIf (cfg.completePath == "/var/lib/mediathekarr/complete") {
+        inherit (cfg) user group;
+        mode = "0755";
+      };
+      "${cfg.incompletePath}"."d" = lib.mkIf (cfg.incompletePath == "/var/lib/mediathekarr/incomplete") {
+        inherit (cfg) user group;
+        mode = "0755";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c26c0d48644c..95712baac60f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -931,6 +931,7 @@ in
   mautrix-meta-sqlite = runTest ./matrix/mautrix-meta-sqlite.nix;
   mealie = runTest ./mealie.nix;
   mediamtx = runTest ./mediamtx.nix;
+  mediathekarr = runTest ./mediathekarr.nix;
   mediatomb = runTest ./mediatomb.nix;
   mediawiki = handleTest ./mediawiki.nix { };
   meilisearch = runTest ./meilisearch.nix;
diff --git a/nixos/tests/mediathekarr.nix b/nixos/tests/mediathekarr.nix
new file mode 100644
index 000000000000..d2733ab35584
--- /dev/null
+++ b/nixos/tests/mediathekarr.nix
@@ -0,0 +1,22 @@
+{ lib, ... }:
+
+{
+  name = "mediathekarr";
+  meta.maintainers = with lib.maintainers; [ tmarkus ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.mediathekarr.enable = true;
+    };
+
+  testScript = ''
+    machine.wait_for_unit("mediathekarr.target")
+    machine.wait_for_unit("mediathekarr.service")
+
+    machine.wait_for_open_port(5007)
+    machine.wait_for_open_port(5008)
+
+    machine.succeed("curl --fail http://localhost:5007/")
+  '';
+}
