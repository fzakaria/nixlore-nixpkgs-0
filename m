From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system76: sandbox the power daemon
Date: Mon, 23 Nov 2026 20:05:08 +0000
Message-ID: <592239.patch.64ad65a8ac77@nixpkgs.nixlore.dev>
In-Reply-To: <592239@nixpkgs.nixlore.dev>
References: <592239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592239/commits/64ad65a8ac77be2480ecf0ab318fb71cdfb9a05f
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`system76-power.service` had no sandbox and scored 9.6 UNSAFE in `systemd-analyze security`. COSMIC enables it by default.

Add only the options that leave the daemon's hardware access alone. It still needs `root`, `/etc`, `/proc/sys`, `/sys`, `/dev` and module loading. The score drops to 5.2 MEDIUM.

Assisted-By: Claude Opus 5.5
---
 nixos/modules/hardware/system-76.nix | 42 ++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/nixos/modules/hardware/system-76.nix b/nixos/modules/hardware/system-76.nix
index 52a5d9acc5a3..0067eec7e669 100644
--- a/nixos/modules/hardware/system-76.nix
+++ b/nixos/modules/hardware/system-76.nix
@@ -69,6 +69,48 @@ let
         Restart = "on-failure";
         Type = "dbus";
         BusName = "com.system76.PowerDaemon";
+
+        ProtectHome = true;
+        PrivateTmp = true;
+        NoNewPrivileges = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_NETLINK"
+        ];
+        IPAddressDeny = "any";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        SystemCallArchitectures = "native";
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        CapabilityBoundingSet = [
+          "~CAP_AUDIT_CONTROL"
+          "~CAP_AUDIT_READ"
+          "~CAP_AUDIT_WRITE"
+          "~CAP_BLOCK_SUSPEND"
+          "~CAP_KILL"
+          "~CAP_LEASE"
+          "~CAP_LINUX_IMMUTABLE"
+          "~CAP_MAC_ADMIN"
+          "~CAP_MAC_OVERRIDE"
+          "~CAP_MKNOD"
+          "~CAP_NET_BIND_SERVICE"
+          "~CAP_NET_BROADCAST"
+          "~CAP_NET_RAW"
+          "~CAP_SETGID"
+          "~CAP_SETPCAP"
+          "~CAP_SETUID"
+          "~CAP_SYS_BOOT"
+          "~CAP_SYS_CHROOT"
+          "~CAP_SYS_PACCT"
+          "~CAP_SYS_PTRACE"
+          "~CAP_SYS_TIME"
+          "~CAP_SYS_TTY_CONFIG"
+          "~CAP_WAKE_ALARM"
+        ];
       };
       wantedBy = [ "multi-user.target" ];
     };
