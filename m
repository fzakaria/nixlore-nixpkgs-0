From: "Rane" <rane+git@junkyard.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xen: work around ExecStart issue on dom0 disk backend
Date: Tue, 23 Dec 2025 06:08:06 +0000
Message-ID: <473503.patch.d94b5478c467@nixpkgs.nixlore.dev>
In-Reply-To: <473503@nixpkgs.nixlore.dev>
References: <473503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473503/commits/d94b5478c467b3403bf8344b262c3fc40b961f91
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a62774c4c46b725966edf2446760598809c7dd7)
---
 nixos/modules/virtualisation/xen-dom0.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
index 014fb864da80..ba4b92779197 100644
--- a/nixos/modules/virtualisation/xen-dom0.nix
+++ b/nixos/modules/virtualisation/xen-dom0.nix
@@ -907,13 +907,17 @@ in
           wantedBy = [ "multi-user.target" ];
           serviceConfig = {
             PIDFile = cfg.qemu.pidFile;
-            ExecStart = ''
-              ${cfg.qemu.package}/${cfg.qemu.package.qemu-system-i386} \
-              -xen-domid 0 -xen-attach -name dom0 -nographic -M xenpv \
-              -daemonize -monitor /dev/null -serial /dev/null -parallel \
-              /dev/null -nodefaults -no-user-config -pidfile \
-              ${cfg.qemu.pidFile}
-            '';
+            overrideStrategy = "asDropin";
+            ExecStart = [
+              ""
+              ''
+                ${cfg.qemu.package}/${cfg.qemu.package.qemu-system-i386} \
+                -xen-domid 0 -xen-attach -name dom0 -nographic -M xenpv \
+                -daemonize -monitor /dev/null -serial /dev/null -parallel \
+                /dev/null -nodefaults -no-user-config -pidfile \
+                ${cfg.qemu.pidFile}
+              ''
+            ];
           };
         };
 
