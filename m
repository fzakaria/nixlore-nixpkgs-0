From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: add null guards for nullable `EnvironmentFile` options
Date: Sat, 18 Oct 2025 21:00:23 +0000
Message-ID: <453326.patch.f2b1fe989407@nixpkgs.nixlore.dev>
In-Reply-To: <453326@nixpkgs.nixlore.dev>
References: <453326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453326/commits/f2b1fe98940792ac5971be5fb252302c9cd4fcc1
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/lavalink.nix          | 2 +-
 nixos/modules/services/cluster/rancher/default.nix | 2 +-
 nixos/modules/services/development/livebook.nix    | 2 +-
 nixos/modules/services/matrix/mautrix-discord.nix  | 4 ++--
 nixos/modules/services/matrix/mautrix-meta.nix     | 4 ++--
 nixos/modules/services/matrix/mautrix-signal.nix   | 2 +-
 nixos/modules/services/matrix/mautrix-telegram.nix | 2 +-
 nixos/modules/services/matrix/mautrix-whatsapp.nix | 2 +-
 nixos/modules/services/misc/mollysocket.nix        | 2 +-
 nixos/modules/services/misc/pufferpanel.nix        | 2 +-
 nixos/modules/services/misc/yarr.nix               | 2 +-
 nixos/modules/services/monitoring/beszel-agent.nix | 2 +-
 nixos/modules/services/networking/jigasi.nix       | 2 +-
 nixos/modules/services/networking/pangolin.nix     | 4 ++--
 nixos/modules/services/web-apps/glance.nix         | 2 +-
 nixos/modules/services/web-apps/kimai.nix          | 4 ++--
 nixos/modules/services/web-apps/linkwarden.nix     | 2 +-
 nixos/modules/services/web-apps/mattermost.nix     | 2 +-
 nixos/modules/services/web-apps/peertube.nix       | 2 +-
 nixos/modules/services/web-servers/pomerium.nix    | 2 +-
 20 files changed, 24 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/audio/lavalink.nix b/nixos/modules/services/audio/lavalink.nix
index ce1fad7755bb..c02011403e20 100644
--- a/nixos/modules/services/audio/lavalink.nix
+++ b/nixos/modules/services/audio/lavalink.nix
@@ -327,7 +327,7 @@ in
           Type = "simple";
           Restart = "on-failure";
 
-          EnvironmentFile = cfg.environmentFile;
+          EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
           WorkingDirectory = cfg.home;
         };
       };
diff --git a/nixos/modules/services/cluster/rancher/default.nix b/nixos/modules/services/cluster/rancher/default.nix
index c8c09a0b6685..8f9f8a1d044e 100644
--- a/nixos/modules/services/cluster/rancher/default.nix
+++ b/nixos/modules/services/cluster/rancher/default.nix
@@ -928,7 +928,7 @@ let
               LimitCORE = "infinity";
               TasksMax = "infinity";
               TimeoutStartSec = 0;
