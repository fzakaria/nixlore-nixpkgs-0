From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/limine: support removable + variable dual install
Date: Fri, 27 Nov 2026 11:29:19 +0000
Message-ID: <594066.patch.0d753575b4b4@nixpkgs.nixlore.dev>
In-Reply-To: <594066@nixpkgs.nixlore.dev>
References: <594066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594066/commits/0d753575b4b470e9a40f1f1861e3c5fef0fc6b77
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't skip the "normal" EFI boot entry install when canTouchEfiVariables
and efiInstallAsRemovable are both set.
This is the default behavior for other bootloaders, such as systemd-boot
and Windows.
It allows for more robust multi-boot setups, where multiple OS installs
may overwrite each other's "removable" bootloader, while remaining
resilient to firmware that forgets boot entries.
---
 .../boot/loader/limine/limine-install.py      | 172 ++++++++++--------
 .../system/boot/loader/limine/limine.nix      |   6 +-
 nixos/tests/limine/default.nix                |   2 +
 nixos/tests/limine/uefi-dual.nix              |  50 +++++
 nixos/tests/limine/uefi-removable.nix         |  26 +++
 .../li/limine-install-ng/src/install/mod.rs   |  27 +--
 6 files changed, 187 insertions(+), 96 deletions(-)
 create mode 100644 nixos/tests/limine/uefi-dual.nix
 create mode 100644 nixos/tests/limine/uefi-removable.nix

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 65d6a1ca434f..b12d76d45fe7 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -649,13 +649,27 @@ def install_bootloader() -> None:
             raise Exception(f"Unsupported CPU family: {cpu_family}")
 
         efi_path = os.path.join(str(config("liminePath")), "share", "limine", boot_file)
-        dest_path = os.path.join(
+        dest_default = os.path.join(
             str(config("efiMountPoint")),
             "efi",
-            "boot" if config("efiRemovable") else "limine",
+            "limine",
+            boot_file,
+        )
+        dest_removable = os.path.join(
+            str(config("efiMountPoint")),
+            "efi",
+            "boot",
             boot_file,
         )
 
+        # When installing to both locations,
+        # we want both binaries to be identical.
+        # To ensure this when using secure boot,
+        # sign one copy first, then copy the result over.
+        if config("canTouchEfiVariables") or not config("efiRemovable"):
+            dest_path = dest_default
+        else:
+            dest_path = dest_removable
         copy_file(efi_path, dest_path)
 
         if config("enrollConfig"):
@@ -727,94 +741,92 @@ def install_bootloader() -> None:
                         )
                         sys.exit(1)
 
+        if config("canTouchEfiVariables") and config("efiRemovable"):
+            copy_file(dest_default, dest_removable)
+
         if not config("efiRemovable") and not config("canTouchEfiVariables"):
             print(
                 "warning: boot.loader.efi.canTouchEfiVariables is set to false while boot.loader.limine.efiInstallAsRemovable.\n  This may render the system unbootable."
             )
 
         if config("canTouchEfiVariables"):
-            if config("efiRemovable"):
-                print(
-                    "note: boot.loader.limine.efiInstallAsRemovable is true, no need to add EFI entry."
-                )
-            else:
-                efibootmgr = os.path.join(
-                    str(config("efiBootMgrPath")), "bin", "efibootmgr"
-                )
-                efi_partition = find_mounted_device(str(config("efiMountPoint")))
-                efi_disk = find_disk_device(efi_partition)
+            efibootmgr = os.path.join(
+                str(config("efiBootMgrPath")), "bin", "efibootmgr"
+            )
+            efi_partition = find_mounted_device(str(config("efiMountPoint")))
+            efi_disk = find_disk_device(efi_partition)
+
+            efibootmgr_output = subprocess.check_output(
+                [efibootmgr], stderr=subprocess.STDOUT, universal_newlines=True
+            )
+
+            # Check the output of `efibootmgr` to find if limine is already installed and present in the boot record
+            limine_boot_entry = None
+            if matches := re.findall(
+                r"Boot([0-9a-fA-F]{4})\*? Limine", efibootmgr_output
+            ):
+                limine_boot_entry = matches[0]
+
+            # If there's already a Limine entry, replace it
+            if limine_boot_entry:
+                boot_order = re.findall(
+                    r"BootOrder: ((?:[0-9a-fA-F]{4},?)*)", efibootmgr_output
+                )[0]
+                normalized_boot_order = boot_order.upper().split(",")
+                create_options = ["-C"]
+                if limine_boot_entry.upper() in normalized_boot_order:
+                    create_options = [
+                        "-c",
+                        "--index",
+                        str(normalized_boot_order.index(limine_boot_entry.upper())),
+                    ]
 
                 efibootmgr_output = subprocess.check_output(
-                    [efibootmgr], stderr=subprocess.STDOUT, universal_newlines=True
+                    [
+                        efibootmgr,
+                        "-b",
+                        limine_boot_entry,
+                        "-B",
+                    ],
+                    stderr=subprocess.STDOUT,
+                    universal_newlines=True,
                 )
 
