From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] nixos/systemd-boot-builder: format
Date: Mon, 29 Sep 2025 13:15:15 +0000
Message-ID: <447173.patch.ac2410be5d06@nixpkgs.nixlore.dev>
In-Reply-To: <447173@nixpkgs.nixlore.dev>
References: <447173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447173/commits/ac2410be5d061a429601d12b0676c7adcbb8cbb5
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemd-boot/systemd-boot-builder.py      | 197 +++++++++++++-----
 1 file changed, 143 insertions(+), 54 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 90241b92cd5f..2804aecbddb5 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -19,9 +19,11 @@ from pathlib import Path
 EFI_SYS_MOUNT_POINT = Path("@efiSysMountPoint@")
 BOOT_MOUNT_POINT = Path("@bootMountPoint@")
 LOADER_CONF = EFI_SYS_MOUNT_POINT / "loader/loader.conf"  # Always stored on the ESP
-NIXOS_DIR = Path("@nixosDir@".strip("/")) # Path relative to the XBOOTLDR or ESP mount point
+NIXOS_DIR = Path(
+    "@nixosDir@".strip("/")
+)  # Path relative to the XBOOTLDR or ESP mount point
 TIMEOUT = "@timeout@"
-EDITOR = "@editor@" == "1" # noqa: PLR0133
+EDITOR = "@editor@" == "1"  # noqa: PLR0133
 CONSOLE_MODE = "@consoleMode@"
 BOOTSPEC_TOOLS = "@bootspecTools@"
 DISTRO_NAME = "@distroName@"
@@ -35,6 +37,7 @@ COPY_EXTRA_FILES = "@copyExtraFiles@"
 CHECK_MOUNTPOINTS = "@checkMountpoints@"
 STORE_DIR = "@storeDir@"
 
+
 @dataclass
 class BootSpec:
     init: Path
@@ -54,9 +57,13 @@ libc = ctypes.CDLL("libc.so.6")
 
 FILE = None | int
 
-def run(cmd: Sequence[str | Path], stdout: FILE = None) -> subprocess.CompletedProcess[str]:
+
+def run(
+    cmd: Sequence[str | Path], stdout: FILE = None
+) -> subprocess.CompletedProcess[str]:
     return subprocess.run(cmd, check=True, text=True, stdout=stdout)
 
+
 class SystemIdentifier(NamedTuple):
     profile: str | None
     generation: int
@@ -73,17 +80,23 @@ def copy_if_not_exists(source: Path, dest: Path) -> None:
 
 def generation_dir(profile: str | None, generation: int) -> Path:
     if profile:
-        return Path(f"/nix/var/nix/profiles/system-profiles/{profile}-{generation}-link")
+        return Path(
+            f"/nix/var/nix/profiles/system-profiles/{profile}-{generation}-link"
+        )
     else:
         return Path(f"/nix/var/nix/profiles/system-{generation}-link")
 
-def system_dir(profile: str | None, generation: int, specialisation: str | None) -> Path:
+
+def system_dir(
+    profile: str | None, generation: int, specialisation: str | None
+) -> Path:
     d = generation_dir(profile, generation)
     if specialisation:
         return d / "specialisation" / specialisation
     else:
         return d
 
+
 BOOT_ENTRY = """title {title}
 sort-key {sort_key}
 version Generation {generation} {description}
@@ -92,7 +105,10 @@ initrd {initrd}
 options {kernel_params}
 """
 
