From: "Klaus Frank" <2544867+agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p2pool: Fix syscall filter logic error
Date: Tue, 01 Dec 2026 02:50:29 +0000
Message-ID: <595917.patch.3a268d371cf1@nixpkgs.nixlore.dev>
In-Reply-To: <595917@nixpkgs.nixlore.dev>
References: <595917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595917/commits/3a268d371cf10c2331ee016f90a0059ded16f81b
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nixos SystemCallFilter and CapabilityBondingSet are defined as lists but get tempalted out as individual lines.

This means that each entry needs to be prefixed with "~" as it'll be the beginning of the list of these attributes for systemd.

In native systemd when a list is passed to a single Key only the very first item needs to be prefixed with "~".

Because of this bug the intended hardening measures were noops and generated warnings in the journal on each unit startup.
---
 nixos/modules/services/networking/p2pool.nix | 59 ++++++++++----------
 1 file changed, 30 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/networking/p2pool.nix b/nixos/modules/services/networking/p2pool.nix
index 15bcbe22b17d..7055c76a1ea6 100644
--- a/nixos/modules/services/networking/p2pool.nix
+++ b/nixos/modules/services/networking/p2pool.nix
@@ -234,40 +234,41 @@ in
           "ipv4:udp"
           "ipv6:udp"
         ];
+
         CapabilityBoundingSet = [
           "~CAP_BLOCK_SUSPEND"
-          "CAP_BPF"
-          "CAP_CHOWN"
-          "CAP_MKNOD"
-          "CAP_NET_RAW"
-          "CAP_PERFMON"
-          "CAP_SYS_BOOT"
-          "CAP_SYS_CHROOT"
-          "CAP_SYS_MODULE"
-          "CAP_SYS_PACCT"
-          "CAP_SYS_PTRACE"
-          "CAP_SYS_TIME"
-          "CAP_SYSLOG"
-          "CAP_WAKE_ALARM"
+          "~CAP_BPF"
+          "~CAP_CHOWN"
+          "~CAP_MKNOD"
+          "~CAP_NET_RAW"
+          "~CAP_PERFMON"
+          "~CAP_SYS_BOOT"
+          "~CAP_SYS_CHROOT"
+          "~CAP_SYS_MODULE"
+          "~CAP_SYS_PACCT"
+          "~CAP_SYS_PTRACE"
+          "~CAP_SYS_TIME"
+          "~CAP_SYSLOG"
+          "~CAP_WAKE_ALARM"
         ];
         SystemCallFilter = [
           "~@chown:EPERM"
-          "@clock:EPERM"
-          "@cpu-emulation:EPERM"
-          "@debug:EPERM"
-          "@keyring:EPERM"
-          "@memlock:EPERM"
-          "@module:EPERM"
-          "@mount:EPERM"
-          "@obsolete:EPERM"
-          "@pkey:EPERM"
-          "@privileged:EPERM"
-          "@raw-io:EPERM"
-          "@reboot:EPERM"
-          "@sandbox:EPERM"
-          "@setuid:EPERM"
-          "@swap:EPERM"
-          "@timer:EPERM"
+          "~@clock:EPERM"
+          "~@cpu-emulation:EPERM"
+          "~@debug:EPERM"
+          "~@keyring:EPERM"
+          "~@memlock:EPERM"
+          "~@module:EPERM"
+          "~@mount:EPERM"
+          "~@obsolete:EPERM"
+          "~@pkey:EPERM"
+          "~@privileged:EPERM"
+          "~@raw-io:EPERM"
+          "~@reboot:EPERM"
+          "~@sandbox:EPERM"
+          "~@setuid:EPERM"
+          "~@swap:EPERM"
+          "~@timer:EPERM"
         ];
       };
     };
