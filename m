From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/limine: add enableNg option to use limine-install-ng
Date: Tue, 17 Nov 2026 13:14:09 +0000
Message-ID: <589509.patch.6a9ce5a7b0c1@nixpkgs.nixlore.dev>
In-Reply-To: <589509@nixpkgs.nixlore.dev>
References: <589509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589509/commits/6a9ce5a7b0c104eaf1acd15a65e61b6c6078b8dd
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 .../manual/release-notes/rl-2705.section.md   |  2 +-
 .../system/boot/loader/limine/limine.nix      | 50 ++++++++++++++-----
 nixos/tests/all-tests.nix                     |  2 +-
 nixos/tests/limine/default.nix                | 33 ++++++++----
 4 files changed, 64 insertions(+), 23 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 9f51955a14f9..afa29e9a8f53 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -27,4 +27,4 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 7c2db76d6c3e..26cb86dfc619 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -50,8 +50,12 @@ let
       inherit (config.system.nixos) distroName;
       inherit globalConfig;
       inherit (cfg.style) wallpapers;
-      nixPath = config.nix.package;
-      efiBootMgrPath = if cfg.efiSupport then pkgs.efibootmgr else null;
+      nixPath = if cfg.enableNg then null else config.nix.package;
+      efiBootMgrPath =
+        if cfg.efiSupport && efi.canTouchEfiVariables && !cfg.efiInstallAsRemovable then
+          pkgs.efibootmgr
+        else
+          null;
       liminePath = cfg.package;
       efiMountPoint = efi.efiSysMountPoint;
       fileSystems = config.fileSystems;
@@ -59,7 +63,11 @@ let
       canTouchEfiVariables = efi.canTouchEfiVariables;
       efiSupport = cfg.efiSupport;
       efiRemovable = cfg.efiInstallAsRemovable;
-      secureBoot = cfg.secureBoot;
+      efiBootFile =
+        if cfg.efiSupport then "BOOT${lib.toUpper pkgs.stdenv.hostPlatform.efiArch}.EFI" else null;
+      secureBoot = cfg.secureBoot // {
+        sbctl = if cfg.secureBoot.enable then cfg.secureBoot.sbctl else null;
+      };
       biosSupport = cfg.biosSupport;
       biosDevice = cfg.biosDevice;
       partitionIndex = cfg.partitionIndex;
@@ -91,6 +99,16 @@ in
     enable = lib.mkEnableOption "the Limine Bootloader";
     package = lib.mkPackageOption pkgs "limine" { };
 
+    enableNg = lib.mkEnableOption null // {
+      description = ''
+        Whether to install Limine with `limine-install-ng`, a Rust rewrite of
+        the Python installer that does not need Python at install time.
+
+        The Python installer is deprecated and will be removed once
+        `limine-install-ng` becomes the default.
+      '';
+    };
+
     enableEditor = lib.mkEnableOption null // {
       description = ''
         Whether to allow editing the boot entries before booting them.
@@ -219,7 +237,7 @@ in
 
     partitionIndex = lib.mkOption {
       default = null;
-      type = lib.types.nullOr lib.types.int;
+      type = lib.types.nullOr lib.types.ints.positive;
       description = ''
         The 1-based index of the dedicated partition for limine's second stage.
       '';
@@ -517,6 +535,10 @@ in
           assertion = cfg.efiSupport || cfg.biosSupport;
           message = "Both UEFI support and BIOS support for Limine are disabled, this will result in an unbootable system";
         }
+        {
+          assertion = cfg.biosSupport -> pkgs.stdenv.hostPlatform.isx86;
+          message = "Limine BIOS support is only available on x86 platforms";
+        }
       ];
 
       boot.loader.grub.enable = lib.mkDefault false;
@@ -527,14 +549,18 @@ in
         boot.loader.id = "limine";
         build.installBootLoader =
           let
-            install = pkgs.replaceVarsWith {
-              src = ./limine-install.py;
-              isExecutable = true;
-              replacements = {
-                python3 = pkgs.python3.withPackages (python-packages: [ python-packages.psutil ]);
-                configPath = limineInstallConfig;
-              };
-            };
+            install =
+              if cfg.enableNg then
+                "${lib.getExe pkgs.limine-install-ng} ${limineInstallConfig}"
+              else
+                pkgs.replaceVarsWith {
+                  src = ./limine-install.py;
+                  isExecutable = true;
+                  replacements = {
+                    python3 = pkgs.python3.withPackages (python-packages: [ python-packages.psutil ]);
+                    configPath = limineInstallConfig;
+                  };
+                };
 
             final = pkgs.writeScript "limine-install.sh" ''
               #!${pkgs.runtimeShell}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76c5ae0e6fc3..1a5790fe9cd5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1047,7 +1047,7 @@ in
   lightdm = runTest ./lightdm.nix;
   lighttpd = runTest ./lighttpd.nix;
   limesurvey = runTest ./limesurvey.nix;
-  limine = import ./limine { inherit runTest; };
+  limine = import ./limine { inherit lib runTest; };
   linkding = runTest ./web-apps/linkding.nix;
   linkding-postgres = runTest ./web-apps/linkding-postgres.nix;
   linkwarden = runTest ./web-apps/linkwarden.nix;
diff --git a/nixos/tests/limine/default.nix b/nixos/tests/limine/default.nix
index 034fccd23a21..35eddeed4759 100644
--- a/nixos/tests/limine/default.nix
+++ b/nixos/tests/limine/default.nix
@@ -1,13 +1,28 @@
 {
+  lib,
   runTest,
 }:
-{
-  additionalFiles = runTest ./additional-files.nix;
-  bios = runTest ./bios.nix;
-  checksum = runTest ./checksum.nix;
-  secureBoot = runTest ./secure-boot.nix;
-  specialisations = runTest ./specialisations.nix;
-  stableEntry = runTest ./stable-entry.nix;
-  uefi = runTest ./uefi.nix;
-  distroName = runTest ./distroName.nix;
+let
+  tests = {
+    additionalFiles = ./additional-files.nix;
+    bios = ./bios.nix;
+    checksum = ./checksum.nix;
+    secureBoot = ./secure-boot.nix;
+    specialisations = ./specialisations.nix;
+    stableEntry = ./stable-entry.nix;
+    uefi = ./uefi.nix;
+    distroName = ./distroName.nix;
+  };
+in
+lib.mapAttrs (_: runTest) tests
+// {
+  # The same tests, installed with limine-install-ng.
+  ng = lib.mapAttrs (
+    name: test:
+    runTest {
+      imports = [ test ];
+      name = lib.mkForce "${name}-ng";
+      defaults.boot.loader.limine.enableNg = true;
+    }
+  ) tests;
 }
