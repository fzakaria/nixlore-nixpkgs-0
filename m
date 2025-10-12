From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/homepage-dashboard: fix for service ports
Date: Sun, 12 Oct 2025 20:23:30 +0000
Message-ID: <451455.patch.01bbc5373352@nixpkgs.nixlore.dev>
In-Reply-To: <451455@nixpkgs.nixlore.dev>
References: <451455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451455/commits/01bbc5373352076d89e48876b37a33050987fa52
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/misc/homepage-dashboard.nix      | 99 ++++++++++---------
 1 file changed, 52 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
index c344d1b4a44c..19c31cb45a4d 100644
--- a/nixos/modules/services/misc/homepage-dashboard.nix
+++ b/nixos/modules/services/misc/homepage-dashboard.nix
@@ -241,53 +241,58 @@ in
         HOMEPAGE_ALLOWED_HOSTS = cfg.allowedHosts;
       };
 
-      serviceConfig = {
-        Type = "simple";
-        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
-        StateDirectory = "homepage-dashboard";
-        CacheDirectory = "homepage-dashboard";
-        ExecStart = lib.getExe cfg.package;
-        Restart = "on-failure";
-
-        # hardening
-        DynamicUser = true;
-        DevicePolicy = "closed";
-        CapabilityBoundingSet = "";
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_UNIX"
-          "AF_NETLINK"
-        ];
-        DeviceAllow = "";
-        NoNewPrivileges = true;
-        PrivateDevices = true;
-        PrivateMounts = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectSystem = "strict";
-        LockPersonality = true;
-        RemoveIPC = true;
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-          "~@resources"
-        ];
-        ProtectProc = "invisible";
-        ProtectHostname = true;
-        UMask = "0077";
-        # cpu widget requires access to /proc
-        ProcSubset = if lib.any (widget: widget.resources.cpu or false) cfg.widgets then "all" else "pid";
-      };
+      serviceConfig =
+        let
+          servicePort = cfg.listenPort < 1024;
+        in
+        {
+          Type = "simple";
+          EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+          StateDirectory = "homepage-dashboard";
+          CacheDirectory = "homepage-dashboard";
+          ExecStart = lib.getExe cfg.package;
+          Restart = "on-failure";
+
+          # hardening
+          DynamicUser = true;
+          DevicePolicy = "closed";
+          CapabilityBoundingSet = "" + (lib.optionalString servicePort) "CAP_NET_BIND_SERVICE";
+          AmbientCapabilities = lib.optionals servicePort [ "CAP_NET_BIND_SERVICE" ];
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+            "AF_NETLINK"
+          ];
+          DeviceAllow = "";
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateMounts = true;
+          PrivateTmp = true;
+          PrivateUsers = !servicePort;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectSystem = "strict";
+          LockPersonality = true;
+          RemoveIPC = true;
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@resources"
+          ];
+          ProtectProc = "invisible";
+          ProtectHostname = true;
+          UMask = "0077";
+          # cpu widget requires access to /proc
+          ProcSubset = if lib.any (widget: widget.resources.cpu or false) cfg.widgets then "all" else "pid";
+        };
 
       enableStrictShellChecks = true;
 
