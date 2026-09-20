From: "sinanmohd" <sinan@sinanmohd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/seatd: harden systemd service
Date: Sun, 20 Sep 2026 01:35:39 +0000
Message-ID: <565100.patch.dc869a37657f@nixpkgs.nixlore.dev>
In-Reply-To: <565100@nixpkgs.nixlore.dev>
References: <565100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565100/commits/dc869a37657f5d64e829f7b9c346f87d2b6133cf
X-GitHub-Login: sinanmohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/seatd.nix | 54 ++++++++++++++++++++++-
 1 file changed, 53 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/seatd.nix b/nixos/modules/services/desktops/seatd.nix
index 939b9f338af9..f122ac78f756 100644
--- a/nixos/modules/services/desktops/seatd.nix
+++ b/nixos/modules/services/desktops/seatd.nix
@@ -55,8 +55,60 @@ in
         NotifyAccess = "all";
         SyslogIdentifier = "seatd";
         ExecStart = "${lib.getExe' pkgs.s6 "s6-notify-socket-from-fd"} ${pkgs.seatd.bin}/bin/seatd -n 1 -u ${cfg.user} -g ${cfg.group} -l ${cfg.logLevel}";
-        RestartSec = 1;
         Restart = "always";
+        RestartSec = 1;
+
+        # Filesystem lockdown
+        ProtectHome = true;
+        ProtectSystem = "strict";
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        PrivateTmp = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        UMask = "0077";
+
+        # Privilege escalation
+        NoNewPrivileges = true;
+        RestrictSUIDSGID = true;
+
+        # Network
+        PrivateNetwork = true;
+        IPAddressDeny = "any";
+
+        # System call interfaces
+        SystemCallFilter = [
+          "@system-service"
+          "~@resources"
+        ];
+        SystemCallErrorNumber = "EPERM";
+        SystemCallArchitectures = "native";
+
+        # Kernel
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        LockPersonality = true;
+
+        # Namespaces
+        RestrictNamespaces = true;
+
+        # Service capabilities
+        CapabilityBoundingSet = "CAP_SYS_ADMIN CAP_CHOWN CAP_SYS_TTY_CONFIG CAP_DAC_OVERRIDE";
+        RestrictAddressFamilies = "AF_UNIX";
+        RestrictRealtime = true;
+        MemoryDenyWriteExecute = true;
+        ProtectClock = true;
+        ProtectHostname = true;
+
+        # Devices
+        DevicePolicy = "strict";
+        DeviceAllow = [
+          "char-/dev/console rw"
+          "char-drm rw"
+          "char-input rw"
+          "char-tty rw"
+          "/dev/null rw"
+        ];
       };
     };
   };
