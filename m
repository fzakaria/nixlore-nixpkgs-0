From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zfs: fix missing systemd-udev-settle dependency
Date: Mon, 08 Jun 2026 17:26:12 +0000
Message-ID: <529602.patch.b184d3094f8a@nixpkgs.nixlore.dev>
In-Reply-To: <529602@nixpkgs.nixlore.dev>
References: <529602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529602/commits/b184d3094f8a0e0d9f6f9f79976e2c011d2e767d
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 91df1388a191..51aa7369290b 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -942,11 +942,17 @@ in
           map createImportService' dataPools
           ++ map createSyncService allPools
           ++ map createZfsService [
-            "zfs-mount"
             "zfs-share"
             "zfs-zed"
           ]
-        );
+        )
+        // {
+          zfs-mount = {
+            after = [ "systemd-modules-load.service" ];
+            wantedBy = [ "zfs.target" ];
+            serviceConfig.ExecStartPre = "-${lib.getExe' pkgs.systemd "udevadm"} settle --timeout=180";
+          };
+        };
 
       systemd.targets.zfs-import.wantedBy = [ "zfs.target" ];
 