-def generation_conf_filename(profile: str | None, generation: int, specialisation: str | None) -> str:
+
+def generation_conf_filename(
+    profile: str | None, generation: int, specialisation: str | None
+) -> str:
     pieces = [
         "nixos",
         profile or None,
@@ -103,11 +119,16 @@ def generation_conf_filename(profile: str | None, generation: int, specialisatio
     return "-".join(p for p in pieces if p) + ".conf"
 
 
-def write_loader_conf(profile: str | None, generation: int, specialisation: str | None) -> None:
+def write_loader_conf(
+    profile: str | None, generation: int, specialisation: str | None
+) -> None:
     tmp = LOADER_CONF.with_suffix(".tmp")
-    with tmp.open('x') as f:
+    with tmp.open("x") as f:
         f.write(f"timeout {TIMEOUT}\n")
-        f.write("default %s\n" % generation_conf_filename(profile, generation, specialisation))
+        f.write(
+            "default %s\n"
+            % generation_conf_filename(profile, generation, specialisation)
+        )
         if not EDITOR:
             f.write("editor 0\n")
         if REBOOT_FOR_BITLOCKER:
@@ -127,7 +148,9 @@ def get_bootspec(profile: str | None, generation: int) -> BootSpec:
             try:
                 bootspec_json = json.load(f)
             except ValueError as e:
-                print(f"error: Malformed Json: {e}, in {boot_json_path}", file=sys.stderr)
+                print(
+                    f"error: Malformed Json: {e}, in {boot_json_path}", file=sys.stderr
+                )
                 sys.exit(1)
     else:
         boot_json_str = run(
@@ -143,17 +166,18 @@ def get_bootspec(profile: str | None, generation: int) -> BootSpec:
         bootspec_json = json.loads(boot_json_str)
     return bootspec_from_json(bootspec_json)
 
+
 def bootspec_from_json(bootspec_json: dict[str, Any]) -> BootSpec:
-    specialisations = bootspec_json['org.nixos.specialisation.v1']
+    specialisations = bootspec_json["org.nixos.specialisation.v1"]
     specialisations = {k: bootspec_from_json(v) for k, v in specialisations.items()}
-    systemdBootExtension = bootspec_json.get('org.nixos.systemd-boot', {})
-    sortKey = systemdBootExtension.get('sortKey', 'nixos')
-    devicetree = systemdBootExtension.get('devicetree')
+    systemdBootExtension = bootspec_json.get("org.nixos.systemd-boot", {})
+    sortKey = systemdBootExtension.get("sortKey", "nixos")
+    devicetree = systemdBootExtension.get("devicetree")
 
     if devicetree:
         devicetree = Path(devicetree)
 
-    main_json = bootspec_json['org.nixos.bootspec.v1']
+    main_json = bootspec_json["org.nixos.bootspec.v1"]
     for attr in ("kernel", "initrd", "toplevel"):
         if attr in main_json:
             main_json[attr] = Path(main_json[attr])
@@ -172,24 +196,35 @@ def copy_from_file(file: Path, dry_run: bool = False) -> Path:
     store_file_path = file.resolve()
     suffix = store_file_path.name
     store_subdir = store_file_path.relative_to(STORE_DIR).parts[0]
-    efi_file_path = NIXOS_DIR / (f"{suffix}.efi" if suffix == store_subdir else f"{store_subdir}-{suffix}.efi")
+    efi_file_path = NIXOS_DIR / (
+        f"{suffix}.efi" if suffix == store_subdir else f"{store_subdir}-{suffix}.efi"
+    )
     if not dry_run:
         copy_if_not_exists(store_file_path, BOOT_MOUNT_POINT / efi_file_path)
     return efi_file_path
 
 
-def write_entry(profile: str | None, generation: int, specialisation: str | None,
-                machine_id: str | None, bootspec: BootSpec, current: bool) -> None:
+def write_entry(
+    profile: str | None,
+    generation: int,
+    specialisation: str | None,
+    machine_id: str | None,
+    bootspec: BootSpec,
+    current: bool,
+) -> None:
     if specialisation:
         bootspec = bootspec.specialisations[specialisation]
     kernel = copy_from_file(bootspec.kernel)
     initrd = copy_from_file(bootspec.initrd)
-    devicetree = copy_from_file(bootspec.devicetree) if bootspec.devicetree is not None else None
+    devicetree = (
+        copy_from_file(bootspec.devicetree) if bootspec.devicetree is not None else None
+    )
 
     title = "{name}{profile}{specialisation}".format(
         name=DISTRO_NAME,
         profile=" [" + profile + "]" if profile else "",
-        specialisation=" (%s)" % specialisation if specialisation else "")
+        specialisation=" (%s)" % specialisation if specialisation else "",
+    )
 
     try:
         if bootspec.initrdSecrets is not None:
@@ -199,26 +234,40 @@ def write_entry(profile: str | None, generation: int, specialisation: str | None
             print("failed to create initrd secrets!", file=sys.stderr)
             sys.exit(1)
         else:
-            print("warning: failed to create initrd secrets "
-                  f'for "{title} - Configuration {generation}", an older generation', file=sys.stderr)
-            print("note: this is normal after having removed "
-                  "or renamed a file in `boot.initrd.secrets`", file=sys.stderr)
-    entry_file = BOOT_MOUNT_POINT / "loader/entries" / generation_conf_filename(profile, generation, specialisation)
+            print(
+                "warning: failed to create initrd secrets "
+                f'for "{title} - Configuration {generation}", an older generation',
+                file=sys.stderr,
+            )
+            print(
+                "note: this is normal after having removed "
+                "or renamed a file in `boot.initrd.secrets`",
+                file=sys.stderr,
+            )
+    entry_file = (
+        BOOT_MOUNT_POINT
+        / "loader/entries"
+        / generation_conf_filename(profile, generation, specialisation)
+    )
     tmp_path = entry_file.with_suffix(".tmp")
     kernel_params = "init=%s " % bootspec.init
 
     kernel_params = kernel_params + " ".join(bootspec.kernelParams)
     build_time = int(system_dir(profile, generation, specialisation).stat().st_ctime)
-    build_date = datetime.datetime.fromtimestamp(build_time).strftime('%F')
+    build_date = datetime.datetime.fromtimestamp(build_time).strftime("%F")
 
     with tmp_path.open("w") as f:
-        f.write(BOOT_ENTRY.format(title=title,
-                    sort_key=bootspec.sortKey,
-                    generation=generation,
-                    kernel=f"/{kernel}",
-                    initrd=f"/{initrd}",
-                    kernel_params=kernel_params,
-                    description=f"{bootspec.label}, built on {build_date}"))
+        f.write(
+            BOOT_ENTRY.format(
+                title=title,
+                sort_key=bootspec.sortKey,
+                generation=generation,
+                kernel=f"/{kernel}",
+                initrd=f"/{initrd}",
+                kernel_params=kernel_params,
+                description=f"{bootspec.label}, built on {build_date}",
+            )
+        )
         if machine_id is not None:
             f.write("machine-id %s\n" % machine_id)
         if devicetree is not None:
@@ -245,9 +294,7 @@ def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
     configurationLimit = CONFIGURATION_LIMIT
     configurations = [
         SystemIdentifier(
-            profile=profile,
-            generation=int(line.split()[0]),
-            specialisation=None
+            profile=profile, generation=int(line.split()[0]), specialisation=None
         )
         for line in gen_lines
     ]
@@ -256,7 +303,9 @@ def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
 
 def remove_old_entries(gens: list[SystemIdentifier]) -> None:
     rex_profile = re.compile(r"^nixos-(.*)-generation-.*\.conf$")
-    rex_generation = re.compile(r"^nixos.*-generation-([0-9]+)(-specialisation-.*)?\.conf$")
+    rex_generation = re.compile(
+        r"^nixos.*-generation-([0-9]+)(-specialisation-.*)?\.conf$"
+    )
     known_paths = []
     for gen in gens:
         bootspec = get_bootspec(gen.profile, gen.generation)
@@ -264,7 +313,9 @@ def remove_old_entries(gens: list[SystemIdentifier]) -> None:
         known_paths.append(copy_from_file(bootspec.initrd, True).name)
         if bootspec.devicetree is not None:
             known_paths.append(copy_from_file(bootspec.devicetree, True).name)
-    for path in (BOOT_MOUNT_POINT / "loader/entries").glob("nixos*-generation-[1-9]*.conf", case_sensitive=False):
+    for path in (BOOT_MOUNT_POINT / "loader/entries").glob(
+        "nixos*-generation-[1-9]*.conf", case_sensitive=False
+    ):
         if rex_profile.match(path.name):
             prof = rex_profile.sub(r"\1", path.name)
         else:
@@ -291,12 +342,13 @@ def cleanup_esp() -> None:
 def get_profiles() -> list[str]:
     system_profiles = Path("/nix/var/nix/profiles/system-profiles/")
     if system_profiles.is_dir():
-        return [x.name
-            for x in system_profiles.iterdir()
-            if not x.name.endswith("-link")]
+        return [
+            x.name for x in system_profiles.iterdir() if not x.name.endswith("-link")
+        ]
     else:
         return []
 
+
 def install_bootloader(args: argparse.Namespace) -> None:
     try:
         with open("/etc/machine-id") as machine_file:
@@ -307,7 +359,10 @@ def install_bootloader(args: argparse.Namespace) -> None:
         machine_id = None
 
     if os.getenv("NIXOS_INSTALL_GRUB") == "1":
-        warnings.warn("NIXOS_INSTALL_GRUB env var deprecated, use NIXOS_INSTALL_BOOTLOADER", DeprecationWarning)
+        warnings.warn(
+            "NIXOS_INSTALL_GRUB env var deprecated, use NIXOS_INSTALL_BOOTLOADER",
+            DeprecationWarning,
+        )
         os.environ["NIXOS_INSTALL_BOOTLOADER"] = "1"
 
     # flags to pass to bootctl install/update
@@ -351,13 +406,18 @@ def install_bootloader(args: argparse.Namespace) -> None:
         #  ESP: /boot (/dev/disk/by-partuuid/9b39b4c4-c48b-4ebf-bfea-a56b2395b7e0)
         # File: ├─/EFI/systemd/HashTool.efi
         #       └─/EFI/systemd/systemd-bootx64.efi (systemd-boot 255.2)
-        installed_match = re.search(r"^\W+.*/EFI/(?:BOOT|systemd)/.*\.efi \(systemd-boot ([\d.]+[^)]*)\)$",
-                      installed_out, re.IGNORECASE | re.MULTILINE)
+        installed_match = re.search(
+            r"^\W+.*/EFI/(?:BOOT|systemd)/.*\.efi \(systemd-boot ([\d.]+[^)]*)\)$",
+            installed_out,
+            re.IGNORECASE | re.MULTILINE,
+        )
 
         available_match = re.search(r"^\((.*)\)$", available_out)
 
         if installed_match is None:
-            raise Exception("Could not find any previously installed systemd-boot. If you are switching to systemd-boot from a different bootloader, you need to run `nixos-rebuild switch --install-bootloader`")
+            raise Exception(
+                "Could not find any previously installed systemd-boot. If you are switching to systemd-boot from a different bootloader, you need to run `nixos-rebuild switch --install-bootloader`"
+            )
 
         if available_match is None:
             raise Exception("could not determine systemd-boot version")
@@ -366,7 +426,11 @@ def install_bootloader(args: argparse.Namespace) -> None:
         available_version = available_match.group(1)
 
         if installed_version < available_version:
-            print("updating systemd-boot from %s to %s" % (installed_version, available_version), file=sys.stderr)
+            print(
+                "updating systemd-boot from %s to %s"
+                % (installed_version, available_version),
+                file=sys.stderr,
+            )
             run(
                 [f"{SYSTEMD}/bin/bootctl", f"--esp-path={EFI_SYS_MOUNT_POINT}"]
                 + bootctl_flags
@@ -388,14 +452,28 @@ def install_bootloader(args: argparse.Namespace) -> None:
             is_default = Path(bootspec.init).parent == Path(args.default_config)
             write_entry(*gen, machine_id, bootspec, current=is_default)
             for specialisation in bootspec.specialisations.keys():
-                write_entry(gen.profile, gen.generation, specialisation, machine_id, bootspec, current=is_default)
+                write_entry(
+                    gen.profile,
+                    gen.generation,
+                    specialisation,
+                    machine_id,
+                    bootspec,
+                    current=is_default,
+                )
             if is_default:
                 write_loader_conf(*gen)
         except OSError as e:
             # See https://github.com/NixOS/nixpkgs/issues/114552
             if e.errno == errno.EINVAL:
-                profile = f"profile '{gen.profile}'" if gen.profile else "default profile"
-                print("ignoring {} in the list of boot entries because of the following error:\n{}".format(profile, e), file=sys.stderr)
+                profile = (
+                    f"profile '{gen.profile}'" if gen.profile else "default profile"
+                )
+                print(
+                    "ignoring {} in the list of boot entries because of the following error:\n{}".format(
+                        profile, e
+                    ),
+                    file=sys.stderr,
+                )
             else:
                 raise e
 
@@ -425,8 +503,14 @@ def install_bootloader(args: argparse.Namespace) -> None:
 
 
 def main() -> None:
-    parser = argparse.ArgumentParser(description=f"Update {DISTRO_NAME}-related systemd-boot files")
-    parser.add_argument('default_config', metavar='DEFAULT-CONFIG', help=f"The default {DISTRO_NAME} config to boot")
+    parser = argparse.ArgumentParser(
+        description=f"Update {DISTRO_NAME}-related systemd-boot files"
+    )
+    parser.add_argument(
+        "default_config",
+        metavar="DEFAULT-CONFIG",
+        help=f"The default {DISTRO_NAME} config to boot",
+    )
     args = parser.parse_args()
 
     run([CHECK_MOUNTPOINTS])
@@ -440,13 +524,18 @@ def main() -> None:
         # event sync the efi filesystem after each update.
         rc = libc.syncfs(os.open(f"{BOOT_MOUNT_POINT}", os.O_RDONLY))
         if rc != 0:
-            print(f"could not sync {BOOT_MOUNT_POINT}: {os.strerror(rc)}", file=sys.stderr)
+            print(
+                f"could not sync {BOOT_MOUNT_POINT}: {os.strerror(rc)}", file=sys.stderr
+            )
 
         if BOOT_MOUNT_POINT != EFI_SYS_MOUNT_POINT:
             rc = libc.syncfs(os.open(EFI_SYS_MOUNT_POINT, os.O_RDONLY))
             if rc != 0:
-                print(f"could not sync {EFI_SYS_MOUNT_POINT}: {os.strerror(rc)}", file=sys.stderr)
+                print(
+                    f"could not sync {EFI_SYS_MOUNT_POINT}: {os.strerror(rc)}",
+                    file=sys.stderr,
+                )
 
 
-if __name__ == '__main__':
+if __name__ == "__main__":
     main()