-              EnvironmentFile = cfg.environmentFile;
+              EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
               ExecStart = lib.concatStringsSep " \\\n " (
                 [ "${cfg.package}/bin/${name} ${cfg.role}" ]
                 ++ (lib.optional (cfg.serverAddr != "") "--server ${cfg.serverAddr}")
diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
index 7a6ba52a179c..47999cbc5900 100644
--- a/nixos/modules/services/development/livebook.nix
+++ b/nixos/modules/services/development/livebook.nix
@@ -97,7 +97,7 @@ in
     systemd.user.services.livebook = {
       serviceConfig = {
         Restart = "always";
-        EnvironmentFile = cfg.environmentFile;
+        EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
         ExecStart = "${cfg.package}/bin/livebook start";
         KillMode = "mixed";
 
diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
index 5ed5e4ae54ce..46ce70480dac 100644
--- a/nixos/modules/services/matrix/mautrix-discord.nix
+++ b/nixos/modules/services/matrix/mautrix-discord.nix
@@ -256,7 +256,7 @@ in
 
           ReadWritePaths = [ dataDir ];
           StateDirectory = "mautrix-discord";
-          EnvironmentFile = cfg.environmentFile;
+          EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
         };
 
         restartTriggers = [ settingsFileUnformatted ];
@@ -285,7 +285,7 @@ in
             ${lib.getExe cfg.package} \
               --config='${settingsFile}'
           '';
-          EnvironmentFile = cfg.environmentFile;
+          EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
 
           ProtectSystem = "strict";
           ProtectHome = true;
diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
index 9fbd58b18d2a..0710db7f7644 100644
--- a/nixos/modules/services/matrix/mautrix-meta.nix
+++ b/nixos/modules/services/matrix/mautrix-meta.nix
@@ -521,7 +521,7 @@ in
 
               ReadWritePaths = fullDataDir cfg;
               StateDirectory = cfg.dataDir;
-              EnvironmentFile = cfg.environmentFile;
+              EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
             };
 
             restartTriggers = [ (settingsFileUnsubstituted cfg) ];
@@ -568,7 +568,7 @@ in
               WorkingDirectory = fullDataDir cfg;
               ReadWritePaths = fullDataDir cfg;
               StateDirectory = cfg.dataDir;
-              EnvironmentFile = cfg.environmentFile;
+              EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
 
               ExecStart = lib.escapeShellArgs [
                 (lib.getExe' upperCfg.package (packageName cfg.settings.network.mode))
diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
index eca0ecdf1a9a..1fa4d90676b9 100644
--- a/nixos/modules/services/matrix/mautrix-signal.nix
+++ b/nixos/modules/services/matrix/mautrix-signal.nix
@@ -232,7 +232,7 @@ in
       serviceConfig = {
         User = "mautrix-signal";
         Group = "mautrix-signal";
-        EnvironmentFile = cfg.environmentFile;
+        EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
         StateDirectory = baseNameOf dataDir;
         WorkingDirectory = dataDir;
         ExecStart = ''
diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
index efb966223136..bf1da34504e9 100644
--- a/nixos/modules/services/matrix/mautrix-telegram.nix
+++ b/nixos/modules/services/matrix/mautrix-telegram.nix
@@ -242,7 +242,7 @@ in
         WorkingDirectory = cfg.package; # necessary for the database migration scripts to be found
         StateDirectory = baseNameOf dataDir;
         UMask = "0027";
-        EnvironmentFile = cfg.environmentFile;
+        EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
 
         ExecStart = ''
           ${cfg.package}/bin/mautrix-telegram \
diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index c1e6c83c5ebf..517967d535c7 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -234,7 +234,7 @@ in
       serviceConfig = {
         User = "mautrix-whatsapp";
         Group = "mautrix-whatsapp";
-        EnvironmentFile = cfg.environmentFile;
+        EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
         StateDirectory = baseNameOf dataDir;
         WorkingDirectory = dataDir;
         ExecStart = ''
diff --git a/nixos/modules/services/misc/mollysocket.nix b/nixos/modules/services/misc/mollysocket.nix
index 9f733612578b..1176422b9533 100644
--- a/nixos/modules/services/misc/mollysocket.nix
+++ b/nixos/modules/services/misc/mollysocket.nix
@@ -98,7 +98,7 @@ in
       wants = [ "network-online.target" ];
       environment.RUST_LOG = cfg.logLevel;
       serviceConfig = {
-        EnvironmentFile = cfg.environmentFile;
+        EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
         ExecStart = "${getExe package} server";
         KillSignal = "SIGINT";
         Restart = "on-failure";
diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
index eb070f0767c2..8e604f6cf4bd 100644
--- a/nixos/modules/services/misc/pufferpanel.nix
+++ b/nixos/modules/services/misc/pufferpanel.nix
@@ -151,7 +151,7 @@ in
         LogsDirectory = "pufferpanel";
         LogsDirectoryMode = "0700";
 
-        EnvironmentFile = cfg.environmentFile;
+        EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
 
         # Command "pufferpanel shutdown --pid $MAINPID" sends SIGTERM (code 15)
         # to the main process and waits for termination. This is essentially
diff --git a/nixos/modules/services/misc/yarr.nix b/nixos/modules/services/misc/yarr.nix
index 62cc54b9de19..8b036911c6e1 100644
--- a/nixos/modules/services/misc/yarr.nix
+++ b/nixos/modules/services/misc/yarr.nix
@@ -76,7 +76,7 @@ in
         StateDirectory = "yarr";
         StateDirectoryMode = "0700";
         WorkingDirectory = "/var/lib/yarr";
-        EnvironmentFile = cfg.environmentFile;
+        EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
 
         LoadCredential = mkIf (cfg.authFilePath != null) "authfile:${cfg.authFilePath}";
 
diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
index e1ac8ffe25f6..ca6dbffa53dc 100644
--- a/nixos/modules/services/monitoring/beszel-agent.nix
+++ b/nixos/modules/services/monitoring/beszel-agent.nix
@@ -151,7 +151,7 @@ in
           ${cfg.package}/bin/beszel-agent
         '';
 
-        EnvironmentFile = cfg.environmentFile;
+        EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
         StateDirectory = baseNameOf cfg.dataDir;
 
         # adds ability to monitor docker/podman containers
diff --git a/nixos/modules/services/networking/jigasi.nix b/nixos/modules/services/networking/jigasi.nix
index c6bcbd28dead..573828301edc 100644
--- a/nixos/modules/services/networking/jigasi.nix
+++ b/nixos/modules/services/networking/jigasi.nix
@@ -232,7 +232,7 @@ in
           RestrictRealtime = true;
           RestrictSUIDSGID = true;
           StateDirectory = baseNameOf stateDir;
-          EnvironmentFile = cfg.environmentFile;
+          EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
         };
       };
 
diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 37fb0935be87..cdcf7992dad0 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -275,7 +275,7 @@ in
             Group = "fossorial";
             WorkingDirectory = cfg.dataDir;
             Restart = "always";
-            EnvironmentFile = cfg.environmentFile;
+            EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
             # hardening
             ProtectSystem = "full";
             ProtectHome = true;
@@ -364,7 +364,7 @@ in
             Group = "fossorial";
             WorkingDirectory = cfg.dataDir;
             Restart = "always";
-            EnvironmentFile = cfg.environmentFile;
+            EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
             ReadWritePaths = "${cfg.dataDir}/config";
             # hardening
             AmbientCapabilities = [
diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
index 016fb9f7d993..2e5a70e031e1 100644
--- a/nixos/modules/services/web-apps/glance.nix
+++ b/nixos/modules/services/web-apps/glance.nix
@@ -182,7 +182,7 @@ in
         ExecStart = "${getExe cfg.package} --config ${settingsFile}";
         Restart = "on-failure";
         WorkingDirectory = "/var/lib/glance";
-        EnvironmentFile = cfg.environmentFile;
+        EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
         StateDirectory = "glance";
         RuntimeDirectory = "glance";
         RuntimeDirectoryMode = "0755";
diff --git a/nixos/modules/services/web-apps/kimai.nix b/nixos/modules/services/web-apps/kimai.nix
index 0989b97eae4e..b0963ff41f28 100644
--- a/nixos/modules/services/web-apps/kimai.nix
+++ b/nixos/modules/services/web-apps/kimai.nix
@@ -340,7 +340,7 @@ in
               Type = "oneshot";
               User = user;
               Group = webserver.group;
-              EnvironmentFile = [ cfg.environmentFile ];
+              EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
             };
           })
         ) eachSite)
