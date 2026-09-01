From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: retain the current counted entry
Date: Tue, 01 Sep 2026 16:49:23 +0000
Message-ID: <558850.patch.ca71334190b0@nixpkgs.nixlore.dev>
In-Reply-To: <558850@nixpkgs.nixlore.dev>
References: <558850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558850/commits/ca71334190b0bb221c14d59e6df34ffe7fbcc681
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LoaderBootCountPath remains valid for the lifetime of an EFI boot. An online boot loader update could garbage-collect its entry after the booted generation fell outside configurationLimit, leaving a later systemd-bless-boot invocation unable to mark that boot successful.

Retain the validated content-addressed entry and its referenced boot files while the EFI variable identifies it. A subsequent firmware boot updates the volatile variable, allowing the old files to be collected normally.

Assisted-by: OpenAI Codex (GPT-5)
Signed-off-by: Ian Holloway <72767437+IanHollow@users.noreply.github.com>
---
 .../systemd-boot/systemd-boot-builder.py      |  87 +++++++++-
 nixos/tests/systemd-boot.nix                  | 163 ++++++++++++++++--
 2 files changed, 237 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 6ee42b7957d7..cb6344f199fa 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -15,7 +15,7 @@ import warnings
 import json
 from typing import NamedTuple, Any, Protocol, Sequence
 from dataclasses import dataclass
-from pathlib import Path
+from pathlib import Path, PurePosixPath
 
 # These values will be replaced with actual values during the package build
 EFI_SYS_MOUNT_POINT = Path("@efiSysMountPoint@")
@@ -39,6 +39,9 @@ CHECK_MOUNTPOINTS = "@checkMountpoints@"
 STORE_DIR = "@storeDir@"
 BOOT_COUNTING_TRIES = "@bootCountingTries@"
 BOOT_COUNTING = "@bootCounting@" == "True"
+LOADER_BOOT_COUNT_PATH = Path(
+    "/sys/firmware/efi/efivars/LoaderBootCountPath-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"
+)
 
 
 @dataclass(frozen=True)
@@ -620,8 +623,90 @@ def remove_extra_files() -> None:
     extra_files_dir.mkdir(parents=True, exist_ok=True)
 
 
+def booted_entry_gc_roots() -> set[Path]:
+    try:
+        variable = LOADER_BOOT_COUNT_PATH.read_bytes()
+    except FileNotFoundError:
+        return set()
+    except OSError as error:
+        print(
+            f"warning: failed to read {LOADER_BOOT_COUNT_PATH}: {error}",
+            file=sys.stderr,
+        )
+        return set()
+
+    try:
+        # efivarfs prefixes variable data with a native-endian uint32 containing
+        # its attributes. LoaderBootCountPath itself is a UTF-16LE EFI path.
+        boot_count_path = variable[4:].decode("utf-16-le").rstrip("\0")
+    except UnicodeDecodeError as error:
+        print(
+            f"warning: failed to decode {LOADER_BOOT_COUNT_PATH}: {error}",
+            file=sys.stderr,
+        )
+        return set()
+
+    match = re.fullmatch(
+        r"\\loader\\entries\\nixos-(?P<hash>[0-9a-f]{64})"
+        r"\+(?P<left>[0-9]+)(?:-(?P<done>[0-9]+))?\.conf",
+        boot_count_path,
+    )
+    if match is None:
+        return set()
+
+    contents_hash = match.group("hash")
+    prefix = f"nixos-{contents_hash}"
+    done = match.group("done")
+    failed_counter = "+0" + (f"-{done}" if done is not None else "")
+    entry_names = {
+        PurePosixPath(boot_count_path.replace("\\", "/")).name,
+        f"{prefix}.conf",
+        f"{prefix}{failed_counter}.conf",
+    }
+
+    keep: set[Path] = set()
+    entries_dir = BOOT_MOUNT_POINT / "loader/entries"
+    for entry_name in entry_names:
+        entry_path = entries_dir / entry_name
+        try:
+            contents = entry_path.read_bytes()
+        except FileNotFoundError:
+            continue
+        except OSError as error:
+            print(f"warning: failed to read {entry_path}: {error}", file=sys.stderr)
+            continue
+
+        # NixOS entry names are content-addressed. Do not trust an EFI variable
+        # to retain files unless the entry content matches the name it selected.
+        if hashlib.sha256(contents).hexdigest() != contents_hash:
+            continue
+
+        try:
+            lines = contents.decode("utf-8").splitlines()
+        except UnicodeDecodeError:
+            continue
+
+        keep.add(entry_path)
+        for line in lines:
+            field, separator, value = line.partition(" ")
+            if separator == "" or field not in {"linux", "initrd", "devicetree"}:
+                continue
+
+            referenced_path = PurePosixPath(value)
+            relative_parts = referenced_path.parts[1:]
+            if (
+                referenced_path.is_absolute()
+                and ".." not in referenced_path.parts
+                and relative_parts[: len(NIXOS_DIR.parts)] == NIXOS_DIR.parts
+            ):
+                keep.add(BOOT_MOUNT_POINT.joinpath(*relative_parts))
+
+    return keep
+
+
 def garbage_collect(gc_roots: BootFileList) -> None:
     keep = {BOOT_MOUNT_POINT / gc_root.path for gc_root in gc_roots}
