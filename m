From: "Matt Leon" <ml@mattleon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matter-server: migrate to matterjs-server compatibility layer
Date: Mon, 21 Sep 2026 00:16:29 +0000
Message-ID: <565381.patch.8890201ef28a@nixpkgs.nixlore.dev>
In-Reply-To: <565381@nixpkgs.nixlore.dev>
References: <565381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565381/commits/8890201ef28acb2a75fab9e07cc0057bd0d23334
X-GitHub-Login: leonm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matt Leon <ml@mattleon.com>
---
 doc/release-notes/rl-2611.section.md          |   2 +
 .../home-automation/matter-server.nix         | 121 ++++--------------
 nixos/tests/matter-server.nix                 |  17 +--
 3 files changed, 32 insertions(+), 108 deletions(-)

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
index d960ab9ae468..cca35514e498 100644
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
+  mjs-cfg = config.services.matterjs-server;
   storageDir = "matter-server";
   storagePath = "/var/lib/${storageDir}";
   vendorId = "4939"; # home-assistant vendor ID
 in
 
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "matter-server" "package" ]
+      "This module now configures matterjs-server with matter-server compatible options. Please configure services.matterjs-server.package instead."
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
@@ -54,109 +58,34 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
-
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
+    services.matterjs-server = {
+      enable = cfg.enable;
+      port = cfg.port;
+      openFirewall = cfg.openFirewall;
+    };
 
-        # Create directories to hold certificates and OTA updates.
-        CERT_DIR="$CACHE_DIRECTORY/certs"
-        mkdir -p "$CERT_DIR"
-        OTA_UPDATE_DIR="$CACHE_DIRECTORY/updates"
-        mkdir -p "$OTA_UPDATE_DIR"
+    # Patch the matterjs-server service to use existing users' config, which
+    # matterjs-server will migrate automatically.
+    systemd.services.matterjs-server.serviceConfig = {
+      StateDirectory = lib.mkForce storageDir;
 
-        "${lib.getExe cfg.package}" ${
+      ExecStart = lib.mkForce ''
+        "${lib.getExe mjs-cfg.package}" ${
           lib.concatStringsSep " " (
-            lib.cli.toCommandLineGNU { } (
+            (lib.cli.toCommandLineGNU { } (
               {
-                port = cfg.port;
+                port = mjs-cfg.port;
+                listen-address = mjs-cfg.listenAddress;
                 vendorid = vendorId;
                 storage-path = storagePath;
                 log-level = cfg.logLevel;
-                paa-root-cert-dir = ''"$CERT_DIR"'';
-                ota-provider-dir = ''"$OTA_UPDATE_DIR"'';
+                production-mode = true;
               }
               // cfg.extraArgs
-            )
-          )
+            ))
+          ++ mjs-cfg.extraArgs)
         }
       '';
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
     };
   };
 }
diff --git a/nixos/tests/matter-server.nix b/nixos/tests/matter-server.nix
index ca4d55a161ce..61289dbe2915 100644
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
@@ -25,11 +21,11 @@ in
     ''
       @polling_condition
       def matter_server_running():
-        machine.succeed("systemctl status matter-server")
+        machine.succeed("systemctl status matterjs-server")
 
       start_all()
 
-      machine.wait_for_unit("matter-server.service", timeout=20)
+      machine.wait_for_unit("matterjs-server.service", timeout=20)
       machine.wait_for_open_port(1234, timeout=100)
 
       with matter_server_running: # type: ignore[union-attr]
@@ -37,18 +33,15 @@ in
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
 
         with subtest("Check systemd hardening"):
-            _, output = machine.execute("systemd-analyze security matter-server.service | grep -v '✓'")
+            _, output = machine.execute("systemd-analyze security matterjs-server.service | grep -v '✓'")
             machine.log(output)
     '';
 }
