From: "zeus" <zeus1999@vip.qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/frp: satisfy treefmt
Date: Sun, 30 Nov 2025 10:32:22 +0000
Message-ID: <466526.patch.8b9178836ebb@nixpkgs.nixlore.dev>
In-Reply-To: <466526@nixpkgs.nixlore.dev>
References: <466526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466526/commits/8b9178836ebb557fe0a6ee5c7a36d8bb02d7daab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0ced15beb8f6efc6dcc13d047fc4a705eb600a5a)
---
 nixos/modules/services/networking/frp.nix | 78 +++++++++++------------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
index 6dad539a201a..f59074688b6c 100644
--- a/nixos/modules/services/networking/frp.nix
+++ b/nixos/modules/services/networking/frp.nix
@@ -1,7 +1,8 @@
-{ config
-, lib
-, pkgs
-, ...
+{
+  config,
+  lib,
+  pkgs,
+  ...
 }:
 let
   cfg = config.services.frp;
@@ -58,41 +59,40 @@ in
           after = if isClient then [ "network-online.target" ] else [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
           description = "A fast reverse proxy frp ${cfg.role}";
-          serviceConfig =
-            {
-              Type = "simple";
-              Restart = "on-failure";
-              RestartSec = 15;
-              ExecStart = "${cfg.package}/bin/${executableFile} --strict_config -c ${configFile}";
-              DynamicUser = true;
-              # Hardening
-              CapabilityBoundingSet = serviceCapability;
-              AmbientCapabilities = serviceCapability;
-              PrivateDevices = true;
-              ProtectHostname = true;
-              ProtectClock = true;
-              ProtectKernelTunables = true;
-              ProtectKernelModules = true;
-              ProtectKernelLogs = true;
-              ProtectControlGroups = true;
-              RestrictAddressFamilies = [
-                "AF_INET"
-                "AF_INET6"
-              ]
-              ++ lib.optionals isClient [ "AF_UNIX" ];
-              LockPersonality = true;
-              MemoryDenyWriteExecute = true;
-              RestrictRealtime = true;
-              RestrictSUIDSGID = true;
-              PrivateMounts = true;
-              SystemCallArchitectures = "native";
-              SystemCallFilter = [ "@system-service" ];
-            }
-            // lib.optionalAttrs isServer {
-              StateDirectory = "frp";
-              StateDirectoryMode = "0700";
-              UMask = "0007";
-            };
+          serviceConfig = {
+            Type = "simple";
+            Restart = "on-failure";
+            RestartSec = 15;
+            ExecStart = "${cfg.package}/bin/${executableFile} --strict_config -c ${configFile}";
+            DynamicUser = true;
+            # Hardening
+            CapabilityBoundingSet = serviceCapability;
+            AmbientCapabilities = serviceCapability;
+            PrivateDevices = true;
+            ProtectHostname = true;
+            ProtectClock = true;
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectKernelLogs = true;
+            ProtectControlGroups = true;
+            RestrictAddressFamilies = [
+              "AF_INET"
+              "AF_INET6"
+            ]
+            ++ lib.optionals isClient [ "AF_UNIX" ];
+            LockPersonality = true;
+            MemoryDenyWriteExecute = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            PrivateMounts = true;
+            SystemCallArchitectures = "native";
+            SystemCallFilter = [ "@system-service" ];
+          }
+          // lib.optionalAttrs isServer {
+            StateDirectory = "frp";
+            StateDirectoryMode = "0700";
+            UMask = "0007";
+          };
         };
       };
     };