+    keep.update(booted_entry_gc_roots())
 
     def delete_path(e: os.DirEntry) -> None:
         if e.is_file(follow_symlinks=True) and Path(e.path) not in keep:
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 2d24c5a12555..0a6bb5f684a9 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -187,6 +187,9 @@ let
       withBootCounting ? false,
       ...
     }:
+    let
+      bootCountingTries = 3;
+    in
     runTest (
       { lib, ... }:
       {
@@ -195,15 +198,41 @@ let
         meta.maintainers = with lib.maintainers; [ julienmalka ];
 
         nodes = {
-          inherit common;
+          common =
+            { pkgs, ... }:
+            {
+              imports = [ common ];
+              boot.initrd.extraFiles."/etc/generation-marker".source =
+                pkgs.writeText "generation-marker" "generation 1";
+              boot.loader.systemd-boot.bootCounting = {
+                enable = withBootCounting;
+                tries = bootCountingTries;
+              };
+            };
           machine =
             { nodes, ... }:
             {
               imports = [ common ];
 
-              boot.loader.systemd-boot.bootCounting.enable = withBootCounting;
+              boot.loader.systemd-boot.bootCounting = {
+                enable = withBootCounting;
+                tries = bootCountingTries;
+              };
               boot.loader.systemd-boot.memtest86.enable = true;
 
+              # Keep the current entry counted until the test explicitly
+              # allows systemd-bless-boot to mark it successful.
+              systemd.services.hold-boot-complete = lib.mkIf withBootCounting {
+                requiredBy = [ "boot-complete.target" ];
+                before = [ "boot-complete.target" ];
+                serviceConfig.Type = "oneshot";
+                script = ''
+                  while [[ ! -e /run/allow-boot-complete ]]; do
+                    sleep 0.1
+                  done
+                '';
+              };
+
               # These are configs for different nodes, but we'll use them here in `machine`
               system.extraDependencies = [
                 nodes.common.system.build.toplevel
@@ -223,18 +252,128 @@ let
             machine.succeed("nix-env -p /nix/var/nix/profiles/system --set ${baseSystem}")
             machine.succeed("nix-env -p /nix/var/nix/profiles/system --delete-generations 1")
 
-            conf_file = check_generation(1)[0]
-            new_conf_file = conf_file.replace(".conf", "+1-3.conf")
-
-            # At this point generation 1 has already been marked as good so we reintroduce counters artificially
             ${lib.optionalString withBootCounting ''
-              machine.succeed(f"mv {conf_file} {new_conf_file}")
+              import base64
+              import re
+              import shlex
+
+              boot_count_variable = (
+                  "/sys/firmware/efi/efivars/"
+                  "LoaderBootCountPath-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"
+              )
+              def read_boot_count_path() -> str:
+                  return base64.b64decode(
+                      machine.succeed(f"base64 -w0 {boot_count_variable}")
+                  )[4:].decode("utf-16-le").rstrip("\0")
+
+              def entry_boot_files(conf_file: str) -> set[str]:
+                  contents = machine.succeed(
+                      f"cat -- {shlex.quote(conf_file)}"
+                  )
+                  boot_files = set()
+                  for line in contents.splitlines():
+                      field, separator, value = line.partition(" ")
+                      if separator and field in {"linux", "initrd", "devicetree"}:
+                          boot_files.add(f"/boot/{value.lstrip('/')}")
+                  assert boot_files, contents
+                  return boot_files
+
+              boot_count_path = read_boot_count_path()
+              match = re.fullmatch(
+                  r"\\loader\\entries\\(?P<prefix>nixos-[0-9a-f]{64})"
+                  r"\+(?P<left>[0-9]+)(?:-(?P<done>[0-9]+))?\.conf",
+                  boot_count_path,
+              )
+              assert match is not None, boot_count_path
+              entry_prefix = match.group("prefix")
+              done = match.group("done")
+              done_suffix = f"-{done}" if done is not None else ""
+              counted_conf = "/boot" + boot_count_path.replace("\\", "/")
+              successful_conf = f"/boot/loader/entries/{entry_prefix}.conf"
+              failed_conf = (
+                  f"/boot/loader/entries/{entry_prefix}+0{done_suffix}.conf"
+              )
+              stale_conf = f"/boot/loader/entries/{entry_prefix}+1-999.conf"
+
+              machine.succeed(f"test -e {shlex.quote(counted_conf)}")
+              referenced_boot_files = entry_boot_files(counted_conf)
+
+              # Only the current, successful, and failed forms of the booted
+              # entry are valid GC roots. Another counted form remains stale.
+              machine.succeed(
+                  f"cp -- {shlex.quote(counted_conf)} {shlex.quote(failed_conf)}"
+              )
+              machine.succeed(
+                  f"cp -- {shlex.quote(counted_conf)} {shlex.quote(stale_conf)}"
+              )
+              machine.succeed(
+                  f"cp -- {shlex.quote(counted_conf)} {shlex.quote(successful_conf)}"
+              )
+              machine.succeed(
+                  f"echo '# hash mismatch' >> {shlex.quote(successful_conf)}"
+              )
+              machine.succeed("${baseSystem}/bin/switch-to-configuration boot")
+              machine.succeed(f"test -e {shlex.quote(counted_conf)}")
+              machine.succeed(f"test -e {shlex.quote(failed_conf)}")
+              machine.fail(f"test -e {shlex.quote(stale_conf)}")
+              machine.fail(f"test -e {shlex.quote(successful_conf)}")
+              generation_2_conf = check_generation(
+                  2, tries_left=${toString bootCountingTries}
+              )[0]
+              generation_1_only_files = referenced_boot_files.difference(
+                  entry_boot_files(generation_2_conf)
+              )
+              assert generation_1_only_files, referenced_boot_files
+              for boot_file in sorted(generation_1_only_files):
+                  machine.succeed(f"test -e {shlex.quote(boot_file)}")
+
+              # Blessing still succeeds after the booted generation falls
+              # outside the configured generation limit.
+              machine.succeed("touch /run/allow-boot-complete")
+              machine.wait_for_unit("systemd-bless-boot.service")
+              machine.fail(f"test -e {shlex.quote(counted_conf)}")
+              machine.succeed(f"test -e {shlex.quote(successful_conf)}")
+
+              # The successful form and its boot files remain protected on a
+              # later online update during the same firmware boot.
+              machine.succeed("${baseSystem}/bin/switch-to-configuration boot")
+              machine.succeed(f"test -e {shlex.quote(successful_conf)}")
+              for boot_file in sorted(generation_1_only_files):
+                  machine.succeed(f"test -e {shlex.quote(boot_file)}")
+
+              generation_2_prefix = generation_2_conf.rsplit("/", 1)[1].removesuffix(
+                  "+${toString bootCountingTries}.conf"
+              )
+
+              machine.shutdown()
+              machine.start()
+              machine.wait_for_unit("multi-user.target")
+
+              new_boot_count_path = read_boot_count_path()
+              assert new_boot_count_path != boot_count_path
+              assert new_boot_count_path.startswith(
+                  f"\\loader\\entries\\{generation_2_prefix}+"
+              )
+
+              # The EFI variable now identifies generation 2, so the old
+              # entry can be garbage-collected by the next boot loader update.
+              machine.succeed("${baseSystem}/bin/switch-to-configuration boot")
+              machine.fail(
+                  "grep --files-with-matches 'version Generation 1 NixOS' /boot/loader/entries/nixos-*.conf"
+              )
+              for boot_file in sorted(generation_1_only_files):
+                  machine.fail(f"test -e {shlex.quote(boot_file)}")
+              machine.succeed("touch /run/allow-boot-complete")
+              machine.wait_for_unit("systemd-bless-boot.service")
+              check_generation(2)
+            ''}
+            ${lib.optionalString (!withBootCounting) ''
+              machine.succeed("${baseSystem}/bin/switch-to-configuration boot")
+              machine.fail(
+                  "grep --files-with-matches 'version Generation 1 NixOS' /boot/loader/entries/nixos-*.conf"
+              )
+              check_generation(2)
             ''}
-            machine.succeed("${baseSystem}/bin/switch-to-configuration boot")
-            machine.fail(
-              "grep --files-with-matches 'version Generation 1 NixOS' /boot/loader/entries/nixos-*.conf"
-            )
-            check_generation(2)
           '';
       }
     );
