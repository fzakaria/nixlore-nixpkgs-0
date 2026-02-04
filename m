From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/anki-sync-server: fix baseDirectory access
Date: Wed, 04 Feb 2026 21:53:24 +0000
Message-ID: <487050.patch.be2840e10ccf@nixpkgs.nixlore.dev>
In-Reply-To: <487050@nixpkgs.nixlore.dev>
References: <487050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487050/commits/be2840e10ccf860edef1cd5e77720b4a8a4a881c
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/misc/anki-sync-server.nix        | 115 +++++++++++++++---
 1 file changed, 95 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
index f5e7d10bd7c9..902b164a5d70 100644
--- a/nixos/modules/services/misc/anki-sync-server.nix
+++ b/nixos/modules/services/misc/anki-sync-server.nix
@@ -8,6 +8,7 @@ with lib;
 let
   cfg = config.services.anki-sync-server;
   name = "anki-sync-server";
+  defaultBaseDirectory = "%S/%N";
   specEscape = replaceStrings [ "%" ] [ "%%" ];
   usersWithIndexes = lists.imap1 (i: user: {
     i = i;
@@ -51,6 +52,18 @@ in
       '';
     };
 
+    user = mkOption {
+      type = types.str;
+      default = "anki";
+      description = "The user to run anki-sync-server as.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "anki";
+      description = "The group to run anki-sync-server as.";
+    };
+
     port = mkOption {
       type = types.port;
       default = 27701;
@@ -59,8 +72,18 @@ in
 
     baseDirectory = mkOption {
       type = types.str;
-      default = "%S/%N";
-      description = "Base directory where user(s) synchronized data will be stored.";
+      default = defaultBaseDirectory;
+      description = ''
+        Base directory where user(s) synchronized data will be stored.
+
+        See `man systemd.unit` and search for `%S` for more information.
+      '';
+    };
+
+    createBaseDirectory = mkOption {
+      type = types.bool;
+      default = true;
+      description = "If the directory in `config.services.anki-sync-server.baseDirectory` should be created.";
     };
 
     openFirewall = mkOption {
@@ -113,26 +136,78 @@ in
     ];
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
 
-    systemd.services.anki-sync-server = {
-      description = "anki-sync-server: Anki sync server built into Anki";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      path = [ cfg.package ];
-      environment = {
-        SYNC_BASE = cfg.baseDirectory;
-        SYNC_HOST = specEscape cfg.address;
-        SYNC_PORT = toString cfg.port;
+    users = {
+      users.${cfg.user} = {
+        name = cfg.user;
+        description = lib.mkDefault "ank-sync-server user";
+        isSystemUser = true;
+        group = cfg.group;
       };
 
-      serviceConfig = {
-        Type = "simple";
-        DynamicUser = true;
-        StateDirectory = name;
-        ExecStart = anki-sync-server-run;
-        Restart = "always";
-        LoadCredential = map (
-          x: "${specEscape x.user.username}:${specEscape (toString x.user.passwordFile)}"
-        ) usersWithIndexesFile;
+      groups.${cfg.group} = { };
+    };
+
+    systemd = {
+      tmpfiles.settings.anki =
+        optionalAttrs (cfg.baseDirectory != defaultBaseDirectory && cfg.createBaseDirectory)
+          {
+            "${cfg.baseDirectory}".d = {
+              user = cfg.user;
+              group = cfg.group;
+              mode = "0760";
+            };
+          };
+
+      services.anki-sync-server = {
+        description = "anki-sync-server: Anki sync server built into Anki";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        path = [ cfg.package ];
+        environment = {
+          SYNC_BASE = cfg.baseDirectory;
+          SYNC_HOST = specEscape cfg.address;
+          SYNC_PORT = toString cfg.port;
+        };
+
+        serviceConfig = {
+          Type = "simple";
+
+          User = cfg.user;
+          Group = cfg.group;
+          UMask = "0077";
+
+          DynamicUser = true;
+          ProtectHome = true;
+          PrivateDevices = true;
+          ProtectHostname = true;
+          ProtectClock = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = "strict";
+          ProtectProc = "invisible";
+
+          LockPersonality = true;
+          RestrictRealtime = true;
+          RestrictNamespaces = true;
+
+          SystemCallFilter = [ "@system-service" ];
+          SystemCallErrorNumber = "EPERM";
+          SystemCallArchitectures = "native";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+          ];
+
+          ReadWritePaths = optionalString (cfg.baseDirectory != defaultBaseDirectory) cfg.baseDirectory;
+
+          StateDirectory = name;
+          ExecStart = anki-sync-server-run;
+          Restart = "always";
+          LoadCredential = map (
+            x: "${specEscape x.user.username}:${specEscape (toString x.user.passwordFile)}"
+          ) usersWithIndexesFile;
+        };
       };
     };
   };
