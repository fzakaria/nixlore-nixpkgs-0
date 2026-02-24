From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/eintopf: rename module to lauti
Date: Tue, 24 Feb 2026 21:45:40 +0000
Message-ID: <493803.patch.332c9eec5f62@nixpkgs.nixlore.dev>
In-Reply-To: <493803@nixpkgs.nixlore.dev>
References: <493803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493803/commits/332c9eec5f62d41d15b1e962e543bed0f17db4ae
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   2 +-
 nixos/modules/services/web-apps/eintopf.nix | 104 -----------------
 nixos/modules/services/web-apps/lauti.nix   | 121 ++++++++++++++++++++
 3 files changed, 122 insertions(+), 105 deletions(-)
 delete mode 100644 nixos/modules/services/web-apps/eintopf.nix
 create mode 100644 nixos/modules/services/web-apps/lauti.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 255c20796217..1d35026f5a9d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1620,7 +1620,6 @@
   ./services/web-apps/dolibarr.nix
   ./services/web-apps/drupal.nix
   ./services/web-apps/echoip.nix
-  ./services/web-apps/eintopf.nix
   ./services/web-apps/engelsystem.nix
   ./services/web-apps/ente.nix
   ./services/web-apps/fediwall.nix
@@ -1675,6 +1674,7 @@
   ./services/web-apps/lanraragi.nix
   ./services/web-apps/lasuite-docs.nix
   ./services/web-apps/lasuite-meet.nix
+  ./services/web-apps/lauti.nix
   ./services/web-apps/lemmy.nix
   ./services/web-apps/librechat.nix
   ./services/web-apps/librespeed.nix
diff --git a/nixos/modules/services/web-apps/eintopf.nix b/nixos/modules/services/web-apps/eintopf.nix
deleted file mode 100644
index d9bf612042a0..000000000000
--- a/nixos/modules/services/web-apps/eintopf.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-with lib;
-
-let
-
-  cfg = config.services.eintopf;
-
-in
-{
-  options.services.eintopf = {
-
-    enable = mkEnableOption "Lauti (Eintopf) community event calendar web app";
-
-    settings = mkOption {
-      type = types.attrsOf types.str;
-      default = { };
-      description = ''
-        Settings to configure web service. See
-        <https://codeberg.org/Klasse-Methode/lauti/src/branch/main/DEPLOYMENT.md>
-        for available options.
-      '';
-      example = literalExpression ''
-        {
-          EINTOPF_ADDR = ":1234";
-          EINTOPF_ADMIN_EMAIL = "admin@example.org";
-          EINTOPF_TIMEZONE = "Europe/Berlin";
-        }
-      '';
-    };
-
-    secrets = lib.mkOption {
-      type = with types; listOf path;
-      description = ''
-        A list of files containing the various secrets. Should be in the
-        format expected by systemd's `EnvironmentFile` directory.
-      '';
-      default = [ ];
-    };
-
-  };
-
-  config = mkIf cfg.enable {
-
-    systemd.services.eintopf = {
-      description = "Community event calendar web app";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network-online.target" ];
-      wants = [ "network-online.target" ];
-      environment = cfg.settings;
-      serviceConfig = {
-        ExecStart = lib.getExe pkgs.lauti;
-        WorkingDirectory = "/var/lib/eintopf";
-        StateDirectory = "eintopf";
-        EnvironmentFile = [ cfg.secrets ];
-
-        # hardening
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
-        ProtectSystem = "strict";
-        RemoveIPC = true;
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-          "~@privileged"
-        ];
-        UMask = "0077";
-      };
-    };
-
-  };
-
-  meta.maintainers = with lib.maintainers; [ onny ];
-
-}
diff --git a/nixos/modules/services/web-apps/lauti.nix b/nixos/modules/services/web-apps/lauti.nix
new file mode 100644
index 000000000000..a804e1943743
--- /dev/null
+++ b/nixos/modules/services/web-apps/lauti.nix
@@ -0,0 +1,121 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+with lib;
+
+let
+
+  cfg = config.services.lauti;
+  useLegacyDefault = lib.versionOlder config.system.stateVersion "26.05";
+  default = if useLegacyDefault then "eintopf" else "lauti";
+
+in
+{
+
+  imports = [
+    # since 0.12.0 (2025-05-26) release, upstream re-branded project to 'stalwart' due to inclusion of collaboration features (CalDAV, CardDAV, and WebDAV)
+    #  https://github.com/stalwartlabs/stalwart/releases/tag/v0.12.0
+    (lib.mkRenamedOptionModule [ "services" "eintopf" ] [ "services" "lauti" ])
+  ];
+
+  options.services.lauti = {
+
+    enable = mkEnableOption "Lauti community event calendar web app";
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = if useLegacyDefault then "/var/lib/eintopf" else "/var/lib/lauti";
+      description = ''
+        Data directory for Lauti
+      '';
+    };
+
+    settings = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      description = ''
+        Settings to configure web service. See
+        <https://codeberg.org/Klasse-Methode/lauti/src/branch/main/DEPLOYMENT.md>
+        for available options.
+      '';
+      example = literalExpression ''
+        {
+          LAUTI_ADDR = ":1234";
+          LAUTI_ADMIN_EMAIL = "admin@example.org";
+          LAUTI_TIMEZONE = "Europe/Berlin";
+        }
+      '';
+    };
+
+    secrets = lib.mkOption {
+      type = with types; listOf path;
+      description = ''
+        A list of files containing the various secrets. Should be in the
+        format expected by systemd's `EnvironmentFile` directory.
+      '';
+      default = [ ];
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.lauti = {
+      description = "Community event calendar web app";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      environment = cfg.settings;
+      serviceConfig = {
+        ExecStart = lib.getExe pkgs.lauti;
+        WorkingDirectory = cfg.dataDir;
+        StateDirectory = default;
+        EnvironmentFile = [ cfg.secrets ];
+
+        # hardening
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        DevicePolicy = "closed";
+        DynamicUser = true;
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        UMask = "0077";
+      };
+    };
+
+  };
+
+  meta.maintainers = with lib.maintainers; [ onny ];
+
+}
