From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/refind: remove module and package
Date: Wed, 25 Nov 2026 16:36:29 +0000
Message-ID: <593150.patch.880fad8e713e@nixpkgs.nixlore.dev>
In-Reply-To: <593150@nixpkgs.nixlore.dev>
References: <593150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593150/commits/880fad8e713e384852250d599ccbb87285cbd2dc
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rEFInd's last version update in nixpkgs was in April 2024 (0.14.0.2 -> 0.14.2, commit 1d62f7ce9f66). Since then it has only received build fixes, and the package and its module are unmaintained.

A boot loader is a security-critical component that runs before the OS, so shipping an unmaintained one is a security risk for users. Remove both the package and the module.

Assisted-by: Opencode <Hy4 Flash Free>
---
 .../manual/release-notes/rl-2511.section.md   |   2 +-
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/installer/cd-dvd/iso-image.nix  |  26 --
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   3 +
 .../boot/loader/refind/refind-install.py      | 344 ------------------
 .../system/boot/loader/refind/refind.nix      | 117 ------
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/refind.nix                        |  25 --
 pkgs/by-name/gn/gnu-efi/package.nix           |   1 -
 pkgs/by-name/re/refind/0001-toolchain.patch   |  27 --
 .../re/refind/0002-preserve-dates.patch       |  67 ----
 .../0003-fix-gnu-efi-3.0.18-setmem.patch      |  77 ----
 pkgs/by-name/re/refind/package.nix            | 219 -----------
 14 files changed, 6 insertions(+), 906 deletions(-)
 delete mode 100644 nixos/modules/system/boot/loader/refind/refind-install.py
 delete mode 100644 nixos/modules/system/boot/loader/refind/refind.nix
 delete mode 100644 nixos/tests/refind.nix
 delete mode 100644 pkgs/by-name/re/refind/0001-toolchain.patch
 delete mode 100644 pkgs/by-name/re/refind/0002-preserve-dates.patch
 delete mode 100644 pkgs/by-name/re/refind/0003-fix-gnu-efi-3.0.18-setmem.patch
 delete mode 100644 pkgs/by-name/re/refind/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index de3513a070c7..8adcda40ad0d 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -25,7 +25,7 @@
 
 - `nixos-rebuild-ng`, a full rewrite of `nixos-rebuild` in Python, is enabled by default from this release. You can disable it by setting {option}`system.rebuild.enableNg` to `false` in your configuration if you need, but please report any issues. It is expected that the next major version of NixOS (26.05) will remove the {option}`system.rebuild.enableNg` option.
 
-- `rEFInd`, a graphical boot manager for UEFI systems, can now be used through [](#opt-boot.loader.refind.enable).
+- `rEFInd`, a graphical boot manager for UEFI systems, can now be used through `boot.loader.refind.enable`.
 
 - Secure boot support can now be enabled for the Limine bootloader through {option}`boot.loader.limine.secureBoot.enable`. Bootloader install script signs the bootloader, then kernels are hashed during system rebuild and written to a config. This allows Limine to boot only the kernels installed through NixOS system.
 
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index da0144922374..9f51955a14f9 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -16,6 +16,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
+
 - [](#opt-services.mealie.settings) has a proper type now:
   - Booleans are coerced to `"true"` and `"false"` instead of `"1"` and `""`.
   - Values other than booleans, ints, strings, paths or packages will be rejected.
diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index bee44b39319e..ff3277de9409 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -216,19 +216,6 @@ let
     [ baseIsolinuxCfg ] ++ lib.optional config.boot.loader.grub.memtest86.enable isolinuxMemtest86Entry
   );
 
-  refindBinary =
-    if targetArch == "x64" || targetArch == "aa64" then "refind_${targetArch}.efi" else null;
-
-  # Setup instructions for rEFInd.
-  refind =
-    if refindBinary != null then
-      ''
-        # Adds rEFInd to the ISO.
-        cp -v ${pkgs.refind}/share/refind/${refindBinary} $out/EFI/BOOT/
-      ''
-    else
-      "# No refind for ${targetArch}";
-
   grubPkgs = if config.boot.loader.grub.forcei686 then pkgs.pkgsi686Linux else pkgs;
 
   grubMenuCfg = ''
@@ -447,17 +434,6 @@ let
           ) optionsSubMenus}
         }
 
-        ${lib.optionalString (refindBinary != null) ''
-          # GRUB apparently cannot do "chainloader" operations on "CD".
-          if [ "\$root" != "cd0" ]; then
-            menuentry 'rEFInd' --class refind {
-              # Force root to be the FAT partition
-              # Otherwise it breaks rEFInd's boot
-              search --set=root --no-floppy --fs-uuid 1234-5678
-              chainloader (\$root)/EFI/BOOT/${refindBinary}
-            }
-          fi
-        ''}
         ${lib.optionalString config.boot.loader.grub.memtest86.enable ''
           menuentry 'Memtest86+' --class debug {
             linux (\$root)/boot/memtest.bin ${toString config.boot.loader.grub.memtest86.params}
@@ -476,8 +452,6 @@ let
         EOF
 
         grub-script-check $out/EFI/BOOT/grub.cfg
-
-        ${refind}
       '';
 
   efiImg =
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b87750c762d9..2ab191f2b0d6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2024,7 +2024,6 @@
   ./system/boot/loader/init-script/init-script.nix
   ./system/boot/loader/limine/limine.nix
   ./system/boot/loader/loader.nix
-  ./system/boot/loader/refind/refind.nix
   ./system/boot/loader/systemd-boot/systemd-boot.nix
   ./system/boot/luksroot.nix
   ./system/boot/modprobe.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 64ced1c7b1cc..ad8505bf351f 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -616,6 +616,9 @@ in
     (mkRemovedOptionModule [ "services" "sharkey" ] ''
       services.sharkey has been removed together with pkgs.sharkey.
     '')
+    (mkRemovedOptionModule [ "boot" "loader" "refind" ] ''
+      boot.loader.refind has been removed together with pkgs.refind because rEFInd was unmaintained.
+    '')
     # Do NOT add any option renames here, see top of the file
   ];
 }
