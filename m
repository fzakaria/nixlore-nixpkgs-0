From: "Matt Leon" <ml@mattleon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matter-server: migrate to matterjs-server compatibility layer
Date: Mon, 21 Sep 2026 00:30:49 +0000
Message-ID: <565383.patch.bf100780fb44@nixpkgs.nixlore.dev>
In-Reply-To: <565383@nixpkgs.nixlore.dev>
References: <565383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565383/commits/bf100780fb44b36c4816e642380dd5bf12cfc3c6
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matt Leon <ml@mattleon.com>
---
 doc/release-notes/rl-2611.section.md          |   2 +
 .../home-automation/matter-server.nix         | 146 ++++--------------
 nixos/tests/matter-server.nix                 |  11 +-
 3 files changed, 33 insertions(+), 126 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 863f2ceaba9b..4f43808b07cf 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -267,6 +267,8 @@
   using `config.problems.handlers.PackageName.broken = "warn"` (or `=
   "ignore"`). For more information see [](#sec-allow-broken).
 
+- `services.matter-server` has been deprecated upstream. Users will be
+automatically migrated to `services.matterjs-server`.
 
 ### Additions and Improvements {#sec-nixpkgs-release-26.11-lib-additions-improvements}
 
diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
index d960ab9ae468..47eabb99bd53 100644
--- a/nixos/modules/services/home-automation/matter-server.nix
+++ b/nixos/modules/services/home-automation/matter-server.nix
@@ -1,23 +1,27 @@
 {
   lib,
-  pkgs,
   config,
   ...
 }:
 let
   cfg = config.services.matter-server;
   storageDir = "matter-server";
-  storagePath = "/var/lib/${storageDir}";
-  vendorId = "4939"; # home-assistant vendor ID
 in
 
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "matter-server" "package" ]
+      "This module now configures matterjs-server with matter-server compatible options. Please configure services.matterjs-server.package instead."
+    )
+    (lib.mkRemovedOptionModule [ "services" "matter-server" "extraArgs" ]
+      "This module now configures matterjs-server with matter-server compatible options. Please configure services.matterjs-server.extraArgs instead."
+    )
+  ];
+
   meta.maintainers = with lib.maintainers; [ leonm1 ];
 
   options.services.matter-server = {
-    enable = lib.mkEnableOption "Matter-server";
-
-    package = lib.mkPackageOption pkgs "python-matter-server" { };
+    enable = lib.mkEnableOption "matterjs-server (matter-server compatibility module)";
 
     port = lib.mkOption {
       type = lib.types.port;
@@ -25,6 +29,12 @@ in
       description = "Port to expose the matter-server service on.";
     };
 
+    vendorId = lib.mkOption {
+      type = lib.types.int;
+      default = 4939; # home-assistant vendor ID
+      description = "Vendor ID to expose to the matter network.";
+    };
+
     openFirewall = lib.mkOption {
       type = lib.types.bool;
       default = false;
@@ -42,121 +52,23 @@ in
       default = "info";
       description = "Verbosity of logs from the matter-server";
     };
-
-    extraArgs = lib.mkOption {
-      type = lib.types.attrs;
-      default = { };
-      description = ''
-        Attribute set of extra arguments to pass to the matter-server executable.
-        See <https://github.com/home-assistant-libs/python-matter-server?tab=readme-ov-file#running-the-development-server> for options.
-      '';
-    };
   };
 
   config = lib.mkIf cfg.enable {
-    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+    services.matterjs-server = {
+      enable = cfg.enable;
+      port = cfg.port;
+      openFirewall = cfg.openFirewall;
 
-    systemd.services.matter-server = {
-      after = [ "network-online.target" ];
-      before = [ "home-assistant.service" ];
-      wants = [ "network-online.target" ];
-      wantedBy = [ "multi-user.target" ];
-      description = "Matter Server";
-      environment = {
-        HOME = storagePath;
-        SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
-      };
-      script = ''
-        # `python-matter-server` writes to /data even when a storage-path is
-        # specified. This symlinks /data at the systemd-managed
-        # /var/lib/matter-server, so all files get dropped into the state
-        # directory.
-        ln -s "$STATE_DIRECTORY" "$RUNTIME_DIRECTORY/data"
-
-        # Create directories to hold certificates and OTA updates.
-        CERT_DIR="$CACHE_DIRECTORY/certs"
-        mkdir -p "$CERT_DIR"
-        OTA_UPDATE_DIR="$CACHE_DIRECTORY/updates"
-        mkdir -p "$OTA_UPDATE_DIR"
-
-        "${lib.getExe cfg.package}" ${
-          lib.concatStringsSep " " (
-            lib.cli.toCommandLineGNU { } (
-              {
-                port = cfg.port;
-                vendorid = vendorId;
-                storage-path = storagePath;
-                log-level = cfg.logLevel;
-                paa-root-cert-dir = ''"$CERT_DIR"'';
-                ota-provider-dir = ''"$OTA_UPDATE_DIR"'';
-              }
-              // cfg.extraArgs
-            )
-          )
-        }
-      '';
-      serviceConfig = {
-        # Start with a clean root filesystem, and allowlist what the container
-        # is permitted to access.
-        # See https://discourse.nixos.org/t/hardening-systemd-services/17147/14.
-        RuntimeDirectory = [ "matter-server/root" ];
-        RootDirectory = "%t/matter-server/root";
-        CacheDirectory = [ "matter-server" ];
-
-        BindReadOnlyPaths = [
-          "/nix/store" # To allow the binary to find its dependencies.
-          "/run/dbus"
-          "/etc/resolv.conf" # For DNS resolution.
-        ];
-        # Let systemd manage `/var/lib/matter-server` for us inside the
-        # ephemeral TemporaryFileSystem.
-        StateDirectory = storageDir;
-
-        # Hardening bits
-        AmbientCapabilities = "";
-        CapabilityBoundingSet = "";
-        DevicePolicy = "closed";
-        DynamicUser = true;
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        NoNewPrivileges = true;
-        PrivateDevices = true;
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
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_NETLINK"
-          "AF_UNIX"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallFilter = lib.concatStringsSep " " [
-          "~" # Blocklist
-          "@clock"
-          "@cpu-emulation"
-          "@debug"
-          "@module"
-          "@mount"
-          "@obsolete"
-          "@privileged"
-          "@raw-io"
-          "@reboot"
-          "@resources"
-          "@swap"
-        ];
-        UMask = "0077";
-      };
+      # Patch the matterjs-server service to use existing users' config, which
+      # matterjs-server will migrate automatically.
+      stateDirectoryName = storageDir;
+      extraArgs = [
+        "--vendorid=${toString cfg.vendorId}"
+        "--log-level=${cfg.logLevel}"
+      ];
     };
+
+    systemd.services.matterjs-server.aliases = [ "matter-server.service" ];
   };
 }
