From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/beszel.agent: only allow /dev/zfs for zfs monitoring
Date: Wed, 08 Apr 2026 22:23:42 +0000
Message-ID: <508090.patch.fdc339634978@nixpkgs.nixlore.dev>
In-Reply-To: <508090@nixpkgs.nixlore.dev>
References: <508090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508090/commits/fdc3396349781c0dc2b495b6a320f62918bd63f6
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zfs commands only need the control device, so list it in
DeviceAllow instead of disabling PrivateDevices, as syncoid does.
PrivateUsers still has to go: zfs commands fail inside a user
namespace since zfs 2.2.
---
 nixos/modules/services/monitoring/beszel-agent.nix |  5 +++--
 nixos/tests/beszel.nix                             | 12 ++++++++++++
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
index 2196bd26353a..dda4e96306c1 100644
--- a/nixos/modules/services/monitoring/beszel-agent.nix
+++ b/nixos/modules/services/monitoring/beszel-agent.nix
@@ -67,7 +67,7 @@ let
       map (device: "${device} r") cfg.smartmon.deviceAllow
     )
     ++ lib.optionals (!cfg.smartmon.enable || cfg.smartmon.deviceAllow != [ ]) (
-      collectorAttrs "deviceAllow"
+      collectorAttrs "deviceAllow" ++ lib.optionals config.boot.zfs.enabled [ "/dev/zfs rw" ]
     );
 
   serviceCapabilities =
@@ -282,8 +282,9 @@ in
 
         LockPersonality = true;
         NoNewPrivileges = !cfg.smartmon.enable;
-        PrivateDevices = !cfg.smartmon.enable && !config.boot.zfs.enabled && !gpuNeedsDevices;
+        PrivateDevices = !cfg.smartmon.enable && !gpuNeedsDevices;
         PrivateTmp = true;
+        # zfs commands fail inside a user namespace since zfs 2.2, see syncoid.nix
         PrivateUsers =
           !cfg.smartmon.enable
           && !config.boot.zfs.enabled
diff --git a/nixos/tests/beszel.nix b/nixos/tests/beszel.nix
index 8fd9fc79dd5a..d39c5c6042a8 100644
--- a/nixos/tests/beszel.nix
+++ b/nixos/tests/beszel.nix
@@ -88,6 +88,12 @@
           };
         };
 
+        specialisation."zfs".configuration = {
+          networking.hostId = "8425e349";
+          boot.supportedFilesystems = [ "zfs" ];
+          services.beszel.agent.enable = true;
+        };
+
         specialisation."gpu-skipped".configuration = {
           services.beszel.agent = {
             enable = true;
@@ -186,6 +192,12 @@
         assert "DeviceAllow=/dev/nvme0 r" in smartmon, smartmon
         assert "DeviceAllow=char-drm rw" in smartmon, smartmon
 
+        # zfs only gets /dev/zfs, but needs the host user namespace
+        zfs = agentHost.succeed("cat ${gpuUnit "zfs"}")
+        assert "PrivateDevices=true" in zfs, zfs
+        assert "DeviceAllow=/dev/zfs rw" in zfs, zfs
+        assert "PrivateUsers=false" in zfs, zfs
+
         # SKIP_GPU wins over an explicitly configured collector
         skipped = agentHost.succeed("cat ${gpuUnit "gpu-skipped"}")
         assert "PrivateDevices=true" in skipped, skipped