-                # Check the output of `efibootmgr` to find if limine is already installed and present in the boot record
-                limine_boot_entry = None
-                if matches := re.findall(
-                    r"Boot([0-9a-fA-F]{4})\*? Limine", efibootmgr_output
-                ):
-                    limine_boot_entry = matches[0]
-
-                # If there's already a Limine entry, replace it
-                if limine_boot_entry:
-                    boot_order = re.findall(
-                        r"BootOrder: ((?:[0-9a-fA-F]{4},?)*)", efibootmgr_output
-                    )[0]
-                    normalized_boot_order = boot_order.upper().split(",")
-                    create_options = ["-C"]
-                    if limine_boot_entry.upper() in normalized_boot_order:
-                        create_options = [
-                            "-c",
-                            "--index",
-                            str(normalized_boot_order.index(limine_boot_entry.upper())),
-                        ]
-
-                    efibootmgr_output = subprocess.check_output(
-                        [
-                            efibootmgr,
-                            "-b",
-                            limine_boot_entry,
-                            "-B",
-                        ],
-                        stderr=subprocess.STDOUT,
-                        universal_newlines=True,
-                    )
-
-                    efibootmgr_output = subprocess.check_output(
-                        [
-                            efibootmgr,
-                            *create_options,
-                            "-b",
-                            limine_boot_entry,
-                            "-d",
-                            efi_disk,
-                            "-p",
-                            efi_partition.removeprefix(efi_disk).removeprefix("p"),
-                            "-l",
-                            f"\\efi\\limine\\{boot_file}",
-                            "-L",
-                            "Limine",
-                        ],
-                        stderr=subprocess.STDOUT,
-                        universal_newlines=True,
-                    )
-                else:
-                    efibootmgr_output = subprocess.check_output(
-                        [
-                            efibootmgr,
-                            "-c",
-                            "-d",
-                            efi_disk,
-                            "-p",
-                            efi_partition.removeprefix(efi_disk).removeprefix("p"),
-                            "-l",
-                            f"\\efi\\limine\\{boot_file}",
-                            "-L",
-                            "Limine",
-                        ],
-                        stderr=subprocess.STDOUT,
-                        universal_newlines=True,
-                    )
+                efibootmgr_output = subprocess.check_output(
+                    [
+                        efibootmgr,
+                        *create_options,
+                        "-b",
+                        limine_boot_entry,
+                        "-d",
+                        efi_disk,
+                        "-p",
+                        efi_partition.removeprefix(efi_disk).removeprefix("p"),
+                        "-l",
+                        f"\\efi\\limine\\{boot_file}",
+                        "-L",
+                        "Limine",
+                    ],
+                    stderr=subprocess.STDOUT,
+                    universal_newlines=True,
+                )
+            else:
+                efibootmgr_output = subprocess.check_output(
+                    [
+                        efibootmgr,
+                        "-c",
+                        "-d",
+                        efi_disk,
+                        "-p",
+                        efi_partition.removeprefix(efi_disk).removeprefix("p"),
+                        "-l",
+                        f"\\efi\\limine\\{boot_file}",
+                        "-L",
+                        "Limine",
+                    ],
+                    stderr=subprocess.STDOUT,
+                    universal_newlines=True,
+                )
 
     if config("biosSupport"):
         if cpu_family != "x86":
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 26cb86dfc619..c9512ba67c5c 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -51,11 +51,7 @@ let
       inherit globalConfig;
       inherit (cfg.style) wallpapers;
       nixPath = if cfg.enableNg then null else config.nix.package;
-      efiBootMgrPath =
-        if cfg.efiSupport && efi.canTouchEfiVariables && !cfg.efiInstallAsRemovable then
-          pkgs.efibootmgr
-        else
-          null;
+      efiBootMgrPath = if cfg.efiSupport && efi.canTouchEfiVariables then pkgs.efibootmgr else null;
       liminePath = cfg.package;
       efiMountPoint = efi.efiSysMountPoint;
       fileSystems = config.fileSystems;
diff --git a/nixos/tests/limine/default.nix b/nixos/tests/limine/default.nix
index 35eddeed4759..d32e70cae06f 100644
--- a/nixos/tests/limine/default.nix
+++ b/nixos/tests/limine/default.nix
@@ -11,6 +11,8 @@ let
     specialisations = ./specialisations.nix;
     stableEntry = ./stable-entry.nix;
     uefi = ./uefi.nix;
+    uefiDual = ./uefi-dual.nix;
+    uefiRemovable = ./uefi-removable.nix;
     distroName = ./distroName.nix;
   };
 in
