From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/61] nixos/doc: Drop scripted stage 1
Date: Mon, 12 Oct 2026 01:05:18 +0000
Message-ID: <573038.patch.d2c6e64b1255@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038/commits/d2c6e64b12559dc0b764a66e2ae3680f08d82cc5
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../administration/boot-problems.section.md   |  50 -----
 .../luks-file-systems.section.md              |  52 +----
 .../installing-from-other-distro.section.md   | 184 +-----------------
 nixos/doc/manual/redirects.json               |  14 +-
 4 files changed, 10 insertions(+), 290 deletions(-)

diff --git a/nixos/doc/manual/administration/boot-problems.section.md b/nixos/doc/manual/administration/boot-problems.section.md
index 357c6e5ea0ef..0de365bfbc51 100644
--- a/nixos/doc/manual/administration/boot-problems.section.md
+++ b/nixos/doc/manual/administration/boot-problems.section.md
@@ -9,53 +9,3 @@ If NixOS fails to boot, there are a number of kernel command line parameters tha
 : Set the password for the `nixos` live user. This can be used for SSH access if there are issues using the terminal.
 
 If no login prompts or X11 login screens appear (e.g. due to hanging dependencies), you can press Alt+ArrowUp. If you’re lucky, this will start `rescue.target` (described in {manpage}`systemd.special(7)`). (Also note that since most units have a 90-second timeout before systemd gives up on them, the `agetty` login prompts should appear eventually unless something is very wrong.)
