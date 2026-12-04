From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/man-db: harden systemd service
Date: Fri, 04 Dec 2026 21:18:42 +0000
Message-ID: <597663.patch.d00b26599267@nixpkgs.nixlore.dev>
In-Reply-To: <597663@nixpkgs.nixlore.dev>
References: <597663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597663/commits/d00b265992671458446af0ce7123a7ad35ceb9f2
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brings down the systemd security score from 8.8 to 0.2.
---
 nixos/modules/misc/man-db.nix | 42 +++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
index 9fd686c43db1..179b34a90851 100644
--- a/nixos/modules/misc/man-db.nix
+++ b/nixos/modules/misc/man-db.nix
@@ -134,7 +134,49 @@ in
             RuntimeDirectory = "mandb";
             User = "mandb";
             BindReadOnlyPaths = [ "/dev/null:/etc/man_db.conf" ]; # mandb will still read /etc/man_db.conf if it exists, even when setting -C path/to/config.conf
+
+            ## Hardening
+            # Filesystem
+            PrivateUsers = true;
             ProtectSystem = "strict";
+            ProtectHome = true;
+            PrivateTmp = true;
+            PrivateMounts = true;
+
+            # Devices
+            PrivateDevices = true;
+            DevicePolicy = "closed";
+
+            # Kernel and system
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectKernelLogs = true;
+            ProtectControlGroups = true;
+            ProtectClock = true;
+            CapabilityBoundingSet = null;
+            NoNewPrivileges = true;
+            LockPersonality = true;
+            MemoryDenyWriteExecute = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            RestrictNamespaces = true;
+            ProtectProc = "invisible";
+            ProcSubset = "pid";
+            RemoveIPC = true;
+
+            # Network
+            PrivateNetwork = true;
+            RestrictAddressFamilies = "none";
+            IPAddressDeny = "any";
+            ProtectHostname = true;
+
+            # Syscalls
+            SystemCallArchitectures = "native";
+            SystemCallFilter = [
+              "@system-service"
+              "~@resources"
+              "~@privileged"
+            ];
           };
           wantedBy = [ "multi-user.target" ];
         };
