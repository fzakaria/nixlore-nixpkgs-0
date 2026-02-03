From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: allow user to configure state dir
Date: Tue, 03 Feb 2026 21:53:55 +0000
Message-ID: <486701.patch.2c5a20f1f5ca@nixpkgs.nixlore.dev>
In-Reply-To: <486701@nixpkgs.nixlore.dev>
References: <486701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486701/commits/2c5a20f1f5ca9363cb53d693456bc5d654084016
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/home-automation/esphome.nix      | 46 +++++++++++++++----
 1 file changed, 38 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
index 7a66b8ec19f2..f755ada0a53b 100644
--- a/nixos/modules/services/home-automation/esphome.nix
+++ b/nixos/modules/services/home-automation/esphome.nix
@@ -17,7 +17,9 @@ let
 
   cfg = config.services.esphome;
 
-  stateDir = "/var/lib/esphome";
+  defaultStateDir = "/var/lib/esphome";
+  stateDirIsDefault = cfg.stateDir == defaultStateDir; # use DynamicUser only if using default stateDir
+  stateDirInHome = lib.hasPrefix "/home/" cfg.stateDir; # disable ProtectHome if stateDir is in /home
 
   esphomeParams =
     if cfg.enableUnixSocket then
@@ -51,6 +53,13 @@ in
       description = "esphome port";
     };
 
+    stateDir = mkOption {
+      type = types.path;
+      default = defaultStateDir;
+      example = "/persist/esphome";
+      description = "Directory which ESPHome uses for its project files and working state.";
+    };
+
     openFirewall = mkOption {
       default = false;
       type = types.bool;
@@ -92,18 +101,17 @@ in
 
       environment = {
         # platformio fails to determine the home directory when using DynamicUser
-        PLATFORMIO_CORE_DIR = "${stateDir}/.platformio";
+        PLATFORMIO_CORE_DIR = "${cfg.stateDir}/.platformio";
       }
       // lib.optionalAttrs cfg.usePing { ESPHOME_DASHBOARD_USE_PING = "true"; };
 
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/esphome dashboard ${esphomeParams} ${stateDir}";
-        DynamicUser = true;
+        ExecStart = "${cfg.package}/bin/esphome dashboard ${esphomeParams} ${cfg.stateDir}";
+        DynamicUser = stateDirIsDefault;
         User = "esphome";
         Group = "esphome";
-        WorkingDirectory = stateDir;
-        StateDirectory = "esphome";
-        StateDirectoryMode = "0750";
+        WorkingDirectory = cfg.stateDir;
+        ReadWritePaths = [ cfg.stateDir ];
         Restart = "on-failure";
         RuntimeDirectory = mkIf cfg.enableUnixSocket "esphome";
         RuntimeDirectoryMode = "0750";
@@ -120,7 +128,6 @@ in
         #PrivateTmp = true; # Implied by DynamicUser
         ProtectClock = true;
         ProtectControlGroups = true;
-        ProtectHome = true;
         ProtectHostname = false; # breaks bwrap
         ProtectKernelLogs = false; # breaks bwrap
         ProtectKernelModules = true;
@@ -144,7 +151,30 @@ in
           "@mount" # Required by platformio for chroot
         ];
         UMask = "0077";
+      }
+      // lib.optionalAttrs stateDirIsDefault {
+        StateDirectory = "esphome";
+        StateDirectoryMode = "0750";
+      }
+      // lib.optionalAttrs (!stateDirIsDefault) {
+        NoNewPrivileges = true;
+        RemoveIPC = true;
+      }
+      // lib.optionalAttrs (!stateDirInHome) {
+        ProtectHome = true;
       };
     };
+
+    users.groups.esphome = lib.mkIf (!stateDirIsDefault) { };
+    users.users.esphome = lib.mkIf (!stateDirIsDefault) {
+      isSystemUser = true;
+      group = "esphome";
+      home = cfg.stateDir;
+      description = "ESPHome dashboard user";
+    };
+
+    systemd.tmpfiles.rules = lib.mkIf (!stateDirIsDefault) [
+      "d '${cfg.stateDir}' 0750 esphome esphome - -"
+    ];
   };
 }