diff --git a/nixos/modules/system/boot/loader/refind/refind-install.py b/nixos/modules/system/boot/loader/refind/refind-install.py
deleted file mode 100644
index f546d3d7b568..000000000000
--- a/nixos/modules/system/boot/loader/refind/refind-install.py
+++ /dev/null
@@ -1,344 +0,0 @@
-#!@python3@/bin/python3 -B
-
-from dataclasses import dataclass
-from typing import Any, Callable, Dict, List, Optional, Tuple
-
-import datetime
-import json
-from ctypes import CDLL
-import os
-import psutil
-import re
-import shutil
-import subprocess
-import textwrap
-
-
-refind_dir = None
-libc = CDLL("libc.so.6")
-install_config = json.load(open('@configPath@', 'r'))
-
-
-def config(*path: str) -> Optional[Any]:
-    result = install_config
-    for component in path:
-        result = result[component]
-    return result
-
-
-def get_system_path(profile: str = 'system', gen: Optional[str] = None, spec: Optional[str] = None) -> str:
-    basename = f'{profile}-{gen}-link' if gen is not None else profile
-    profiles_dir = '/nix/var/nix/profiles'
-    if profile == 'system':
-        result = os.path.join(profiles_dir, basename)
-    else:
-        result = os.path.join(profiles_dir, 'system-profiles', basename)
-
-    if spec is not None:
-        result = os.path.join(result, 'specialisation', spec)
-
-    return result
-
-
-def get_profiles() -> List[str]:
-    profiles_dir = '/nix/var/nix/profiles/system-profiles/'
-    dirs = os.listdir(profiles_dir) if os.path.isdir(profiles_dir) else []
-
-    return [path for path in dirs if not path.endswith('-link')]
-
-
-def get_gens(profile: str = 'system') -> List[Tuple[int, List[str]]]:
-    nix_env = os.path.join(config('nixPath'), 'bin', 'nix-env')
-    output = subprocess.check_output([
-        nix_env, '--list-generations',
-        '-p', get_system_path(profile),
-        '--option', 'build-users-group', '',
-    ], universal_newlines=True)
-
-    gen_lines = output.splitlines()
-    gen_nums = [int(line.split()[0]) for line in gen_lines]
-
-    return [gen for gen in gen_nums][-config('maxGenerations'):]
-
-
-def is_encrypted(device: str) -> bool:
-    for name, _ in config('luksDevices'):
-        if os.readlink(os.path.join('/dev/mapper', name)) == os.readlink(device):
-            return True
-
-    return False
-
-
-def is_fs_type_supported(fs_type: str) -> bool:
-    return fs_type.startswith('vfat')
-
-
-paths = {}
-
-def get_copied_path_uri(path: str, target: str) -> str:
-    package_id = os.path.basename(os.path.dirname(path))
-    suffix = os.path.basename(path)
-    dest_file = f'{package_id}-{suffix}'
-    dest_path = os.path.join(refind_dir, target, dest_file)
-
-    if not os.path.exists(dest_path):
-        copy_file(path, dest_path)
-    else:
-        paths[dest_path] = True
-
-    return os.path.join('/efi/refind', target, dest_file)
-
-def get_path_uri(path: str) -> str:
-    return get_copied_path_uri(path, "")
-
-
-def get_file_uri(profile: str, gen: Optional[str], spec: Optional[str], name: str) -> str:
-    gen_path = get_system_path(profile, gen, spec)
-    path_in_store = os.path.realpath(os.path.join(gen_path, name))
-    return get_path_uri(path_in_store)
-
-
-def get_kernel_uri(kernel_path: str) -> str:
-    return get_copied_path_uri(kernel_path, "kernels")
-
-
-@dataclass
-class BootSpec:
-    system: str
-    init: str
-    kernel: str
-    kernelParams: List[str]
-    label: str
-    toplevel: str
-    specialisations: Dict[str, "BootSpec"]
-    initrd: str | None = None
-    initrdSecrets: str | None = None
-
-
-def bootjson_to_bootspec(bootjson: dict) -> BootSpec:
-    specialisations = bootjson['org.nixos.specialisation.v1']
-    specialisations = {k: bootjson_to_bootspec(v) for k, v in specialisations.items()}
-    return BootSpec(
-        **bootjson['org.nixos.bootspec.v1'],
-        specialisations=specialisations,
-    )
-
-
-def config_entry(is_sub: bool, bootspec: BootSpec, label: str, time: str) -> str:
-    entry = ""
-    if is_sub:
-        entry += 'sub'
-
-    entry += f'menuentry "{label}" {{\n'
-    entry += '  loader ' + get_kernel_uri(bootspec.kernel) + '\n'
-
-    if bootspec.initrd:
-        entry += '  initrd ' + get_kernel_uri(bootspec.initrd) + '\n'
-
-    entry += '  options "' + ' '.join(['init=' + bootspec.init] + bootspec.kernelParams).strip() + '"\n'
-    entry += '}\n'
-    return entry
-
-
-def generate_config_entry(profile: str, gen: str, special: bool, group_name: str) -> str:
-    time = datetime.datetime.fromtimestamp(os.stat(get_system_path(profile,gen), follow_symlinks=False).st_mtime).strftime("%F %H:%M:%S")
-    boot_json = json.load(open(os.path.join(get_system_path(profile, gen), 'boot.json'), 'r'))
-    boot_spec = bootjson_to_bootspec(boot_json)
-
-    specialisation_list = boot_spec.specialisations.items()
-    entry = ""
-
-    if len(specialisation_list) > 0:
-        entry += f'menuentry "NixOS {group_name} Generation {gen}" {{\n'
-        entry += config_entry(True, boot_spec, f'Default', str(time))
-
-        for spec, spec_boot_spec in specialisation_list:
-            entry += config_entry(True, spec_boot_spec, f'{spec}', str(time))
-
-        entry += '}\n'
-    else:
-        entry += config_entry(False, boot_spec, f'NixOS {group_name} Generation {gen}', str(time))
-    return entry
-
-
-def find_disk_device(part: str) -> str:
-    part = os.path.realpath(part)
-    part = part.removeprefix('/dev/')
-    disk = os.path.realpath(os.path.join('/sys', 'class', 'block', part))
-    disk = os.path.dirname(disk)
-
-    return os.path.join('/dev', os.path.basename(disk))
-
-
-def find_mounted_device(path: str) -> str:
-    path = os.path.abspath(path)
-
-    while not os.path.ismount(path):
-        path = os.path.dirname(path)
-
-    devices = [x for x in psutil.disk_partitions() if x.mountpoint == path]
-
-    assert len(devices) == 1
-    return devices[0].device
-
-
-def copy_file(from_path: str, to_path: str):
-    dirname = os.path.dirname(to_path)
-
-    if not os.path.exists(dirname):
-        os.makedirs(dirname)
-
-    shutil.copyfile(from_path, to_path + ".tmp")
-    os.rename(to_path + ".tmp", to_path)
-
-    paths[to_path] = True
-
-
-def install_bootloader() -> None:
-    global refind_dir
-
-    refind_dir = os.path.join(str(config('efiMountPoint')), 'efi', 'refind')
-
-    if not os.path.exists(refind_dir):
-        os.makedirs(refind_dir)
-    else:
-        for dir, dirs, files in os.walk(refind_dir, topdown=True):
-            for file in files:
-                paths[os.path.join(dir, file)] = False
-
-    profiles = [('system', get_gens())]
-
-    for profile in get_profiles():
-        profiles += [(profile, get_gens(profile))]
-
-    timeout = config('timeout')
-
-    last_gen = get_gens()[-1]
-    last_gen_json = json.load(open(os.path.join(get_system_path('system', last_gen), 'boot.json'), 'r'))
-    last_gen_boot_spec = bootjson_to_bootspec(last_gen_json)
-
-    config_file = str(config('extraConfig')) + '\n'
-    config_file += textwrap.dedent(f'''
-        timeout {timeout}
-        default_selection {3 if len(last_gen_boot_spec.specialisations.items()) > 0 else 2}
-    ''')
-
-    config_file += textwrap.dedent('''
-        # NixOS boot entries start here
-    ''')
-
-    for (profile, gens) in profiles:
-        group_name = 'default profile' if profile == 'system' else f"profile '{profile}'"
-        isFirst = True
-
-        for gen in sorted(gens, key=lambda x: x, reverse=True):
-            config_file += generate_config_entry(profile, gen, isFirst, group_name)
-            isFirst = False
-
-    config_file_path = os.path.join(refind_dir, 'refind.conf')
-    config_file += '\n# NixOS boot entries end here\n\n'
-
-    with open(f"{config_file_path}.tmp", 'w') as file:
-        file.truncate()
-        file.write(config_file.strip())
-        file.flush()
-        os.fsync(file.fileno())
-    os.rename(f"{config_file_path}.tmp", config_file_path)
-
-    paths[config_file_path] = True
-
-    for dest_path, source_path in config('additionalFiles').items():
-        dest_path = os.path.join(refind_dir, dest_path)
-
-        copy_file(source_path, dest_path)
-
-    cpu_family = config('hostArchitecture', 'family')
-    if cpu_family == 'x86':
-        if config('hostArchitecture', 'bits') == 32:
-            boot_file = 'BOOTIA32.EFI'
-            efi_file = 'refind_ia32.efi'
-        elif config('hostArchitecture', 'bits') == 64:
-            boot_file = 'BOOTX64.EFI'
-            efi_file = 'refind_x64.efi'
-    elif cpu_family == 'arm':
-        if config('hostArchitecture', 'arch') == 'armv8-a' and config('hostArchitecture', 'bits') == 64:
-            boot_file = 'BOOTAA64.EFI'
-            efi_file = 'refind_aa64.efi'
-        else:
-            raise Exception(f'Unsupported CPU arch: {config("hostArchitecture", "arch")}')
-    else:
-        raise Exception(f'Unsupported CPU family: {cpu_family}')
-
-    efi_path = os.path.join(config('refindPath'), 'share', 'refind', efi_file)
-    dest_path = os.path.join(config('efiMountPoint'), 'efi', 'boot' if config('efiRemovable') else 'refind', boot_file)
-
-    copy_file(efi_path, dest_path)
-
-    if not config('efiRemovable') and not config('canTouchEfiVariables'):
-        print('warning: boot.loader.efi.canTouchEfiVariables is set to false while boot.loader.limine.efiInstallAsRemovable.\n  This may render the system unbootable.')
-
-    if config('canTouchEfiVariables'):
-        if config('efiRemovable'):
-            print('note: boot.loader.limine.efiInstallAsRemovable is true, no need to add EFI entry.')
-        else:
-            efibootmgr = os.path.join(str(config('efiBootMgrPath')), 'bin', 'efibootmgr')
-            efi_partition = find_mounted_device(str(config('efiMountPoint')))
-            efi_disk = find_disk_device(efi_partition)
-
-            efibootmgr_output = subprocess.check_output([efibootmgr], stderr=subprocess.STDOUT, universal_newlines=True)
-
-            # Check the output of `efibootmgr` to find if rEFInd is already installed and present in the boot record
-            refind_boot_entry = None
-            if matches := re.findall(r'Boot([0-9a-fA-F]{4})\*? rEFInd', efibootmgr_output):
-                refind_boot_entry = matches[0]
-
-            # If there's already a Limine entry, replace it
-            if refind_boot_entry:
-                boot_order = re.findall(r'BootOrder: ((?:[0-9a-fA-F]{4},?)*)', efibootmgr_output)[0]
-
-                efibootmgr_output = subprocess.check_output([
-                    efibootmgr,
-                    '-b', refind_boot_entry,
-                    '-B',
-                ], stderr=subprocess.STDOUT, universal_newlines=True)
-
-                efibootmgr_output = subprocess.check_output([
-                    efibootmgr,
-                    '-c',
-                    '-b', refind_boot_entry,
-                    '-d', efi_disk,
-                    '-p', efi_partition.removeprefix(efi_disk).removeprefix('p'),
-                    '-l', f'\\efi\\refind\\{boot_file}',
-                    '-L', 'rEFInd',
-                    '-o', boot_order,
-                ], stderr=subprocess.STDOUT, universal_newlines=True)
-            else:
-                efibootmgr_output = subprocess.check_output([
-                    efibootmgr,
-                    '-c',
-                    '-d', efi_disk,
-                    '-p', efi_partition.removeprefix(efi_disk).removeprefix('p'),
-                    '-l', f'\\efi\\refind\\{boot_file}',
-                    '-L', 'rEFInd',
-                ], stderr=subprocess.STDOUT, universal_newlines=True)
-
-    print("removing unused boot files...")
-    for path in paths:
-        if not paths[path]:
-            os.remove(path)
-
-
-def main() -> None:
-    try:
-        install_bootloader()
-    finally:
-        # Since fat32 provides little recovery facilities after a crash,
-        # it can leave the system in an unbootable state, when a crash/outage
-        # happens shortly after an update. To decrease the likelihood of this
-        # event sync the efi filesystem after each update.
-        rc = libc.syncfs(os.open(f"{config('efiMountPoint')}", os.O_RDONLY))
-        if rc != 0:
-            print(f"could not sync {config('efiMountPoint')}: {os.strerror(rc)}", file=sys.stderr)
-
-if __name__ == '__main__':
-    main()
diff --git a/nixos/modules/system/boot/loader/refind/refind.nix b/nixos/modules/system/boot/loader/refind/refind.nix
deleted file mode 100644
index 8e52edd1610f..000000000000
--- a/nixos/modules/system/boot/loader/refind/refind.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  config,
-  options,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  inherit (lib)
-    mkIf
-    mkEnableOption
-    mkOption
-    literalExpression
-    types
-    ;
-
-  cfg = config.boot.loader.refind;
-  efi = config.boot.loader.efi;
-  refindInstallConfig = pkgs.writeText "refind-install.json" (
-    builtins.toJSON {
-      nixPath = config.nix.package;
-      efiBootMgrPath = pkgs.efibootmgr;
-      refindPath = cfg.package;
-      efiMountPoint = efi.efiSysMountPoint;
-      fileSystems = config.fileSystems;
-      luksDevices = config.boot.initrd.luks.devices;
-      canTouchEfiVariables = efi.canTouchEfiVariables;
-      efiRemovable = cfg.efiInstallAsRemovable;
-      maxGenerations = if cfg.maxGenerations == null then 0 else cfg.maxGenerations;
-      hostArchitecture = pkgs.stdenv.hostPlatform.parsed.cpu;
-      timeout = if config.boot.loader.timeout != null then config.boot.loader.timeout else 10;
-      extraConfig = cfg.extraConfig;
-      additionalFiles = cfg.additionalFiles;
-    }
-  );
-in
-{
-  meta = {
-    inherit (pkgs.refind.meta) maintainers;
-  };
-
-  options = {
-    boot.loader.refind = {
-      enable = mkEnableOption "the rEFInd boot loader";
-      extraConfig = lib.mkOption {
-        default = "";
-        type = types.lines;
-        description = ''
-          A string which is prepended to refind.conf.
-        '';
-      };
-      package = lib.mkPackageOption pkgs "refind" { };
-      maxGenerations = lib.mkOption {
-        default = null;
-        example = 50;
-        type = types.nullOr types.int;
-        description = ''
-          Maximum number of latest generations in the boot menu.
-          Useful to prevent boot partition of running out of disk space.
-          `null` means no limit i.e. all generations that were not
-          garbage collected yet.
-        '';
-      };
-      additionalFiles = mkOption {
-        default = { };
-        type = types.attrsOf types.path;
-        example = literalExpression ''
-          { "efi/memtest86/memtest86.efi" = "''${pkgs.memtest86-efi}/BOOTX64.efi"; }
-        '';
-        description = ''
-          A set of files to be copied to {file}`/boot`. Each attribute name denotes the
-          destination file name in {file}`/boot`, while the corresponding attribute value
-          specifies the source file.
-        '';
-      };
-      efiInstallAsRemovable = mkEnableOption null // {
-        default = !efi.canTouchEfiVariables;
-        defaultText = literalExpression "!config.boot.loader.efi.canTouchEfiVariables";
-        description = ''
-          Whether or not to install the rEFInd EFI files as removable.
-
-          See {option}`boot.loader.grub.efiInstallAsRemovable`
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    assertions = [
-      {
-        assertion =
-          pkgs.stdenv.hostPlatform.isx86_64
-          || pkgs.stdenv.hostPlatform.isi686
-          || pkgs.stdenv.hostPlatform.isAarch64;
-        message = "rEFInd can only be installed on aarch64 & x86 platforms";
-      }
-      {
-        assertion = pkgs.stdenv.hostPlatform.isEfi;
-        message = "rEFInd can only be installed on UEFI platforms";
-      }
-    ];
-
-    # Common attribute for boot loaders so only one of them can be
-    # set at once.
-    system = {
-      boot.loader.id = "refind";
-      build.installBootLoader = pkgs.replaceVarsWith {
-        src = ./refind-install.py;
-        isExecutable = true;
-        replacements = {
-          python3 = pkgs.python3.withPackages (python-packages: [ python-packages.psutil ]);
-          configPath = refindInstallConfig;
-        };
-      };
-    };
-  };
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 481e356ce582..7d2523f48dd7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1621,7 +1621,6 @@ in
   };
   redlib = runTest ./redlib.nix;
   redmine = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./redmine.nix { };
-  refind = runTest ./refind.nix;
   remark42 = runTest ./remark42.nix;
   renovate = runTest ./renovate.nix;
   repath-studio = runTest ./repath-studio.nix;
diff --git a/nixos/tests/refind.nix b/nixos/tests/refind.nix
deleted file mode 100644
index 9cb36f0b6035..000000000000
--- a/nixos/tests/refind.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, pkgs, ... }:
-{
-  name = "refind";
-  meta = {
-    inherit (pkgs.refind.meta) maintainers;
-  };
-
-  nodes.machine =
-    { ... }:
-    {
-      virtualisation.useBootLoader = true;
-      virtualisation.useEFIBoot = true;
-
-      boot.loader.grub.enable = false;
-      boot.loader.efi.canTouchEfiVariables = true;
-      boot.loader.refind.enable = true;
-      boot.loader.timeout = 1;
-    };
-
-  testScript = ''
-    machine.start()
-    with subtest('Machine boots correctly'):
-      machine.wait_for_unit('multi-user.target')
-  '';
-}
diff --git a/pkgs/by-name/gn/gnu-efi/package.nix b/pkgs/by-name/gn/gnu-efi/package.nix
index 2100fc8343c8..4b32b3be8ecd 100644
--- a/pkgs/by-name/gn/gnu-efi/package.nix
+++ b/pkgs/by-name/gn/gnu-efi/package.nix
@@ -6,7 +6,6 @@
   pciutils,
   fwupd-efi,
   ipxe,
