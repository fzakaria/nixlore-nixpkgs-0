From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lidarr: harden systemd service
Date: Sat, 28 Nov 2026 23:04:26 +0000
Message-ID: <594773.patch.ff7eb19ab73e@nixpkgs.nixlore.dev>
In-Reply-To: <594773@nixpkgs.nixlore.dev>
References: <594773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594773/commits/ff7eb19ab73e081bc46062ae678454e484945787
X-GitHub-Login: frske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/servarr/lidarr.nix  | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/modules/services/misc/servarr/lidarr.nix b/nixos/modules/services/misc/servarr/lidarr.nix
index b2c70cfa189f..7e1e7fa6d3a0 100644
--- a/nixos/modules/services/misc/servarr/lidarr.nix
+++ b/nixos/modules/services/misc/servarr/lidarr.nix
@@ -70,6 +70,37 @@ in
         EnvironmentFile = cfg.environmentFiles;
         ExecStart = "${cfg.package}/bin/Lidarr -nobrowser -data='${cfg.dataDir}'";
         Restart = "on-failure";
+        # Hardening
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        LockPersonality = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        PrivateMounts = true;
+        ProtectHostname = true;
+        ProtectProc = "invisible";
+        SystemCallArchitectures = "native";
+        ProtectKernelTunables = true;
+        RestrictRealtime = true;
+        PrivateIPC = true;
+        PrivatePIDs = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectHome = true;
+        ProtectSystem = "full";
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET" # ipv4
+          "AF_INET6" # ipv6
+        ];
+        SystemCallFilter = [
+          "@system-service"
+        ];
+
       };
     };
 
