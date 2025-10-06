From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: forceMbr -> force
Date: Mon, 06 Oct 2025 13:50:15 +0000
Message-ID: <449144.patch.3fbc40c0ace5@nixpkgs.nixlore.dev>
In-Reply-To: <449144@nixpkgs.nixlore.dev>
References: <449144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449144/commits/3fbc40c0ace5094b74d60cf267008fe35b5e0f0f
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/limine/limine-install.py     |  6 +++---
 nixos/modules/system/boot/loader/limine/limine.nix  | 13 ++++++++++---
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 8cbb55c6a762..f4a4245f141c 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -630,15 +630,15 @@ def install_bootloader() -> None:
         if config('partitionIndex'):
             limine_deploy_args.append(str(config('partitionIndex')))
 
-        if config('forceMbr'):
-            limine_deploy_args.append('--force-mbr')
+        if config('force'):
+            limine_deploy_args.append('--force')
 
         try:
             subprocess.run(limine_deploy_args)
         except:
             raise Exception(
                 'Failed to deploy BIOS stage 1 Limine bootloader!\n' +
-                'You might want to try enabling the `boot.loader.limine.forceMbr` option.')
+                'You might want to try enabling the `boot.loader.limine.force` option.')
 
     print("removing unused boot files...")
     for path in paths:
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 4bd7bb2ece0c..0c38e92f96a7 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -22,7 +22,7 @@ let
       biosSupport = cfg.biosSupport;
       biosDevice = cfg.biosDevice;
       partitionIndex = cfg.partitionIndex;
-      forceMbr = cfg.forceMbr;
+      force = cfg.force;
       enrollConfig = cfg.enrollConfig;
       style = cfg.style;
       maxGenerations = if cfg.maxGenerations == null then 0 else cfg.maxGenerations;
@@ -43,6 +43,13 @@ in
     inherit (pkgs.limine.meta) maintainers;
   };
 
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "boot" "loader" "limine" "forceMbr" ]
+      [ "boot" "loader" "limine" "force" ]
+    )
+  ];
+
   options.boot.loader.limine = {
     enable = lib.mkEnableOption "the Limine Bootloader";
     package = lib.mkPackageOption pkgs "limine" { };
@@ -169,9 +176,9 @@ in
       '';
     };
 
-    forceMbr = lib.mkEnableOption null // {
+    force = lib.mkEnableOption null // {
       description = ''
-        Force MBR detection to work even if the safety checks fail, use absolutely only if necessary!
+        Force installation even if the safety checks fail, use absolutely only if necessary!
       '';
     };
 
