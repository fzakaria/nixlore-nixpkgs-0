From: "Blui42" <blui42@zohomail.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/screego: harden systemd service
Date: Sat, 08 Aug 2026 15:06:25 +0000
Message-ID: <550508.patch.1b241d753be0@nixpkgs.nixlore.dev>
In-Reply-To: <550508@nixpkgs.nixlore.dev>
References: <550508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550508/commits/1b241d753be0e75f6da22bedbf40d6dc3fe84ffa
X-GitHub-Login: Blui42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/screego.nix | 37 +++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/nixos/modules/services/web-apps/screego.nix b/nixos/modules/services/web-apps/screego.nix
index 68a9224ded22..cb419382cfc3 100644
--- a/nixos/modules/services/web-apps/screego.nix
+++ b/nixos/modules/services/web-apps/screego.nix
@@ -90,6 +90,43 @@ in
           ExecStart = "${lib.getExe pkgs.screego} serve";
           Restart = "on-failure";
           RestartSec = "5s";
+
+          # Hardening options
+          UMask = "077";
+          MemoryDenyWriteExecute = true;
+          AmbientCapabilities = [ "" ];
+          CapabilityBoundingSet = [ "" ];
+          DevicePolicy = "closed";
+          LockPersonality = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateTmp = true;
+          PrivateUsers = true;
+          ProtectSystem = "strict";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProcSubset = "pid";
+          ProtectProc = "invisible";
+          RemoveIPC = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@privileged"
+            "~@resources"
+          ];
         }
         // lib.optionalAttrs (cfg.environmentFile != null) { EnvironmentFile = cfg.environmentFile; };
       };