-
-## Scripted stage 1 {#sec-boot-problems-scripted-stage-1}
-
-The scripted implementation of stage 1 also understands these boot parameters.
-
-::: {.warning}
-The scripted implementation of stage 1 is disabled by default and deprecated. These parameters have no effect, unless systemd stage 1 is explicitly disabled with `boot.initrd.systemd.enable = false;`.
-:::
-
-`boot.shell_on_fail`
-
-: Allows the user to start a root shell if something goes wrong in stage 1 of the boot process (the initial ramdisk). This is disabled by default because there is no authentication for the root shell.
-
-  ::: {.note}
-  systemd stage 1 alternative: `SYSTEMD_SULOGIN_FORCE=1` for rescue mode, or `rd.systemd.debug_shell` for shell on tty9.
-  :::
-
-`boot.debug1`
-
-: Start an interactive shell in stage 1 before anything useful has been done. That is, no modules have been loaded and no file systems have been mounted, except for `/proc` and `/sys`.
-
-  ::: {.note}
-  systemd stage 1 alternative: `rd.systemd.break=pre-udev`
-  :::
-
-`boot.debug1devices`
-
-: Like `boot.debug1`, but runs stage1 until kernel modules are loaded and device nodes are created. This may help with e.g. making the keyboard work.
-
-  ::: {.note}
-  systemd stage 1 alternative: `rd.systemd.break=pre-mount`
-  :::
-
-`boot.debug1mounts`
-
-: Like `boot.debug1` or `boot.debug1devices`, but runs stage1 until all filesystems that are mounted during initrd are mounted (see [neededForBoot](#opt-fileSystems._name_.neededForBoot)). As a motivating example, this could be useful if you've forgotten to set [neededForBoot](#opt-fileSystems._name_.neededForBoot) on a file system.
-
-  ::: {.note}
-  systemd stage 1 alternative: `rd.systemd.break=pre-switch-root`
-  :::
-
-`boot.trace`
-
-: Print every shell command executed by the stage 1 and 2 boot scripts.
-
-  ::: {.note}
-  systemd stage 1 alternative: `rd.systemd.log_level=debug`
-  :::
-
-Notice that for `boot.shell_on_fail`, `boot.debug1`, `boot.debug1devices`, and `boot.debug1mounts`, if you did **not** select "start the new shell as pid 1", and you `exit` from the new shell, boot will proceed normally from the point where it failed, as if you'd chosen "ignore the error and continue".
diff --git a/nixos/doc/manual/configuration/luks-file-systems.section.md b/nixos/doc/manual/configuration/luks-file-systems.section.md
index e78ce819be7f..f1f36f3e0359 100644
--- a/nixos/doc/manual/configuration/luks-file-systems.section.md
+++ b/nixos/doc/manual/configuration/luks-file-systems.section.md
@@ -44,53 +44,10 @@ encrypted partition, it is necessary to add the following grub option:
 
 ## FIDO2 {#sec-luks-file-systems-fido2}
 
-NixOS also supports unlocking your LUKS-Encrypted file system using a FIDO2
-compatible token.
-
-### Without systemd in initrd {#sec-luks-file-systems-fido2-legacy}
-
-In the following example, we will create a new
-FIDO2 credential and add it as a new key to our existing device
-`/dev/sda2`:
-
-```ShellSession
-# export FIDO2_LABEL="/dev/sda2 @ $HOSTNAME"
-# fido2luks credential "$FIDO2_LABEL"
-f1d00200108b9d6e849a8b388da457688e3dd653b4e53770012d8f28e5d3b269865038c346802f36f3da7278b13ad6a3bb6a1452e24ebeeaa24ba40eef559b1b287d2a2f80b7
-
-# fido2luks -i add-key /dev/sda2 f1d00200108b9d6e849a8b388da457688e3dd653b4e53770012d8f28e5d3b269865038c346802f36f3da7278b13ad6a3bb6a1452e24ebeeaa24ba40eef559b1b287d2a2f80b7
-Password:
-Password (again):
-Old password:
-Old password (again):
-Added to key to device /dev/sda2, slot: 2
-```
-
-To ensure that this file system is decrypted using the FIDO2 compatible
-key, add the following to `configuration.nix`:
-
-```nix
-{
-  boot.initrd.luks.fido2Support = true;
-  boot.initrd.luks.devices."/dev/sda2".fido2.credential =
-    "f1d00200108b9d6e849a8b388da457688e3dd653b4e53770012d8f28e5d3b269865038c346802f36f3da7278b13ad6a3bb6a1452e24ebeeaa24ba40eef559b1b287d2a2f80b7";
-}
-```
-
-You can also use the FIDO2 passwordless setup, but for security reasons,
-you might want to enable it only when your device is PIN protected, such
-as [Trezor](https://trezor.io/).
-
-```nix
-{ boot.initrd.luks.devices."/dev/sda2".fido2.passwordLess = true; }
-```
-
-### systemd Stage 1 {#sec-luks-file-systems-fido2-systemd}
-
-If systemd stage 1 is enabled, it handles unlocking of LUKS-encrypted volumes
-during boot. The following example enables systemd stage1 and adds support for
-unlocking the existing LUKS2 volume `root` using any enrolled FIDO2 compatible
-tokens.
+NixOS also supports unlocking your LUKS-Encrypted file system using a
+FIDO2 compatible token. The following example adds support for
+unlocking the existing LUKS2 volume `root` using any enrolled FIDO2
+compatible tokens.
 
 ```nix
 {
@@ -99,7 +56,6 @@ tokens.
       crypttabExtraOpts = [ "fido2-device=auto" ];
       device = "/dev/sda2";
     };
-    systemd.enable = true;
   };
 }
 ```
diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
index 3ccb16cbe50e..7b536febdaa4 100644
--- a/nixos/doc/manual/installation/installing-from-other-distro.section.md
+++ b/nixos/doc/manual/installation/installing-from-other-distro.section.md
@@ -8,13 +8,10 @@ instance:
 1.  Install NixOS on another partition, from your existing Linux
     distribution (without the use of a USB or optical device!)
 
-1.  Install NixOS on the same partition (in place!), from your existing
-    non-NixOS Linux distribution using `NIXOS_LUSTRATE`.
-
 1.  Install NixOS on your hard drive from the Live CD of any Linux
     distribution.
 
-The first steps to all these are the same:
+The steps for these are the same:
 
 1.  Install the Nix package manager:
 
@@ -60,21 +57,12 @@ The first steps to all these are the same:
     $ nix-env -f '<nixpkgs>' -iA nixos-install-tools
     ```
 
-1.  ::: {.note}
-    The following 5 steps are only for installing NixOS to another
-    partition. For installing NixOS in place using `NIXOS_LUSTRATE`,
-    skip ahead.
-    :::
-
-    Prepare your target partition:
+1.  Prepare your target partition:
 
     At this point it is time to prepare your target partition. Please
     refer to the partitioning, file-system creation, and mounting steps
     of [](#sec-installation)
 
-    If you're about to install NixOS in place using `NIXOS_LUSTRATE`
-    there is nothing to do for this step.
-
 1.  Generate your NixOS configuration:
 
     ```ShellSession
@@ -143,171 +131,3 @@ The first steps to all these are the same:
     If you do not wish to keep the Nix package manager installed either,
     run something like `sudo rm -rv ~/.nix-* /nix` and remove the line
     that the Nix installer added to your `~/.profile`.
-
-1.  ::: {.note}
-    The following steps are only for installing NixOS in place using
-    `NIXOS_LUSTRATE`:
-    :::
-
-    ::: {.warning}
-    The lustrate process will not work if the [](#opt-boot.initrd.systemd.enable) option is set to `true`, which is now the default. Setting this to `false` is deprecated and scheduled for removal in NixOS 26.11, along with `NIXOS_LUSTRATE`. Other installation methods, such as the one outlined above, or installing from [kexec](#sec-booting-via-kexec), are recommended instead.
-    :::
-
-    Generate your NixOS configuration:
-
-    ```ShellSession
-    $ sudo `which nixos-generate-config`
-    ```
-
-    Note that this will place the generated configuration files in
-    `/etc/nixos`. You'll probably want to edit the configuration files.
-    Refer to the `nixos-generate-config` step in
-    [](#sec-installation) for more information.
-
-    ::: {.note}
-    On [UEFI](https://en.wikipedia.org/wiki/UEFI) systems, check that your `/etc/nixos/hardware-configuration.nix` did the right thing with the [EFI System Partition](https://en.wikipedia.org/wiki/EFI_system_partition).
-    In NixOS, by default, both [systemd-boot](https://systemd.io/BOOT/) and [grub](https://www.gnu.org/software/grub/index.html) expect it to be mounted on `/boot`.
-    However, the configuration generator bases its [](#opt-fileSystems) configuration on the current mount points at the time it is run.
-    If the current system and NixOS's bootloader configuration don't agree on where the [EFI System Partition](https://en.wikipedia.org/wiki/EFI_system_partition) is to be mounted, you'll need to manually alter the mount point in `hardware-configuration.nix` before building the system closure.
-    :::
-
-    You'll likely want to set a root password for your first boot using
-    the configuration files because you won't have a chance to enter a
-    password until after you reboot. You can initialize the root password
-    to an empty one with this line: (and of course don't forget to set
-    one once you've rebooted or to lock the account with
-    `sudo passwd -l root` if you use `sudo`)
-
-    ```nix
-    { users.users.root.initialHashedPassword = ""; }
-    ```
-
-1.  Build the NixOS closure and install it in the `system` profile:
-
-    ```ShellSession
-    $ nix-env -p /nix/var/nix/profiles/system -f '<nixpkgs/nixos>' -I nixos-config=/etc/nixos/configuration.nix -iA system
-    ```
-
-1.  Change ownership of the `/nix` tree to root (since your Nix install
-    was probably single user):
-
-    ```ShellSession
-    $ sudo chown -R 0:0 /nix
-    ```
-
-1.  Set up the `/etc/NIXOS` and `/etc/NIXOS_LUSTRATE` files:
-
-    `/etc/NIXOS` officializes that this is now a NixOS partition (the
-    bootup scripts require its presence).
-
-    `/etc/NIXOS_LUSTRATE` tells the NixOS bootup scripts to move
-    *everything* that's in the root partition to `/old-root`. This will
-    move your existing distribution out of the way in the very early
-    stages of the NixOS bootup. There are exceptions (we do need to keep
-    NixOS there after all), so the NixOS lustrate process will not
-    touch:
-
-    -   The `/nix` directory
-
-    -   The `/boot` directory
-
-    -   Any file or directory listed in `/etc/NIXOS_LUSTRATE` (one per
-        line)
-
-    ::: {.note}
-    The act of "lustrating" refers to the wiping of the existing distribution.
-    Creating `/etc/NIXOS_LUSTRATE` can also be used on NixOS to remove
-    all mutable files from your root partition (anything that's not in
-    `/nix` or `/boot` gets "lustrated" on the next boot.
-
-    lustrate /ˈlʌstreɪt/ verb.
-
-    purify by expiatory sacrifice, ceremonial washing, or some other
-    ritual action.
-    :::
-
-    Let's create the files:
-
-    ```ShellSession
-    $ sudo touch /etc/NIXOS
-    $ sudo touch /etc/NIXOS_LUSTRATE
-    ```
-
-    Let's also make sure the NixOS configuration files are kept once we
-    reboot on NixOS:
-
-    ```ShellSession
-    $ echo etc/nixos | sudo tee -a /etc/NIXOS_LUSTRATE
-    ```
-
-1.  Finally, install NixOS's boot system, backing up the current boot system's files in the process.
-
-    The details of this step can vary depending on the bootloader configuration in NixOS and the bootloader in use by the current system.
-
-    The commands below should work for:
-
-    - [BIOS](https://en.wikipedia.org/wiki/BIOS) systems.
-
-    - [UEFI](https://en.wikipedia.org/wiki/UEFI) systems where both the current system and NixOS mount the [EFI System Partition](https://en.wikipedia.org/wiki/EFI_system_partition) on `/boot`.
-      Both [systemd-boot](https://systemd.io/BOOT/) and [grub](https://www.gnu.org/software/grub/index.html) expect this by default in NixOS, but other distributions vary.
-
-    ::: {.warning}
-    Once you complete this step, your current distribution will no longer be bootable!
-    If you didn't get all the NixOS configuration right, especially those settings pertaining to boot loading and root partition, NixOS may not be bootable either.
-    Have a USB rescue device ready in case this happens.
-    :::
-
-    ::: {.warning}
-    On [UEFI](https://en.wikipedia.org/wiki/UEFI) systems, anything on the [EFI System Partition](https://en.wikipedia.org/wiki/EFI_system_partition) will be removed by these commands, such as other coexisting OS's bootloaders.
-    :::
-
-    ```ShellSession
-    $ sudo mkdir /boot.bak && sudo mv /boot/* /boot.bak &&
-    sudo NIXOS_INSTALL_BOOTLOADER=1 /nix/var/nix/profiles/system/bin/switch-to-configuration boot
-    ```
-
-    Cross your fingers, reboot, hopefully you should get a NixOS prompt!
-
-    In other cases, most commonly where the [EFI System Partition](https://en.wikipedia.org/wiki/EFI_system_partition) of the current system is instead mounted on `/boot/efi`, the goal is to:
-
-    - Make sure `/boot` (and the [EFI System Partition](https://en.wikipedia.org/wiki/EFI_system_partition), if mounted elsewhere) are mounted how the NixOS configuration would mount them.
-
-    - Clear them of files related to the current system, backing them up outside of `/boot`.
-      NixOS will move the backups into `/old-root` along with everything else when it first boots.
-
-    - Instruct the NixOS closure built earlier to install its bootloader with:
-      ```ShellSession
-      sudo NIXOS_INSTALL_BOOTLOADER=1 /nix/var/nix/profiles/system/bin/switch-to-configuration boot
-      ```
-
-1.  If for some reason you want to revert to the old distribution,
-    you'll need to boot on a USB rescue disk and do something along
-    these lines:
-
-    ```ShellSession
-    # mkdir root
-    # mount /dev/sdaX root
-    # mkdir root/nixos-root
-    # mv -v root/* root/nixos-root/
-    # mv -v root/nixos-root/old-root/* root/
-    # mv -v root/boot.bak root/boot  # We had renamed this by hand earlier
-    # umount root
-    # reboot
-    ```
-
-    This may work as is or you might also need to reinstall the boot
-    loader.
-
-    And of course, if you're happy with NixOS and no longer need the
-    old distribution:
-
-    ```ShellSession
-    sudo rm -rf /old-root
-    ```
-
-1.  It's also worth noting that this whole process can be automated.
-    This is especially useful for Cloud VMs, where provider do not
-    provide NixOS. For instance,
-    [nixos-infect](https://github.com/elitak/nixos-infect) uses the
-    lustrate process to convert Digital Ocean droplets to NixOS from
-    other distributions automatically.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index eddf3ace6215..bc8550d9a187 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -280,9 +280,6 @@
   "module-virtualisation-xen-introduction": [
     "index.html#module-virtualisation-xen-introduction"
   ],
-  "sec-boot-problems-scripted-stage-1": [
-    "index.html#sec-boot-problems-scripted-stage-1"
-  ],
   "sec-nixos-test-vms-vs-containers": [
     "index.html#sec-nixos-test-vms-vs-containers"
   ],
@@ -707,14 +704,10 @@
     "index.html#sec-luks-file-systems"
   ],
   "sec-luks-file-systems-fido2": [
-    "index.html#sec-luks-file-systems-fido2"
-  ],
-  "sec-luks-file-systems-fido2-legacy": [
+    "index.html#sec-luks-file-systems-fido2",
+    "index.html#sec-luks-file-systems-fido2-systemd",
     "index.html#sec-luks-file-systems-fido2-legacy"
   ],
-  "sec-luks-file-systems-fido2-systemd": [
-    "index.html#sec-luks-file-systems-fido2-systemd"
-  ],
   "sec-nfs-file-systems": [
     "index.html#sec-nfs-file-systems"
   ],
@@ -2075,7 +2068,8 @@
     "index.html#ch-troubleshooting"
   ],
   "sec-boot-problems": [
-    "index.html#sec-boot-problems"
+    "index.html#sec-boot-problems",
+    "index.html#sec-boot-problems-scripted-stage-1"
   ],
   "sec-maintenance-mode": [
     "index.html#sec-maintenance-mode"
