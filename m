From: "Ronny Chevalier" <ronny@chevalier.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/go2rtc: harden systemd service
Date: Sun, 15 Feb 2026 11:58:35 +0000
Message-ID: <490641.patch.8727d88c0e24@nixpkgs.nixlore.dev>
In-Reply-To: <490641@nixpkgs.nixlore.dev>
References: <490641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490641/commits/8727d88c0e245ac1b583dcb1ffabd3b28aa25203
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To follow the principle of least privilege, let's
remove privileges it does not require by configuring
systemd service settings.

See #377827
---
 .../modules/services/video/go2rtc/default.nix | 34 +++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/video/go2rtc/default.nix b/nixos/modules/services/video/go2rtc/default.nix
index 5f90943fdc2b..65f0a6805b79 100644
--- a/nixos/modules/services/video/go2rtc/default.nix
+++ b/nixos/modules/services/video/go2rtc/default.nix
@@ -5,7 +5,6 @@
   pkgs,
   ...
 }:
-
 let
   inherit (lib)
     literalExpression
@@ -21,7 +20,6 @@ let
   format = pkgs.formats.yaml { };
   configFile = format.generate "go2rtc.yaml" cfg.settings;
 in
-
 {
   meta.buildDocsInSandbox = false;
 
@@ -110,6 +108,38 @@ in
         ];
         StateDirectory = "go2rtc";
         ExecStart = "${cfg.package}/bin/go2rtc -config ${configFile}";
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ]
+        ++ lib.optionals (cfg.settings.api.unix_listen != "") [ "AF_UNIX" ];
+        SystemCallFilter = [
+          "@system-service"
+          "@resources"
+          "~@privileged"
+        ];
+        SystemCallArchitectures = "native";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateMounts = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        ProtectSystem = "strict";
+        UMask = "0017";
       };
     };
   };
