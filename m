From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/system76-scheduler: sandbox the daemon
Date: Mon, 23 Nov 2026 20:43:20 +0000
Message-ID: <592250.patch.1c11911a7db6@nixpkgs.nixlore.dev>
In-Reply-To: <592250@nixpkgs.nixlore.dev>
References: <592250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592250/commits/1c11911a7db602c7e1272b377245bfa2a0ccab31
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`system76-scheduler.service` had no sandbox and scored 9.6 UNSAFE in `systemd-analyze security`. COSMIC enables it by default.

Add only the options that keep priority changes, the PipeWire watcher and bcc's execsnoop working. The score drops to 5.2 MEDIUM.

Assisted-By: Claude Opus 5.5
---
 .../services/desktops/system76-scheduler.nix  | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
index 379e4a78c9e3..fa0de1fe981f 100644
--- a/nixos/modules/services/desktops/system76-scheduler.nix
+++ b/nixos/modules/services/desktops/system76-scheduler.nix
@@ -300,6 +300,52 @@ in
         BusName = "com.system76.Scheduler";
         ExecStart = "${cfg.package}/bin/system76-scheduler daemon";
         ExecReload = "${cfg.package}/bin/system76-scheduler daemon reload";
+
+        PrivateTmp = true;
+        PrivateDevices = true;
+        NoNewPrivileges = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_NETLINK"
+        ];
+        IPAddressDeny = "any";
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        SystemCallArchitectures = "native";
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        UMask = "0077";
+        CapabilityBoundingSet = [
+          "~CAP_AUDIT_CONTROL"
+          "~CAP_AUDIT_READ"
+          "~CAP_AUDIT_WRITE"
+          "~CAP_BLOCK_SUSPEND"
+          "~CAP_CHOWN"
+          "~CAP_FSETID"
+          "~CAP_SETFCAP"
+          "~CAP_IPC_LOCK"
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
+          "~CAP_SYS_RAWIO"
+          "~CAP_SYS_TIME"
+          "~CAP_SYS_TTY_CONFIG"
+          "~CAP_WAKE_ALARM"
+        ];
       };
     };
 
