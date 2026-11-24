From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/fail2ban: tighten systemd sandbox
Date: Tue, 24 Nov 2026 00:05:24 +0000
Message-ID: <592334.patch.e36b8da0443a@nixpkgs.nixlore.dev>
In-Reply-To: <592334@nixpkgs.nixlore.dev>
References: <592334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592334/commits/e36b8da0443a7a61090a50ae7a1276ed012a6adc
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fail2ban runs as root and parses log lines that attackers control. Add a system call filter, restrict socket families to Unix, IP and netlink, and lock namespaces, personality, realtime scheduling, the clock, kernel logs and other users' processes. Blocked system calls return EPERM so a custom action fails with a logged error.

The score in systemd-analyze security drops from 5.8 MEDIUM to 2.4 OK.

Ref: NixOS/nixpkgs#377827

Assisted-By: Claude Code Opus 5.5
---
 nixos/modules/services/security/fail2ban.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 0d4ebc3dd956..f6b21b6c9ba7 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -411,6 +411,22 @@ in
         ProtectKernelTunables = true;
         ProtectKernelModules = true;
         ProtectControlGroups = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectProc = "invisible";
+        LockPersonality = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [ "@system-service" ];
+        SystemCallErrorNumber = "EPERM";
       };
     };
 
