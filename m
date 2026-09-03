From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/btrfs: harden systemd service
Date: Thu, 03 Sep 2026 19:40:15 +0000
Message-ID: <559627.patch.22c344d55069@nixpkgs.nixlore.dev>
In-Reply-To: <559627@nixpkgs.nixlore.dev>
References: <559627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559627/commits/22c344d550694a2b74722a8f3ae5c4d4c10629cd
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/btrfs.nix | 32 +++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
index 771e41816967..ad08ed24c41c 100644
--- a/nixos/modules/tasks/filesystems/btrfs.nix
+++ b/nixos/modules/tasks/filesystems/btrfs.nix
@@ -163,6 +163,9 @@ in
           "sleep.target"
         ];
 
+        # prevent problems with MemoryDenyWriteExecute
+        environment.PYTHON_JIT = "0";
+
         unitConfig.RequiresMountsFor = "%f";
 
         serviceConfig =
@@ -211,6 +214,35 @@ in
             } %f";
             # if the service is stopped before scrub end, cancel it
             ExecStop = "${utils.escapeSystemdExecArg btrfsCancelCmd} %f";
+            # hardening
+            # required for starting/cancelling the scrub operation
+            CapabilityBoundingSet = [
+              "CAP_SYS_ADMIN"
+              "CAP_DAC_READ_SEARCH"
+            ];
+            NoNewPrivileges = true;
+            # no ProtectSystem/ProtectHome since the path to be scrubbed can refer to a device,
+            # which in turn might be mounted there and mounting it read-only prevents scrubbing
+            StateDirectory = "btrfs"; # contains progress information
+            PrivateNetwork = true;
+            ProtectHostname = true;
+            ProtectClock = true;
+            ProtectKernelModules = true;
+            ProtectKernelLogs = true;
+            ProtectControlGroups = true;
+            RestrictAddressFamilies = [ "AF_UNIX" ]; # used internally for communication
+            LockPersonality = true;
+            MemoryDenyWriteExecute = true;
+            RestrictRealtime = true;
+            RestrictSUIDSGID = true;
+            PrivateMounts = true;
+            SystemCallFilter = [
+              "@system-service"
+              "~@mount"
+            ];
+            SystemCallArchitectures = "native";
+            # no ProtectKernelTunables since /sys/fs/btrfs access is required
+            # no User= since written files have to be accessible by scrub commands run manually
           };
       };
 
