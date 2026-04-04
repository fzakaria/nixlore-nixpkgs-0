From: "Nikita" <admin@data-solution.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lock-kernel-modules: filter built-in pseudo-filesystems
Date: Sat, 04 Apr 2026 17:06:52 +0000
Message-ID: <506678.patch.373233d175b1@nixpkgs.nixlore.dev>
In-Reply-To: <506678@nixpkgs.nixlore.dev>
References: <506678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506678/commits/373233d175b18d8e6a65e0bbc63061359e8765f7
X-GitHub-Login: nikzasel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

security.lockKernelModules adds every fileSystems.*.fsType to
boot.kernelModules so filesystem modules are loaded before the lock.
However, pseudo-filesystems like tmpfs, ramfs, proc, sysfs, devtmpfs
and devpts are always compiled into the kernel (never loadable modules),
so modprobe fails with 'Failed to find module' warnings from
systemd-modules-load.service.

This commonly triggers when users harden /tmp and /var/tmp as tmpfs
mounts while also enabling security.lockKernelModules.

Filter out the same specialFSTypes already defined in
nixos/modules/tasks/filesystems.nix before adding to boot.kernelModules.
---
 .../modules/security/lock-kernel-modules.nix  | 44 +++++++++++++------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/security/lock-kernel-modules.nix b/nixos/modules/security/lock-kernel-modules.nix
index 43829c002898..729468c0cda5 100644
--- a/nixos/modules/security/lock-kernel-modules.nix
+++ b/nixos/modules/security/lock-kernel-modules.nix
@@ -18,19 +18,37 @@
   };
 
   config = lib.mkIf config.security.lockKernelModules {
-    boot.kernelModules = lib.concatMap (
-      x:
-      lib.optionals (x.device != null) (
-        if x.fsType == "vfat" then
-          [
-            "vfat"
-            "nls-cp437"
-            "nls-iso8859-1"
-          ]
-        else
-          [ x.fsType ]
-      )
-    ) config.system.build.fileSystems;
+    boot.kernelModules =
+      let
+        # Pseudo-filesystems that are always built into the kernel (CONFIG_TMPFS=y,
+        # CONFIG_PROC_FS=y, etc.) and are never loadable modules.  Passing them to
+        # modprobe causes "Failed to find module 'tmpfs'" warnings from
+        # systemd-modules-load.service.
+        # This list mirrors `specialFSTypes` in tasks/filesystems.nix.
+        builtinFS = [
+          "proc"
+          "sysfs"
+          "tmpfs"
+          "ramfs"
+          "devtmpfs"
+          "devpts"
+        ];
+      in
+      lib.filter (m: !builtins.elem m builtinFS) (
+        lib.concatMap (
+          x:
+          lib.optionals (x.device != null) (
+            if x.fsType == "vfat" then
+              [
+                "vfat"
+                "nls-cp437"
+                "nls-iso8859-1"
+              ]
+            else
+              [ x.fsType ]
+          )
+        ) config.system.build.fileSystems
+      );
 
     systemd.services.disable-kernel-module-loading = {
       description = "Disable kernel module loading";
