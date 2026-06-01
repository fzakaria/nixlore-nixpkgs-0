From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/watcharr: init module
Date: Mon, 01 Jun 2026 15:40:21 +0000
Message-ID: <526755.patch.c0fea24f5152@nixpkgs.nixlore.dev>
In-Reply-To: <526755@nixpkgs.nixlore.dev>
References: <526755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526755/commits/c0fea24f515248fb4b73d232bbb9b5f54b089d34
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/web-apps/watcharr.nix | 118 +++++++++++++++++++
 2 files changed, 119 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/watcharr.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9201540632cb..8d04764c91d7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1779,6 +1779,7 @@
   ./services/web-apps/umami.nix
   ./services/web-apps/vikunja.nix
   ./services/web-apps/wakapi.nix
+  ./services/web-apps/watcharr.nix
   ./services/web-apps/weblate.nix
   ./services/web-apps/whitebophir.nix
   ./services/web-apps/whoami.nix
diff --git a/nixos/modules/services/web-apps/watcharr.nix b/nixos/modules/services/web-apps/watcharr.nix
new file mode 100644
index 000000000000..6f81ebd96661
--- /dev/null
+++ b/nixos/modules/services/web-apps/watcharr.nix
@@ -0,0 +1,118 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.watcharr;
+  settingsFormat = pkgs.formats.json { };
+  stateDir = "/var/lib/watcharr";
+in
+{
+  options.services.watcharr = {
+    enable = lib.mkEnableOption "Watcharr";
+
+    package = lib.mkPackageOption pkgs "watcharr" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the listen port (3080) in the firewall.";
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/watcharr.env";
+      description = "Path to a systemd `EnvironmentFile` with secrets (e.g. `WATCHARR_JWT_SECRET`, `WATCHARR_TMDB_KEY`).";
+    };
+
+    settings = lib.mkOption {
+      type = settingsFormat.type;
+      default = { };
+      example = {
+        DEFAULT_COUNTRY = "JP";
+        SIGNUP_ENABLED = false;
+        JELLYFIN_HOST = "https://jellyfin.example.com";
+      };
+      description = ''
+        Free-form configuration written to `watcharr.json` in the state dir on each start.
+        Watcharr's admin UI also writes there; values set here are re-applied on every restart.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.watcharr = {
+      description = "Watcharr, self-hosted watched list for movies, TV, anime, and games";
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment.WATCHARR_DATA = stateDir;
+
+      serviceConfig = {
+        DynamicUser = true;
+        StateDirectory = "watcharr";
+        StateDirectoryMode = "0700";
+        ExecStartPre = lib.mkIf (cfg.settings != { }) (
+          "${pkgs.coreutils}/bin/install -m 0640 "
+          + "${settingsFormat.generate "watcharr.json" cfg.settings} "
+          + "${stateDir}/watcharr.json"
+        );
+        ExecStart = lib.getExe cfg.package;
+        EnvironmentFile = cfg.environmentFile;
+        Restart = "on-failure";
+
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        DeviceAllow = "";
+        LockPersonality = true;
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
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@pkey"
+          "@system-service"
+          "~@privileged"
+          "~@chown:EPERM"
+          "~@keyring"
+          "~@memlock"
+          "~@resources"
+          "~@setuid"
+          "~@timer"
+        ];
+        UMask = "0077";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ 3080 ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ miniharinn ];
+}