@@ -349,7 +349,7 @@ in
           hostName: cfg:
           (nameValuePair "phpfpm-kimai-${hostName}" {
             serviceConfig = {
-              EnvironmentFile = [ cfg.environmentFile ];
+              EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
             };
           })
         ) eachSite)
diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
index d485c4926017..bf7b5d8e766c 100644
--- a/nixos/modules/services/web-apps/linkwarden.nix
+++ b/nixos/modules/services/web-apps/linkwarden.nix
@@ -21,7 +21,7 @@ let
     Restart = "on-failure";
     RestartSec = 3;
 
-    EnvironmentFile = cfg.environmentFile;
+    EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
     StateDirectory = "linkwarden";
     CacheDirectory = "linkwarden";
     User = cfg.user;
diff --git a/nixos/modules/services/web-apps/mattermost.nix b/nixos/modules/services/web-apps/mattermost.nix
index 26b6ebc171a9..ef38bc6522e9 100644
--- a/nixos/modules/services/web-apps/mattermost.nix
+++ b/nixos/modules/services/web-apps/mattermost.nix
@@ -847,7 +847,7 @@ in
             ProtectSystem = "strict";
             RestrictNamespaces = true;
             RestrictSUIDSGID = true;
-            EnvironmentFile = cfg.environmentFile;
+            EnvironmentFile = lib.optionals (cfg.environmentFile != null) [ cfg.environmentFile ];
             WorkingDirectory = cfg.dataDir;
           }
           (mkIf (cfg.dataDir == "/var/lib/mattermost") {
diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index f7cea00a5855..046bf4e104b8 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -577,7 +577,7 @@ in
         # Access write directories
         ReadWritePaths = cfg.dataDirs;
         # Environment
-        EnvironmentFile = cfg.serviceEnvironmentFile;
+        EnvironmentFile = lib.optionals (cfg.serviceEnvironmentFile != null) [ cfg.serviceEnvironmentFile ];
         # Sandboxing
         RestrictAddressFamilies = [
           "AF_UNIX"
diff --git a/nixos/modules/services/web-servers/pomerium.nix b/nixos/modules/services/web-servers/pomerium.nix
index f5ed7cf84821..daf8a88b7def 100644
--- a/nixos/modules/services/web-servers/pomerium.nix
+++ b/nixos/modules/services/web-servers/pomerium.nix
@@ -114,7 +114,7 @@ in
           LockPersonality = true;
           SystemCallArchitectures = "native";
 
-          EnvironmentFile = cfg.secretsFile;
+          EnvironmentFile = lib.optionals (cfg.secretsFile != null) [ cfg.secretsFile ];
           AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
           CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
 
