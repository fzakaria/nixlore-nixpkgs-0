From: "shellhazard" <shellhazard@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rmfakecloud: add dataDir option
Date: Thu, 05 Mar 2026 03:43:43 +0000
Message-ID: <496769.patch.8492111d057e@nixpkgs.nixlore.dev>
In-Reply-To: <496769@nixpkgs.nixlore.dev>
References: <496769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496769/commits/8492111d057e787afd81c5a0372671d51efaebbf
X-GitHub-Login: shellhazard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggested example using extraSettings.DATADIR doesn't work, so we
can be fairly certain that nobody's using it.
---
 nixos/modules/services/misc/rmfakecloud.nix | 164 ++++++++++++--------
 1 file changed, 96 insertions(+), 68 deletions(-)

diff --git a/nixos/modules/services/misc/rmfakecloud.nix b/nixos/modules/services/misc/rmfakecloud.nix
index 674309ddbf45..23290de1242e 100644
--- a/nixos/modules/services/misc/rmfakecloud.nix
+++ b/nixos/modules/services/misc/rmfakecloud.nix
@@ -7,7 +7,7 @@
 let
   cfg = config.services.rmfakecloud;
   serviceDataDir = "/var/lib/rmfakecloud";
-
+  isCustomDataDir = cfg.dataDir != serviceDataDir;
 in
 {
   options = {
@@ -45,11 +45,23 @@ in
         '';
       };
 
+      dataDir = lib.mkOption {
+        type = lib.types.str;
+        default = "${serviceDataDir}";
+        description = ''
+          The directory where rmfakecloud stores its data files.
+
+          Note: A bind mount will be used to mount the directory at the expected location
+          if a different value than `${serviceDataDir}` is used.
+        '';
+      };
+
       extraSettings = lib.mkOption {
         type = with lib.types; attrsOf str;
         default = { };
         example = {
-          DATADIR = "/custom/path/for/rmfakecloud/data";
+          RM_TRUST_PROXY = "true"; # if running behind a reverse proxy
+          MQTT_PORT = "8883";
         };
         description = ''
           Extra settings in the form of a set of key-value pairs.
@@ -76,72 +88,88 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    systemd.services.rmfakecloud = {
-      description = "rmfakecloud remarkable self-hosted cloud";
-
-      environment = {
-        STORAGE_URL = cfg.storageUrl;
-        PORT = toString cfg.port;
-        LOGLEVEL = cfg.logLevel;
-      }
-      // cfg.extraSettings;
-
-      preStart = ''
-        # Generate the secret key used to sign client session tokens.
-        # Replacing it invalidates the previously established sessions.
-        if [ -z "$JWT_SECRET_KEY" ] && [ ! -f jwt_secret_key ]; then
-          (umask 077; touch jwt_secret_key)
-          cat /dev/urandom | tr -cd '[:alnum:]' | head -c 48 >> jwt_secret_key
-        fi
-      '';
-
-      script = ''
-        if [ -z "$JWT_SECRET_KEY" ]; then
-          export JWT_SECRET_KEY="$(cat jwt_secret_key)"
-        fi
-
-        ${cfg.package}/bin/rmfakecloud
-      '';
-
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ];
-      after = [ "network-online.target" ];
-
-      serviceConfig = {
-        Type = "simple";
-        Restart = "always";
-
-        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
-
-        AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
-
-        DynamicUser = true;
-        PrivateDevices = true;
-        ProtectHome = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectControlGroups = true;
-        CapabilityBoundingSet = [ "" ];
-        DevicePolicy = "closed";
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        ProtectClock = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectProc = "invisible";
-        ProcSubset = "pid";
-        RemoveIPC = true;
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-        ];
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        WorkingDirectory = serviceDataDir;
-        StateDirectory = baseNameOf serviceDataDir;
-        UMask = "0027";
+    systemd = {
+      services.rmfakecloud = {
+        description = "rmfakecloud remarkable self-hosted cloud";
+
+        environment = {
+          STORAGE_URL = cfg.storageUrl;
+          PORT = toString cfg.port;
+          LOGLEVEL = cfg.logLevel;
+          DATADIR = serviceDataDir;
+        }
+        // cfg.extraSettings;
+
+        preStart = ''
+          # Generate the secret key used to sign client session tokens.
+          # Replacing it invalidates the previously established sessions.
+          if [ -z "$JWT_SECRET_KEY" ] && [ ! -f jwt_secret_key ]; then
+            (umask 077; touch jwt_secret_key)
+            cat /dev/urandom | tr -cd '[:alnum:]' | head -c 48 >> jwt_secret_key
+          fi
+        '';
+
+        script = ''
+          if [ -z "$JWT_SECRET_KEY" ]; then
+            export JWT_SECRET_KEY="$(cat jwt_secret_key)"
+          fi
+
+          ${cfg.package}/bin/rmfakecloud
+        '';
+
+        wantedBy = [ "multi-user.target" ];
+        wants = [ "network-online.target" ];
+        after = [ "network-online.target" ];
+
+        serviceConfig = {
+          Type = "simple";
+          Restart = "always";
+
+          EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+
+          AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
+
+          DynamicUser = true;
+          PrivateDevices = true;
+          ProtectHome = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectControlGroups = true;
+          CapabilityBoundingSet = [ "" ];
+          DevicePolicy = "closed";
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          ProtectClock = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectProc = "invisible";
+          ProcSubset = "pid";
+          RemoveIPC = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          WorkingDirectory = serviceDataDir;
+          StateDirectory = baseNameOf serviceDataDir;
+          UMask = "0027";
+        };
+      };
+
+      tmpfiles.settings."10-rmfakecloud".${cfg.dataDir}.d = lib.mkIf isCustomDataDir {
+        user = "root";
+        group = "root";
+        mode = "0700";
+      };
+
+      mounts = lib.optional isCustomDataDir {
+        what = cfg.dataDir;
+        where = "/var/lib/private/rmfakecloud";
+        options = "bind";
+        wantedBy = [ "local-fs.target" ];
       };
     };
   };