diff --git a/nixos/tests/matter-server.nix b/nixos/tests/matter-server.nix
index ca4d55a161ce..1a244d0161f1 100644
--- a/nixos/tests/matter-server.nix
+++ b/nixos/tests/matter-server.nix
@@ -1,9 +1,5 @@
 { pkgs, lib, ... }:
 
-let
-  chipVersion = pkgs.python3Packages.home-assistant-chip-core.version;
-in
-
 {
   name = "matter-server";
   meta.maintainers = with lib.maintainers; [ leonm1 ];
@@ -11,7 +7,7 @@ in
 
   nodes = {
     machine =
-      { config, ... }:
+      { ... }:
       {
         services.matter-server = {
           enable = true;
@@ -37,13 +33,10 @@ in
             output = machine.succeed("echo \"\" | ${pkgs.websocat}/bin/websocat ws://localhost:1234/ws")
             machine.log(output)
 
-        assert '"fabric_id": 1' in output, (
+        assert '"fabric_id":1' in output, (
           "fabric_id not propagated to server"
         )
 
-        with subtest("Check storage directory is created"):
-            machine.succeed("ls /var/lib/matter-server/chip.json")
-
         with subtest("Check dashboard loads"):
             machine.succeed("curl -f 127.0.0.1:1234")
 
