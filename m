From: "zeus" <zeus1999@vip.qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/frp: guard server-only systemd options
Date: Sun, 30 Nov 2025 10:32:20 +0000
Message-ID: <466526.patch.5d9d1616dea8@nixpkgs.nixlore.dev>
In-Reply-To: <466526@nixpkgs.nixlore.dev>
References: <466526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466526/commits/5d9d1616dea87c943b6567c558eee28bc35f0f6d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9c9b748d4fc6183b88f14eb4efc6ca6c974ed5c3)
---
 nixos/modules/services/networking/frp.nix | 66 ++++++++++++-----------
 1 file changed, 35 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
index da731dabf082..240345c6ca13 100644
--- a/nixos/modules/services/networking/frp.nix
+++ b/nixos/modules/services/networking/frp.nix
@@ -59,37 +59,41 @@ in
           after = if isClient then [ "network-online.target" ] else [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
           description = "A fast reverse proxy frp ${cfg.role}";
-          serviceConfig = {
-            Type = "simple";
-            Restart = "on-failure";
-            RestartSec = 15;
-            ExecStart = "${cfg.package}/bin/${executableFile} --strict_config -c ${configFile}";
-            StateDirectoryMode = lib.optionalString isServer "0700";
-            DynamicUser = true;
-            # Hardening
-            UMask = lib.optionalString isServer "0007";
-            CapabilityBoundingSet = serviceCapability;
-            AmbientCapabilities = serviceCapability;
-            PrivateDevices = true;
-            ProtectHostname = true;
-            ProtectClock = true;
-            ProtectKernelTunables = true;
-            ProtectKernelModules = true;
-            ProtectKernelLogs = true;
-            ProtectControlGroups = true;
-            RestrictAddressFamilies = [
-              "AF_INET"
-              "AF_INET6"
-            ]
-            ++ lib.optionals isClient [ "AF_UNIX" ];
-            LockPersonality = true;
-            MemoryDenyWriteExecute = true;
-            RestrictRealtime = true;
-            RestrictSUIDSGID = true;
-            PrivateMounts = true;
-            SystemCallArchitectures = "native";
-            SystemCallFilter = [ "@system-service" ];
-          };
+          serviceConfig =
+            {
+              Type = "simple";
+              Restart = "on-failure";
+              RestartSec = 15;
+              ExecStart = "${cfg.package}/bin/${executableFile} --strict_config -c ${configFile}";
+              DynamicUser = true;
+              # Hardening
+              CapabilityBoundingSet = serviceCapability;
+              AmbientCapabilities = serviceCapability;
+              PrivateDevices = true;
+              ProtectHostname = true;
+              ProtectClock = true;
+              ProtectKernelTunables = true;
+              ProtectKernelModules = true;
+              ProtectKernelLogs = true;
+              ProtectControlGroups = true;
+              RestrictAddressFamilies = [
+                "AF_INET"
+                "AF_INET6"
+              ]
+              ++ lib.optionals isClient [ "AF_UNIX" ];
+              LockPersonality = true;
+              MemoryDenyWriteExecute = true;
+              RestrictRealtime = true;
+              RestrictSUIDSGID = true;
+              PrivateMounts = true;
+              SystemCallArchitectures = "native";
+              SystemCallFilter = [ "@system-service" ];
+            }
+            // lib.optionalAttrs isServer {
+              StateDirectory = "frp";
+              StateDirectoryMode = "0700";
+              UMask = "0007";
+            };
         };
       };
     };
