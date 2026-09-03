From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git-pages.services.default: add expiration support
Date: Thu, 03 Sep 2026 20:58:41 +0000
Message-ID: <559642.patch.3ba9e2ceef0c@nixpkgs.nixlore.dev>
In-Reply-To: <559642@nixpkgs.nixlore.dev>
References: <559642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559642/commits/3ba9e2ceef0c0f698fd7c7d0529b306910bf46a3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/git-pages.nix             |  7 +++
 pkgs/by-name/gi/git-pages/service.nix | 90 ++++++++++++++++++++-------
 2 files changed, 76 insertions(+), 21 deletions(-)

diff --git a/nixos/tests/git-pages.nix b/nixos/tests/git-pages.nix
index c7e19b7cf846..c3f47556a0ab 100644
--- a/nixos/tests/git-pages.nix
+++ b/nixos/tests/git-pages.nix
@@ -8,6 +8,7 @@
     system.services.git-pages = {
       imports = [ pkgs.git-pages.services.default ];
       git-pages = {
+        cleanupInterval = "weekly";
         settings.server = {
           pages = "tcp/:3000";
           caddy = "tcp/:3001";
@@ -61,5 +62,11 @@
       machine.succeed("curl -f http://localhost/.git-pages/health")
       machine.succeed("curl -f http://localhost/ | grep -F 'It works!'")
       machine.succeed("curl -f http://localhost:3002/metrics")
+
+      # check expiration works
+      machine.succeed("curl -f http://localhost/testsite -X PUT --data-binary @${testSite} --header 'Content-Type: application/x-tar' --header 'Expires: Thu, 01 Jan 1970 00:00:00 GMT'")
+      machine.succeed("test -f /var/lib/git-pages/data/site/localhost/testsite")
+      machine.succeed("systemctl start git-pages-expire.service")
+      machine.fail("test -f /var/lib/git-pages/data/site/localhost/testsite")
     '';
 }
diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
index 61c8b645d0ad..45d9d5f86c1f 100644
--- a/pkgs/by-name/gi/git-pages/service.nix
+++ b/pkgs/by-name/gi/git-pages/service.nix
@@ -13,6 +13,30 @@ let
   settingsFormat = formats.toml { };
   configFile = "git-pages.toml";
   configOutPath = config.configData.${configFile}.path;
+
+  hardeningOptions = {
+    # systemd service hardening
+    ProtectHome = true;
+    MemoryDenyWriteExecute = true;
+    PrivateDevices = true;
+    PrivateTmp = true;
+    ProtectSystem = "strict";
+    ProtectControlGroups = true;
+    RestrictSUIDSGID = true;
+    RestrictRealtime = true;
+    RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
+    RestrictNamespaces = true;
+    LockPersonality = true;
+    ProtectKernelLogs = true;
+    ProtectKernelTunables = true;
+    ProtectHostname = true;
+    ProtectKernelModules = true;
+    PrivateUsers = true;
+    ProtectClock = true;
+    SystemCallArchitectures = "native";
+    SystemCallErrorNumber = "EPERM";
+    SystemCallFilter = "@system-service";
+  };
 in
 {
   _class = "service";
@@ -43,6 +67,21 @@ in
       default = null;
       type = lib.types.nullOr lib.types.str;
     };
+
+    cleanupInterval = lib.mkOption {
+      description = ''
+        Systemd calendar event (e.g. `weekly`, `*:0/15`) to run the `git-pages -expire-sites` cleanup job.
+
+        ::: {.note}
+        Set to `null` to disable cleanup.
+
+        Existing deployments without expiry set, cannot be made to be expired.
+        :::
+      '';
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+    };
+
     settings = lib.mkOption {
       type = settingsFormat.type;
       description = ''
@@ -57,6 +96,8 @@ in
   };
 
   config = {
+    git-pages.settings.features = lib.mkIf (cfg.cleanupInterval != null) [ "expiration" ];
+    git-pages.settings.limits.allow-expiration = lib.mkIf (cfg.cleanupInterval != null) true;
     git-pages.settings.storage.fs.root = lib.mkDefault "/var/lib/${name}/data";
 
     process.argv = [
@@ -88,28 +129,35 @@ in
 
         User = name;
         DynamicUser = true;
+      }
+      // hardeningOptions;
+    };
+
+    systemd.services.expire = lib.mkIf (cfg.cleanupInterval != null) {
+      description = "git-pages expire sites job";
+      after = [ "network.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${lib.getExe cfg.package} -config ${configOutPath} -expire-sites";
+
+        WorkingDirectory = "%S/${name}";
+        StateDirectory = name;
+        BindReadOnlyPaths = [ configOutPath ];
+
+        LoadCredential = lib.optional (cfg.secretFile != null) "secrets.toml:${cfg.secretFile}";
+
+        User = name;
+        DynamicUser = true;
+      }
+      // hardeningOptions;
+    };
 
-        # systemd service hardening
-        ProtectHome = true;
-        MemoryDenyWriteExecute = true;
-        PrivateDevices = true;
-        PrivateTmp = true;
-        ProtectSystem = "strict";
-        ProtectControlGroups = true;
-        RestrictSUIDSGID = true;
-        RestrictRealtime = true;
-        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX";
-        RestrictNamespaces = true;
-        LockPersonality = true;
-        ProtectKernelLogs = true;
-        ProtectKernelTunables = true;
-        ProtectHostname = true;
-        ProtectKernelModules = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        SystemCallArchitectures = "native";
-        SystemCallErrorNumber = "EPERM";
-        SystemCallFilter = "@system-service";
+    systemd.timers.expire = lib.mkIf (cfg.cleanupInterval != null) {
+      description = "git-pages expire sites timer";
+      wantedBy = [ "timers.target" ];
+      timerConfig = {
+        OnCalendar = cfg.cleanupInterval;
+        Persistent = true;
       };
     };
   };
