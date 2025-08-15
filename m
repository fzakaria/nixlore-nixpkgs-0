From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netdata: make package more aligned with upstream
Date: Fri, 15 Aug 2025 14:27:47 +0000
Message-ID: <433994.patch.4e237f4152ce@nixpkgs.nixlore.dev>
In-Reply-To: <433994@nixpkgs.nixlore.dev>
References: <433994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433994/commits/4e237f4152ce0723d88f9d83a2a1a7cb60a622ab
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by:    @norpl <2230917+norpol@users.noreply.github.com>
Co-authored-by:    Ryan Horiguchi <ryan.horiguchi@gmail.com>
---
 nixos/modules/services/monitoring/netdata.nix | 24 +++++++++++++++----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 24abc3d9ac12..7d48444845e8 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -292,6 +292,7 @@ in
       };
     };
 
+    # nix repackaged variant of https://github.com/netdata/netdata/blob/826d60df4287c0e3b2798c456c103f024d8c46c3/system/systemd/netdata.service.in
     systemd.services.netdata = {
       description = "Real time performance monitoring";
       after = [
@@ -335,19 +336,18 @@ in
         config.environment.etc."netdata/conf.d".source
       ];
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/netdata -P /run/netdata/netdata.pid -D -c /etc/netdata/netdata.conf";
+        LogNamespace = lib.optionalAttrs (cfg.package.withSystemdJournal) "netdata";
+        ExecStart = "${cfg.package}/bin/netdata -D";
         ExecReload = "${pkgs.util-linux}/bin/kill -s HUP -s USR1 -s USR2 $MAINPID";
-        ExecStartPost = pkgs.writeShellScript "wait-for-netdata-up" ''
-          while [ "$(${cfg.package}/bin/netdatacli ping)" != pong ]; do sleep 0.5; done
-        '';
-
         TimeoutStopSec = cfg.deadlineBeforeStopSec;
+        CPUSchedulingPolicy = "batch";
         Restart = "on-failure";
         # User and group
         User = cfg.user;
         Group = cfg.group;
         # Performance
         LimitNOFILE = "30000";
+        Nice = 0;
         # Runtime directory and mode
         RuntimeDirectory = "netdata";
         RuntimeDirectoryMode = "0750";
@@ -390,6 +390,20 @@ in
         PrivateTmp = true;
         ProtectControlGroups = true;
         PrivateMounts = true;
+        ReadWriteDirectories = lib.optional config.services.postfix.enable [
+          "-/var/spool/postfix/maildrop"
+        ];
+        # https://github.com/netdata/netdata/issues/14238
+        BindReadOnlyPaths = map (p: "-/proc/" + p) [
+          "cpuinfo"
+          "diskstats"
+          "loadavg"
+          "meminfo"
+          "slabinfo"
+          "stat"
+          "swapsstat"
+          "uptime"
+        ];
       }
       // (lib.optionalAttrs (cfg.claimTokenFile != null) {
         LoadCredential = [