diff --git a/nixos/tests/limine/uefi-dual.nix b/nixos/tests/limine/uefi-dual.nix
new file mode 100644
index 000000000000..c6f4f0d361b3
--- /dev/null
+++ b/nixos/tests/limine/uefi-dual.nix
@@ -0,0 +1,50 @@
+{ lib, pkgs, ... }:
+{
+  name = "uefiDual";
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
+  meta.platforms = [
+    "aarch64-linux"
+    "i686-linux"
+    "x86_64-linux"
+  ];
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+
+      environment.systemPackages = [ pkgs.efibootmgr ];
+
+      boot.loader.efi.canTouchEfiVariables = true;
+      boot.loader.limine.enable = true;
+      boot.loader.limine.efiSupport = true;
+      boot.loader.limine.efiInstallAsRemovable = true;
+      boot.loader.limine.enrollConfig = true;
+      boot.loader.timeout = 0;
+    };
+
+  testScript =
+    let
+      binaryName = "BOOT${lib.toUpper pkgs.stdenv.hostPlatform.efiArch}.EFI";
+    in
+    ''
+      machine.start()
+      with subtest('Machine boots correctly'):
+        machine.wait_for_unit('multi-user.target')
+
+      with subtest('Removable bootloader exists'):
+        machine.succeed('test -e /boot/EFI/BOOT/${binaryName}')
+
+      with subtest('Non-removable bootloader exists'):
+        machine.succeed('test -e /boot/EFI/limine/${binaryName}')
+
+      with subtest('EFI boot entry exists'):
+        machine.succeed('efibootmgr | grep "Limine"')
+
+      with subtest('Both copies are identical'):
+        machine.succeed('cmp /boot/EFI/{BOOT,limine}/${binaryName}')
+    '';
+}
diff --git a/nixos/tests/limine/uefi-removable.nix b/nixos/tests/limine/uefi-removable.nix
new file mode 100644
index 000000000000..393dfa75e81f
--- /dev/null
+++ b/nixos/tests/limine/uefi-removable.nix
@@ -0,0 +1,26 @@
+{ lib, pkgs, ... }:
+{
+  name = "uefiRemovable";
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+
+      boot.loader.efi.canTouchEfiVariables = false;
+      boot.loader.limine.enable = true;
+      boot.loader.limine.efiSupport = true;
+      boot.loader.limine.efiInstallAsRemovable = true;
+      boot.loader.timeout = 0;
+    };
+
+  testScript = ''
+    machine.start()
+    with subtest('Machine boots correctly'):
+      machine.wait_for_unit('multi-user.target')
+  '';
+}
diff --git a/pkgs/by-name/li/limine-install-ng/src/install/mod.rs b/pkgs/by-name/li/limine-install-ng/src/install/mod.rs
index 8bdd389df5e8..8e130f0ea6b8 100644
--- a/pkgs/by-name/li/limine-install-ng/src/install/mod.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/install/mod.rs
@@ -75,26 +75,34 @@ fn install_efi(config: &InstallConfig, files: &mut BootFiles, limine_conf: &str)
         .as_deref()
         .context("efiBootFile is required for EFI support")?;
     let source = config.limine_path.join("share/limine").join(boot_file);
-    let dir = if config.efi_removable {
-        "boot"
+    let dest_default = config.efi_mount_point.join("efi").join("limine").join(boot_file);
+    let dest_removable = config.efi_mount_point.join("efi").join("boot").join(boot_file);
+
+    // When installing to both locations, we want both binaries to be identical.
+    // To ensure this when using secure boot, sign one copy first, then copy the result over.
+    let dest = if config.can_touch_efi_variables || !config.efi_removable {
+        &dest_default
     } else {
-        "limine"
+        &dest_removable
     };
-    let dest = config.efi_mount_point.join("efi").join(dir).join(boot_file);
-    files.copy_file(&source, &dest)?;
+    files.copy_file(&source, dest)?;
 
     if config.enroll_config {
         command::run(
             Command::new(limine_bin(config))
                 .arg("enroll-config")
-                .arg(&dest)
+                .arg(dest)
                 .arg(blake2b(limine_conf.as_bytes())?),
         )
         .context("failed to enroll limine config")?;
     }
 
     if config.secure_boot.enable {
-        secure_boot::sign(config, &dest)?;
+        secure_boot::sign(config, dest)?;
+    }
+
+    if config.can_touch_efi_variables && config.efi_removable {
+        files.copy_file(&dest_default, &dest_removable)?;
     }
 
     match (config.can_touch_efi_variables, config.efi_removable) {
@@ -103,10 +111,7 @@ fn install_efi(config: &InstallConfig, files: &mut BootFiles, limine_conf: &str)
              boot.loader.limine.efiInstallAsRemovable are both false.\n  \
              This may render the system unbootable."
         ),
-        (true, true) => println!(
-            "note: boot.loader.limine.efiInstallAsRemovable is true, no need to add EFI entry."
-        ),
-        (true, false) => {
+        (true, _) => {
             let efibootmgr = config
                 .efi_boot_mgr_path
                 .as_ref()