-  refind,
   syslinux,
 }:
 
diff --git a/pkgs/by-name/re/refind/0001-toolchain.patch b/pkgs/by-name/re/refind/0001-toolchain.patch
deleted file mode 100644
index 13c4c88f95f0..000000000000
--- a/pkgs/by-name/re/refind/0001-toolchain.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/Make.common b/Make.common
-index 3f0b919..ee365f5 100644
---- a/Make.common
-+++ b/Make.common
-@@ -33,22 +33,6 @@ ARCH            ?= $(HOSTARCH)
- 
- # Note: TIANOBASE is defined in master Makefile and exported
- GENFW           = $(TIANOBASE)/BaseTools/Source/C/bin/GenFw
--prefix          = /usr/bin/
--ifeq ($(ARCH),aarch64)
--  CC            = $(prefix)aarch64-linux-gnu-gcc
--  AS            = $(prefix)aarch64-linux-gnu-as
--  LD            = $(prefix)aarch64-linux-gnu-ld
--  AR            = $(prefix)aarch64-linux-gnu-ar
--  RANLIB        = $(prefix)aarch64-linux-gnu-ranlib
--  OBJCOPY       = $(prefix)aarch64-linux-gnu-objcopy
--else
--  CC            = $(prefix)gcc
--  AS            = $(prefix)as
--  LD            = $(prefix)ld
--  AR            = $(prefix)ar
--  RANLIB        = $(prefix)ranlib
--  OBJCOPY       = $(prefix)objcopy
--endif
- 
- ifeq ($(MAKEWITH),TIANO)
- # Below file defines TARGET (RELEASE or DEBUG) and TOOL_CHAIN_TAG (GCC44, GCC45, GCC46, or GCC47)
diff --git a/pkgs/by-name/re/refind/0002-preserve-dates.patch b/pkgs/by-name/re/refind/0002-preserve-dates.patch
deleted file mode 100644
index 93a21f63e010..000000000000
--- a/pkgs/by-name/re/refind/0002-preserve-dates.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 4d07160..4ae2a7d 100644
---- a/Makefile
-+++ b/Makefile
-@@ -150,9 +150,11 @@ edk2: build_edk2
- 	cp $(EDK2_BUILDLOC)/refind.efi ./refind/refind_$(FILENAME_CODE).efi
- 	cp $(EDK2_BUILDLOC)/gptsync.efi ./gptsync/gptsync_$(FILENAME_CODE).efi
- ifneq ($(OMIT_SBAT), 1)
--	$(OBJCOPY) --set-section-alignment '.sbat=512' --add-section .sbat=$(REFIND_SBAT_CSV) \
-+	$(OBJCOPY) --preserve-dates --set-section-alignment '.sbat=512' \
-+		--add-section .sbat=$(REFIND_SBAT_CSV) \
- 		--adjust-section-vma .sbat+10000000 ./refind/refind_$(FILENAME_CODE).efi
--	$(OBJCOPY) --set-section-alignment '.sbat=512' --add-section .sbat=$(REFIND_SBAT_CSV) \
-+	$(OBJCOPY) --preserve-dates --set-section-alignment '.sbat=512' \
-+		--add-section .sbat=$(REFIND_SBAT_CSV) \
- 		--adjust-section-vma .sbat+10000000 ./gptsync/gptsync_$(FILENAME_CODE).efi
- endif
- 
-@@ -173,7 +175,8 @@ else
- 	for BASENAME in $(EDK2_DRIVER_BASENAMES) ; do \
- 		echo "Copying $$BASENAME""_$(FILENAME_CODE).efi" ; \
- 		cp "$(EDK2_BUILDLOC)/$$BASENAME.efi" ./drivers_$(FILENAME_CODE)/$$BASENAME\_$(FILENAME_CODE).efi ; \
--		$(OBJCOPY) --set-section-alignment '.sbat=512' --add-section .sbat=$(REFIND_SBAT_CSV) \
-+		$(OBJCOPY) --preserve-dates --set-section-alignment '.sbat=512' \
-+		    --add-section .sbat=$(REFIND_SBAT_CSV) \
- 		    --adjust-section-vma .sbat+10000000 ./drivers_$(FILENAME_CODE)/$$BASENAME\_$(FILENAME_CODE).efi ; \
- 	done
- endif
-diff --git a/filesystems/Make.gnuefi b/filesystems/Make.gnuefi
-index 70e4ad6..2329659 100644
---- a/filesystems/Make.gnuefi
-+++ b/filesystems/Make.gnuefi
-@@ -38,7 +38,7 @@ $(TARGET): $(SHLIB_TARGET)
- 	           -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
- 		   -j .reloc --strip-unneeded $(FORMAT_DRIVER) $< $@
- ifneq ($(OMIT_SBAT), 1)
--		   $(OBJCOPY) --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
-+		   $(OBJCOPY) --preserve-dates --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
- 		   --adjust-section-vma .sbat+10000000 $@
- endif
- 	chmod a-x $(TARGET)
-diff --git a/gptsync/Make.gnuefi b/gptsync/Make.gnuefi
-index b6c0763..49aff13 100644
---- a/gptsync/Make.gnuefi
-+++ b/gptsync/Make.gnuefi
-@@ -35,7 +35,7 @@ $(TARGET): $(SHLIB_TARGET)
- 	           -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
- 		   -j .reloc --strip-unneeded  $(FORMAT) $< $@
- ifneq ($(OMIT_SBAT), 1)
--	$(OBJCOPY) --add-section .sbat=../$(REFIND_SBAT_CSV) \
-+	$(OBJCOPY) --preserve-dates --add-section .sbat=../$(REFIND_SBAT_CSV) \
- 		   --adjust-section-vma .sbat+10000000 $@
- endif
- 	chmod a-x $(TARGET)
-diff --git a/refind/Makefile b/refind/Makefile
-index 73be8e5..880bd22 100644
---- a/refind/Makefile
-+++ b/refind/Makefile
-@@ -54,7 +54,7 @@ $(TARGET): $(SHLIB_TARGET)
- 		   -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
- 		   -j .reloc --strip-unneeded $(FORMAT) $< $@
- ifneq ($(OMIT_SBAT), 1)
--	    $(OBJCOPY) --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
-+	    $(OBJCOPY) --preserve-dates --add-section .sbat=$(SRCDIR)/../$(REFIND_SBAT_CSV) \
- 		       --adjust-section-vma .sbat+10000000 $@
- endif
- 	chmod a-x $(TARGET)
diff --git a/pkgs/by-name/re/refind/0003-fix-gnu-efi-3.0.18-setmem.patch b/pkgs/by-name/re/refind/0003-fix-gnu-efi-3.0.18-setmem.patch
deleted file mode 100644
index b5d9d2692883..000000000000
--- a/pkgs/by-name/re/refind/0003-fix-gnu-efi-3.0.18-setmem.patch
+++ /dev/null
@@ -1,77 +0,0 @@
-The same commit from gnu-efi that changed CopyMem in a way that broke refind also changed SetMem.
-This patch attempts to fix it in the same way upstream fixed CopyMem.
-
-The commit: https://sourceforge.net/p/gnu-efi/code/ci/deb8a7f267d96299b9aa41300539f617db54c2a9/
-The bug: https://bugs.gentoo.org/934474
-
---- a/gptsync/gptsync.c
-+++ b/gptsync/gptsync.c
-@@ -164,7 +164,7 @@ static UINTN write_mbr(VOID)
-     }
-     if (!have_bootcode) {
-         // no boot code found in the MBR, add the syslinux MBR code
--        SetMem(sector, MBR_BOOTCODE_SIZE, 0);
-+        refit_call3_wrapper(gBS->SetMem, sector, MBR_BOOTCODE_SIZE, 0);
-         refit_call3_wrapper(gBS->CopyMem, sector, syslinux_mbr, SYSLINUX_MBR_SIZE);
-     }
- 
---- a/libeg/lodepng_xtra.c
-+++ b/libeg/lodepng_xtra.c
-@@ -87,7 +87,7 @@ int MyStrlen(const char *InString) {
- } // int MyStrlen()
- 
- VOID *MyMemSet(VOID *s, int c, size_t n) {
--    SetMem(s, c, n);
-+    MySetMem(s, c, n);
-     return s;
- }
- 
---- a/refind/config.c
-+++ b/refind/config.c
-@@ -667,7 +667,7 @@ VOID ReadConfig(CHAR16 *FileName)
-             HandleStrings(TokenList, TokenCount, &(GlobalConfig.DriverDirs));
- 
-         } else if (MyStriCmp(TokenList[0], L"showtools")) {
--            SetMem(GlobalConfig.ShowTools, NUM_TOOLS * sizeof(UINTN), 0);
-+            MySetMem(GlobalConfig.ShowTools, NUM_TOOLS * sizeof(UINTN), 0);
-             GlobalConfig.HiddenTags = FALSE;
-             for (i = 1; (i < TokenCount) && (i < NUM_TOOLS); i++) {
-                 FlagName = TokenList[i];
---- a/refind/launch_legacy.c
-+++ b/refind/launch_legacy.c
-@@ -114,7 +114,7 @@ static EFI_STATUS ActivateMbrPartition(IN EFI_BLOCK_IO *BlockIO, IN UINTN Partit
-     }
-     if (!HaveBootCode) {
-         // no boot code found in the MBR, add the syslinux MBR code
--        SetMem(SectorBuffer, MBR_BOOTCODE_SIZE, 0);
-+        MySetMem(SectorBuffer, MBR_BOOTCODE_SIZE, 0);
-         MyCopyMem(SectorBuffer, syslinux_mbr, SYSLINUX_MBR_SIZE);
-     }
- 
---- a/refind/lib.c
-+++ b/refind/lib.c
-@@ -651,7 +651,7 @@ static VOID SetFilesystemData(IN UINT8 *Buffer, IN UINTN BufferSize, IN OUT REFI
- 
-     LOG(2, LOG_LINE_NORMAL, L"Identifying filesystem types....");
-     if ((Buffer != NULL) && (Volume != NULL)) {
--        SetMem(&(Volume->VolUuid), sizeof(EFI_GUID), 0);
-+        MySetMem(&(Volume->VolUuid), sizeof(EFI_GUID), 0);
-         Volume->FSType = FS_TYPE_UNKNOWN;
- 
-         if (BufferSize >= (1024 + 100)) {
---- a/refind/lib.h
-+++ b/refind/lib.h
-@@ -133,10 +133,13 @@ VOID MyFreePool(IN OUT VOID *Pointer);
- 
- // When using GNU-EFI, call the EFI's built-in gBS->CopyMem() function, because
- // GNU-EFI 3.0.18 changed its CopyMem() definition in a way that broke rEFInd.
-+// Same for SetMem
- #ifdef __MAKEWITH_GNUEFI
- #define MyCopyMem(Dest, Src, len) refit_call3_wrapper(gBS->CopyMem, Dest, Src, len)
-+#define MySetMem(Dest, Src, len) refit_call3_wrapper(gBS->SetMem, Dest, Src, len)
- #else
- #define MyCopyMem(Dest, Src, len) CopyMem(Dest, Src, len)
-+#define MySetMem(Dest, Src, len) SetMem(Dest, Src, len)
- #endif
- 
- BOOLEAN EjectMedia(VOID);
diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
deleted file mode 100644
index 05ab010105c0..000000000000
--- a/pkgs/by-name/re/refind/package.nix
+++ /dev/null
@@ -1,219 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  gnu-efi,
-  nixosTests,
-  efibootmgr,
-  openssl,
-  withSbsigntool ? false, # currently, cross compiling sbsigntool is broken, so default to false
-  sbsigntool,
-  makeWrapper,
-  installShellFiles,
-}:
-
-let
-  archids = {
-    x86_64-linux = {
-      hostarch = "x86_64";
-      efiPlatform = "x64";
-    };
-    i686-linux = rec {
-      hostarch = "ia32";
-      efiPlatform = hostarch;
-    };
-    aarch64-linux = {
-      hostarch = "aarch64";
-      efiPlatform = "aa64";
-    };
-  };
-
-  inherit
-    (archids.${stdenv.hostPlatform.system}
-      or (throw "unsupported system: ${stdenv.hostPlatform.system}")
-    )
-    hostarch
-    efiPlatform
-    ;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "refind";
-  version = "0.14.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/refind/${finalAttrs.version}/refind-src-${finalAttrs.version}.tar.gz";
-    hash = "sha256-99k86A2na4bFZygeoiW2qHkHzob/dyM8k1elIsEVyPA=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  patches = [
-    # Removes hardcoded toolchain for aarch64, allowing successful aarch64 builds.
-    ./0001-toolchain.patch
-    # Avoid leaking the build timestamp
-    # https://sourceforge.net/p/refind/code/merge-requests/53/
-    ./0002-preserve-dates.patch
-
-    # gnu-efi 4 compatibility
-    (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/refind/-/raw/0.14.2-2/fix-target-option.patch";
-      hash = "sha256-8JxTlgbbgZnXxRrqbPMIBcuT5KEbwXQ8eURKZXeVLU0=";
-    })
-    (fetchpatch {
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/refind/-/raw/0.14.2-2/gnu-efi-4-compat.patch";
-      hash = "sha256-F37fCfVhLJBQB8HnNYMN4lSA/+wfuRKUgkT8PBSdkOs=";
-    })
-    # gnu-efi >= 3.0.18 makes SetMem() EFIAPI (ms_abi on x86_64), but rEFInd
-    # calls it with the SysV ABI when built with gnu-efi, so it gets a size of 0
-    # and clears nothing: e.g. `showtools` appends the default tools instead of
-    # replacing them. Route these calls through gBS->SetMem(), as upstream
-    # already does for CopyMem().
-    # Vendored from Gentoo, whose gitweb is not reliable enough to fetch from:
-    # https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-boot/refind/files/refind-0.14.2-fix-gnu-efi-3.0.18.patch?id=7cea90df5543b29b629b40e12235e3cc864bc698
-    # https://bugs.gentoo.org/934474
-    ./0003-fix-gnu-efi-3.0.18-setmem.patch
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    installShellFiles
-  ];
-
-  buildInputs = [ gnu-efi ];
-
-  hardeningDisable = [ "stackprotector" ];
-
-  makeFlags = [
-    "prefix="
-    "EFIINC=${gnu-efi}/include/efi"
-    "EFILIB=${gnu-efi}/lib"
-    "GNUEFILIB=${gnu-efi}/lib"
-    "EFICRT0=${gnu-efi}/lib"
-    "HOSTARCH=${hostarch}"
-    "ARCH=${hostarch}"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-    # aarch64 is special for GNU-EFI, see BUILDING.txt
-    "GNUEFI_ARM64_TARGET_SUPPORT=y"
-  ];
-
-  buildFlags = [
-    "gnuefi"
-    "fs_gnuefi"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -d $out/bin/
-    install -d $out/share/refind/drivers_${efiPlatform}/
-    install -d $out/share/refind/tools_${efiPlatform}/
-    install -d $out/share/refind/docs/html/
-    install -d $out/share/refind/docs/Styles/
-    install -d $out/share/refind/fonts/
-    install -d $out/share/refind/icons/
-    install -d $out/share/refind/images/
-    install -d $out/share/refind/keys/
-
-    # refind uefi app
-    install -D -m0644 refind/refind_${efiPlatform}.efi $out/share/refind/refind_${efiPlatform}.efi
-
-    # uefi drivers
-    install -D -m0644 drivers_${efiPlatform}/*.efi $out/share/refind/drivers_${efiPlatform}/
-
-    # uefi apps
-    install -D -m0644 gptsync/gptsync_${efiPlatform}.efi $out/share/refind/tools_${efiPlatform}/gptsync_${efiPlatform}.efi
-
-    # helper scripts
-    install -D -m0755 refind-install $out/bin/refind-install
-    install -D -m0755 mkrlconf $out/bin/refind-mkrlconf
-    install -D -m0755 mvrefind $out/bin/refind-mvrefind
-    install -D -m0755 fonts/mkfont.sh $out/bin/refind-mkfont
-
-    # sample config files
-    install -D -m0644 refind.conf-sample $out/share/refind/refind.conf-sample
-
-    # docs
-    install -D -m0644 docs/refind/* $out/share/refind/docs/html/
-    install -D -m0644 docs/Styles/* $out/share/refind/docs/Styles/
-    installManPage docs/man/*.8
-    install -D -m0644 README.txt $out/share/refind/docs/README.txt
-    install -D -m0644 NEWS.txt $out/share/refind/docs/NEWS.txt
-    install -D -m0644 BUILDING.txt $out/share/refind/docs/BUILDING.txt
-    install -D -m0644 CREDITS.txt $out/share/refind/docs/CREDITS.txt
-
-    # fonts
-    install -D -m0644 fonts/* $out/share/refind/fonts/
-    rm -f $out/share/refind/fonts/mkfont.sh
-
-    # icons
-    install -D -m0644 icons/*.png $out/share/refind/icons/
-
-    # images
-    install -D -m0644 images/*.{png,bmp} $out/share/refind/images/
-
-    # keys
-    install -D -m0644 keys/* $out/share/refind/keys/
-
-    # Fix variable definition of 'RefindDir' which is used to locate ressource files.
-    sed -i "s,\bRefindDir=\"\$This.*,RefindDir=$out/share/refind,g" $out/bin/refind-install
-
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    wrapProgram $out/bin/refind-install \
-      --prefix PATH : ${
-        lib.makeBinPath (
-          [
-            efibootmgr
-            openssl
-          ]
-          ++ lib.optional withSbsigntool sbsigntool
-        )
-      }
-    wrapProgram $out/bin/refind-mvrefind \
-      --prefix PATH : ${lib.makeBinPath [ efibootmgr ]}
-  '';
-
-  passthru.tests = {
-    uefiCdrom = nixosTests.boot.uefiCdrom;
-    inherit (nixosTests) refind;
-  };
-
-  meta = {
-    description = "Graphical {,U}EFI boot manager";
-    longDescription = ''
-      rEFInd is a graphical boot manager for EFI- and UEFI-based
-      computers, such as all Intel-based Macs and recent (most 2011
-      and later) PCs. rEFInd presents a boot menu showing all the EFI
-      boot loaders on the EFI-accessible partitions, and optionally
-      BIOS-bootable partitions on Macs. EFI-compatible OSes, including
-      Linux, provide boot loaders that rEFInd can detect and
-      launch. rEFInd can launch Linux EFI boot loaders such as ELILO,
-      GRUB Legacy, GRUB 2, and 3.3.0 and later kernels with EFI stub
-      support. EFI filesystem drivers for ext2/3/4fs, ReiserFS, HFS+,
-      and ISO-9660 enable rEFInd to read boot loaders from these
-      filesystems, too. rEFInd's ability to detect boot loaders at
-      runtime makes it very easy to use, particularly when paired with
-      Linux kernels that provide EFI stub support.
-    '';
-    homepage = "http://refind.sourceforge.net/";
-    maintainers = with lib.maintainers; [
-      johnrtitor
-      RossComputerGuy
-    ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    license = lib.licenses.gpl3Plus;
-  };
-
-})
