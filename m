From: "Ronny Chevalier" <ronny@chevalier.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lldap: harden systemd service
Date: Sat, 07 Feb 2026 11:45:37 +0000
Message-ID: <487933.patch.a8442bd3b7b3@nixpkgs.nixlore.dev>
In-Reply-To: <487933@nixpkgs.nixlore.dev>
References: <487933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487933/commits/a8442bd3b7b3be9ef7eb05193bf70b3ccf937744
X-GitHub-Login: ronnychevalier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To follow the principle of least privilege, let's
remove privileges it does not require by configuring
systemd service settings.
---
 nixos/modules/services/databases/lldap.nix | 31 ++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
index df27b404ba0f..d60e8a40cdea 100644
--- a/nixos/modules/services/databases/lldap.nix
+++ b/nixos/modules/services/databases/lldap.nix
@@ -288,6 +288,37 @@ in
         Group = "lldap";
         DynamicUser = true;
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        RemoveIPC = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        SystemCallArchitectures = "native";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        MemoryDenyWriteExecute = true;
       };
       inherit (cfg) environment;
     };
