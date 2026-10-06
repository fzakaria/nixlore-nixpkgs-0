From: "Nicholas Gigliotti" <ndgigliotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/systemd-boot: secure UKI inputs and retained generations
Date: Tue, 06 Oct 2026 02:53:42 +0000
Message-ID: <570723.patch.4e0a7dfd0430@nixpkgs.nixlore.dev>
In-Reply-To: <570723@nixpkgs.nixlore.dev>
References: <570723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570723/commits/4e0a7dfd0430e8f557d9cd8ffaa18b4c7fbe0739
X-GitHub-Login: ndgigliotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Read signed extra initrds from each generation's immutable extraFiles
sources. Verify a private snapshot before reusing retained initrd bytes,
and skip historical images that cannot be authenticated for the current
signing mode instead of blocking the documented pristine fallback.

Keep the requested rollback generation within configurationLimit, report
legacy missing-secret fallbacks accurately, and document restoration before
leaving UKI mode. Accept bounded PE virtual tails while verifying exact
payload sizes. Add migration, opt-out, source tampering, limited rollback
and unsigned XBOOTLDR guest coverage. Fix the release-note Nix example for
the repository Markdown formatter.

Assisted-by: Codex (gpt-6.1-sol)
Assisted-by: Claude Code (claude-opus-5-5)
---
 .../manual/release-notes/rl-2611.section.md   |   9 +-
 .../systemd-boot/systemd-boot-builder.py      | 191 +++++++++++++-----
 .../boot/loader/systemd-boot/systemd-boot.nix |  43 +++-
 nixos/tests/systemd-boot-uki.nix              |  95 ++++++++-
 nixos/tests/systemd-boot.nix                  |   1 +
 pkgs/os-specific/linux/systemd/default.nix    |   1 +
 6 files changed, 277 insertions(+), 63 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 116d61cf58d2..609afe5e9026 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -402,7 +402,9 @@ The above example can be migrated via the following structured code block:
 - Enable unified kernel images for systemd-boot:
 
   ```nix
-  boot.loader.systemd-boot.uki.enable = true;
+  {
+    boot.loader.systemd-boot.uki.enable = true;
+  }
   ```
 
   [`boot.loader.systemd-boot.uki.enable`](#opt-boot.loader.systemd-boot.uki.enable)
@@ -412,8 +414,9 @@ The above example can be migrated via the following structured code block:
   provisioned signed systemd-boot managers matching `systemd.package`; it verifies
   and preserves them and refuses manager upgrades. Key enrollment and TPM policy
   management remain separate. Allow space for a kernel and initrd in every UKI,
-  and temporary staging space for new images. Prepare extra initrd archives
-  before assembly using the new
+  and temporary staging space for new images. Supply signed extra initrd archives
+  through `boot.loader.systemd-boot.extraFiles` with Nix store sources. Prepare
+  other extra archives in unsigned mode before assembly using the new
   [`boot.loader.systemd-boot.extraPrepareCommands`](#opt-boot.loader.systemd-boot.extraPrepareCommands)
   hook; `extraInstallCommands` keeps its existing after-menu timing. Archives are
   resolved relative to XBOOTLDR when configured, otherwise the ESP.
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 7c5d3ffb14ad..a3c349b16d3e 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -16,7 +16,7 @@ import json
 import stat
 import struct
 from typing import NamedTuple, Any, Protocol, Sequence, BinaryIO
-from dataclasses import dataclass
+from dataclasses import dataclass, field
 from pathlib import Path
 
 # These values will be replaced with actual values during the package build
@@ -60,6 +60,7 @@ class BootSpec:
     devicetree: Path | None = None  # noqa: N815
     initrdSecrets: str | None = None  # noqa: N815
     uname: str | None = None
+    extraInitrdSources: dict[str, str] = field(default_factory=dict)  # noqa: N815
 
 
 class WriteBootFile(Protocol):
@@ -118,11 +119,17 @@ class InitrdWithSecretsWriter:
                 # Keep the entry bootable by leaving at least a pristine
                 # initrd in place. CopyWriter is a no-op if one already
                 # exists.
+                retained = path.exists()
                 CopyWriter(source=self.source).write_boot_file(path, critical=False)
                 print(
                     "warning: failed to update initrd secrets for an older "
-                    f"generation ({self.generation}). The previous secrets "
-                    "in this initrd will continue to be used. To silence "
+                    f"generation ({self.generation}). "
+                    + (
+                        "The previous installed initrd is retained. "
+                        if retained
+                        else "Using the pristine initrd without runtime secrets. "
+                    )
+                    + "To silence "
                     "this warning, restore the secret files to their "
                     "original locations or delete this generation.",
                     file=sys.stderr,
@@ -375,6 +382,12 @@ def bootspec_from_json(bootspec_json: dict[str, Any]) -> BootSpec:
         devicetree=devicetree,
         extraInitrdPaths=extraInitrdPaths,
         uname=systemdBootExtension.get("uname"),
+        extraInitrdSources={
+            str(Path(path)): source
+            for path, source in systemdBootExtension.get(
+                "extraInitrdSources", {}
+            ).items()
+        },
     )
 
 
@@ -453,11 +466,7 @@ class PEHeader:
             )
             if name in sections or (
                 raw_size
-                and (
-                    size > raw_size
-                    or raw_offset < headers_end
-                    or raw_offset + raw_size > length
-                )
+                and (raw_offset < headers_end or raw_offset + raw_size > length)
             ):
                 raise ValueError(f"Invalid PE section: {path}: {name}")
             sections[name] = PESection(size, raw_size, raw_offset)
@@ -503,7 +512,11 @@ class PEImage:
     def sections(self) -> dict[str, memoryview]:
         data = memoryview(self.data)
         return {
-            name: data[section.offset : section.offset + section.size]
+            # PE sections can have a zero-filled virtual tail. Keep the file
+            # view bounded; compare virtual sizes separately for UKI payloads.
+            name: data[
+                section.offset : section.offset + min(section.size, section.raw_size)
+            ]
             if section.raw_size
             else data[:0]
             for name, section in self.header.sections.items()
@@ -610,13 +623,21 @@ def retained_uki_candidates(work: Path) -> dict[bytes, list[Path]]:
     for image in sorted((BOOT_MOUNT_POINT / NIXOS_DIR).glob("*-uki.efi")):
         if re.fullmatch(r"[0-9a-f]{64}-uki\.efi", image.name) is None:
             continue
-        with image.open("rb") as file:
-            header = PEHeader.read(file, os.fstat(file.fileno()).st_size, image)
-            section = header.sections.get(".cmdline")
-            if section is None or not section.raw_size:
-                continue
-            file.seek(section.offset)
-            candidates.setdefault(file.read(section.size), []).append(image)
+        try:
+            with image.open("rb") as file:
+                header = PEHeader.read(file, os.fstat(file.fileno()).st_size, image)
+                section = header.sections.get(".cmdline")
+                if section is None or not section.raw_size:
+                    continue
+                file.seek(section.offset)
+                candidates.setdefault(
+                    file.read(min(section.size, section.raw_size)), []
+                ).append(image)
+        except ValueError as error:
+            print(
+                f"warning: ignoring unusable retained UKI {image}: {error}",
+                file=sys.stderr,
+            )
     return candidates
 
 
@@ -624,20 +645,43 @@ def retained_uki_initrd(
     expected: dict[str, bytes], pristine: bytes, work: Path
 ) -> bytes | None:
     for image in retained_uki_candidates(work).get(expected[".cmdline"], []):
-        payload = PEImage.read(image)
-        sections = payload.sections()
-        verify_signature(image)
-        if image.name != f"{uki_identifier(payload)}-uki.efi":
-            raise ValueError(f"Retained UKI contents do not match their name: {image}")
-        for name, contents in expected.items():
-            if name != ".initrd" and sections.get(name) != contents:
-                raise ValueError(f"Retained UKI payload mismatch: {image}: {name}")
-        if sections.get(".dtb") != expected.get(".dtb"):
-            raise ValueError(f"Retained UKI devicetree mismatch: {image}")
-        initrd = sections.get(".initrd")
-        if initrd is None or initrd[: len(pristine)] != pristine:
-            raise ValueError(f"Retained UKI initrd mismatch: {image}")
-        return bytes(initrd)
+        # Verify a private snapshot, then reuse those exact bytes. The boot
+        # partition can otherwise change between reading and sbverify.
+        check_staging_space(work, image.stat().st_size)
+        with tempfile.TemporaryDirectory(dir=work, prefix="retained-") as directory:
+            snapshot = Path(directory) / "image.efi"
+            shutil.copyfile(image, snapshot)
+            try:
+                verify_signature(snapshot)
+                payload = PEImage.read(snapshot)
+                sections = payload.sections()
+                if image.name != f"{uki_identifier(payload)}-uki.efi":
+                    raise ValueError(
+                        f"Retained UKI contents do not match their name: {image}"
+                    )
+                for name, contents in expected.items():
+                    if name != ".initrd" and (
+                        sections.get(name) != contents
+                        or payload.header.sections[name].size != len(contents)
+                    ):
+                        raise ValueError(
+                            f"Retained UKI payload mismatch: {image}: {name}"
+                        )
+                if sections.get(".dtb") != expected.get(".dtb"):
+                    raise ValueError(f"Retained UKI devicetree mismatch: {image}")
+                initrd = sections.get(".initrd")
+                if (
+                    initrd is None
+                    or initrd[: len(pristine)] != pristine
+                    or payload.header.sections[".initrd"].size != len(initrd)
+                ):
+                    raise ValueError(f"Retained UKI initrd mismatch: {image}")
+                return bytes(initrd)
+            except (ValueError, subprocess.CalledProcessError) as error:
+                print(
+                    f"warning: ignoring unusable retained UKI {image}: {error}",
+                    file=sys.stderr,
+                )
     return None
 
 
@@ -701,8 +745,29 @@ def uki_boot_file(
     if bootspec.devicetree is not None:
         command.append(f"--devicetree={bootspec.devicetree}")
         expected[".dtb"] = bootspec.devicetree.read_bytes()
+    extra_sources: list[Path] = []
+    extra_error = None
+    for extra in bootspec.extraInitrdPaths:
+        if extra.is_absolute() or ".." in extra.parts:
+            raise ValueError(
+                f"Extra initrd path must be boot-partition-relative: {extra}"
+            )
+        source = Path(
+            bootspec.extraInitrdSources.get(str(extra), str(BOOT_MOUNT_POINT / extra))
+        )
+        if UKI_CONFIG["privateKey"] is not None and not source.resolve().is_relative_to(
+            STORE_DIR
+        ):
+            extra_error = f"Signed UKI extra initrd requires an immutable extraFiles source: {extra}"
+            break
+        if not source.is_file():
+            extra_error = f"Missing extra initrd archive: {source}"
+            break
+        extra_sources.append(source)
+    if extra_error is not None and critical:
+        raise ValueError(extra_error)
     retained = None
-    if secrets_failed:
+    if secrets_failed or extra_error is not None:
         retained = retained_uki_initrd(expected, bootspec.initrd.read_bytes(), work)
         # Unsigned migration may preserve legacy secrets. In signed mode an
         # unauthenticated legacy tail must never be promoted into a signed UKI.
@@ -718,6 +783,7 @@ def uki_boot_file(
             initrd.write_bytes(retained)
         elif (
             UKI_CONFIG["privateKey"] is None
+            and secrets_failed
             and previous is not None
             and previous.exists()
         ):
@@ -729,21 +795,17 @@ def uki_boot_file(
             # output left by the failed appender.
             shutil.copyfile(bootspec.initrd, initrd)
         print(
-            "warning: failed to update initrd secrets for an older "
-            f"generation ({generation}). Using its previous installed initrd "
+            "warning: unavailable initrd inputs for an older "
+            f"generation ({generation}): {extra_error or 'failed runtime secrets appender'}. Using its previous installed initrd "
             "if authenticated (or signing is disabled), otherwise its pristine initrd.",
             file=sys.stderr,
         )
-    if retained is None:
+    if retained is None and extra_error is None:
         with initrd.open("ab") as output:
-            for extra in bootspec.extraInitrdPaths:
-                if extra.is_absolute() or ".." in extra.parts:
-                    raise ValueError(
-                        f"Extra initrd path must be boot-partition-relative: {extra}"
-                    )
+            for source in extra_sources:
                 # Linux permits concatenated, four-byte-aligned initramfs archives.
                 output.write(b"\0" * (-output.tell() % 4))
-                with (BOOT_MOUNT_POINT / extra).open("rb") as input_file:
+                with source.open("rb") as input_file:
                     shutil.copyfileobj(input_file, output)
     expected[".initrd"] = initrd.read_bytes()
     # Reserve room for ukify output and, when signing, a second image. The
@@ -781,7 +843,9 @@ def uki_boot_file(
     ):
         raise ValueError("UKI does not execute the selected systemd-stub")
     for name, contents in expected.items():
-        if sections.get(name) != contents:
+        if sections.get(name) != contents or payload.header.sections[name].size != len(
+            contents
+        ):
             raise ValueError(f"UKI payload mismatch: {name}")
     for name, stub_contents in stub_sections.items():
         section = payload.header.sections.get(name)
@@ -882,7 +946,9 @@ def boot_file(
     )
 
 
-def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
+def get_generations(
+    profile: str | None = None, *, default_config: Path | None = None
+) -> list[SystemIdentifier]:
     gen_list = run(
         [
             f"{NIX}/bin/nix-env",
@@ -903,7 +969,22 @@ def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
         )
         for line in gen_lines
     ]
-    return configurations[-configurationLimit:]
+    retained = configurations[-configurationLimit:]
+    if default_config is not None:
+        # The current rollback target can lie outside the newest-N window.
+        # Its specialisations are separate closures, referenced from the root.
+        for generation in configurations:
+            if generation in retained:
+                continue
+            directory = system_dir(profile, generation.generation, None)
+            targets = [directory, *(directory / "specialisation").glob("*")]
+            if any(target.resolve() == default_config for target in targets):
+                if configurationLimit > 0:
+                    retained = retained[1:]
+                retained.append(generation)
+                break
+        retained.sort(key=lambda generation: generation.generation)
+    return retained
 
 
 def cleanup_esp() -> None:
@@ -1026,9 +1107,11 @@ def install_bootloader_staged(args: argparse.Namespace, work: Path) -> None:
     (BOOT_MOUNT_POINT / NIXOS_DIR).mkdir(parents=True, exist_ok=True)
     (BOOT_MOUNT_POINT / "loader/entries").mkdir(parents=True, exist_ok=True)
 
-    gens = get_generations()
+    default_config = Path(args.default_config)
+    requested = default_config if UKI_CONFIG["enable"] else None
+    gens = get_generations(default_config=requested)
     for profile in get_profiles():
-        gens += get_generations(profile)
+        gens += get_generations(profile, default_config=requested)
 
     if not gens:
         # With zero generations we would garbage-collect every kernel,
@@ -1044,13 +1127,25 @@ def install_bootloader_staged(args: argparse.Namespace, work: Path) -> None:
     boot_files: BootFileList = []
     critical_paths: set[Path] = set()
 
-    default_config = Path(args.default_config)
     default_entry_id: str | None = None
 
+    specifications = [(gen, get_bootspec(gen.profile, gen.generation)) for gen in gens]
+    if UKI_CONFIG["enable"] and not any(
+        Path(spec.init).parent == default_config
+        or any(
+            Path(child.init).parent == default_config
+            for child in spec.specialisations.values()
+        )
+        for _, spec in specifications
+        if spec is not None
+    ):
+        raise ValueError(
+            "Requested default configuration is not a bootable retained generation"
+        )
+
     run([PREPARE_EXTRA_FILES])
 
-    for gen in gens:
-        bootspec = get_bootspec(gen.profile, gen.generation)
+    for gen, bootspec in specifications:
         if bootspec is None:
             continue
         is_default = Path(bootspec.init).parent == default_config
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 982c744fda74..8146e69e6224 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -210,13 +210,27 @@ in
           installed images are verified and reused; they do not accumulate in
           temporary storage. Set `TMPDIR` to a larger filesystem if necessary.
           Existing images are pruned only after new images and entries are installed.
-
-          Extra initrd archives are resolved relative to the boot partition (XBOOTLDR if
-          configured, otherwise the ESP) and must exist
+          Reserve free boot space for replacing every retained image after a
+          systemd update. Generate byte-reproducible extra archives to avoid
+          unnecessary image replacements.
+
+          Extra initrd paths are relative to the boot partition (XBOOTLDR if
+          configured, otherwise the ESP). Archives declared in
+          {option}`boot.loader.systemd-boot.extraFiles`
+          are read directly from that generation's source files, before copying
+          them to the boot partition. Signed UKIs require these sources to reside
+          in the Nix store; they never sign boot-partition archives. Keep secrets
+          out of these files and use {option}`boot.initrd.secrets` instead.
+
+          In unsigned mode, other extra archives must exist on the boot partition
           before assembly. Create them with
           {option}`boot.loader.systemd-boot.extraPrepareCommands`; the existing
           {option}`boot.loader.systemd-boot.extraInstallCommands` hook runs after
           assembly and menu generation.
+
+          Restore all retained generations' runtime secret inputs before disabling
+          UKIs or using an older installer. Legacy installers cannot recover
+          secrets from installed UKIs.
         '';
       };
 
@@ -325,6 +339,8 @@ in
 
         `null` means no limit i.e. all generations
         that have not been garbage collected yet.
+        With UKIs enabled, the requested default generation stays within this
+        limit even when rolling back outside the newest generations.
       '';
     };
 
@@ -638,6 +654,24 @@ in
 
   config = mkIf cfg.enable {
     assertions = [
+      {
+        assertion =
+          !cfg.uki.enable
+          || lib.all (
+            path: !(hasPrefix "/" path) && !(builtins.elem ".." (lib.splitString "/" path))
+          ) config.system.boot.extraInitrd.paths;
+        message = "systemd-boot UKI extra initrd paths must be boot-partition-relative without '..'.";
+      }
+      {
+        assertion =
+          cfg.uki.privateKey == null
+          || lib.all (
+            path:
+            builtins.hasAttr path cfg.extraFiles
+            && hasPrefix "${builtins.storeDir}/" "${cfg.extraFiles.${path}}"
+          ) config.system.boot.extraInitrd.paths;
+        message = "Signed systemd-boot UKIs require extra initrds declared in extraFiles with immutable Nix store sources. Use boot.initrd.secrets for private inputs.";
+      }
       {
         assertion = (cfg.uki.privateKey == null) == (cfg.uki.certificate == null);
         message = "systemd-boot UKI signing requires both privateKey and certificate.";
@@ -767,6 +801,9 @@ in
     boot.bootspec.extensions."org.nixos.systemd-boot" = {
       inherit (config.boot.loader.systemd-boot) sortKey;
       uname = config.boot.kernelPackages.kernel.modDirVersion;
+      extraInitrdSources = lib.mapAttrs (_: source: "${source}") (
+        lib.filterAttrs (name: _: builtins.elem name config.system.boot.extraInitrd.paths) cfg.extraFiles
+      );
       devicetree = lib.mkIf cfg.installDeviceTree "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
     };
 
diff --git a/nixos/tests/systemd-boot-uki.nix b/nixos/tests/systemd-boot-uki.nix
index 46e860c818fb..eec0d062bfde 100644
--- a/nixos/tests/systemd-boot-uki.nix
+++ b/nixos/tests/systemd-boot-uki.nix
@@ -45,9 +45,9 @@ let
     boot.loader.efi.efiSysMountPoint = if xbootldr then "/efi" else "/boot";
     boot.loader.systemd-boot.xbootldrMountPoint = lib.mkIf xbootldr "/boot";
     system.boot.extraInitrd.paths = lib.optionals xbootldr [ "extra-uki.cpio" ];
-    boot.loader.systemd-boot.extraPrepareCommands = lib.mkIf xbootldr ''
-      cp ${extraArchive} /boot/extra-uki.cpio
-    '';
+    boot.loader.systemd-boot.extraFiles = lib.mkIf xbootldr {
+      "extra-uki.cpio" = extraArchive;
+    };
     boot.initrd.systemd.mounts = lib.optionals xbootldr [
       {
         what = "/uki-extra-canary";
@@ -140,10 +140,31 @@ in
       system.extraDependencies = [
         nodes.first.system.build.toplevel
         nodes.second.system.build.toplevel
+        nodes.unsignedInstaller.system.build.installBootLoader
+        nodes.legacyInstaller.system.build.installBootLoader
+        nodes.limitedInstaller.system.build.installBootLoader
       ];
     };
     first = candidate "first";
     second = candidate "second";
+    unsignedInstaller = {
+      imports = [ common ];
+      virtualisation.installBootLoader = false;
+    };
+    legacyInstaller = {
+      imports = [ common ];
+      virtualisation.installBootLoader = false;
+      boot.loader.systemd-boot.uki.enable = lib.mkForce false;
+    };
+    limitedInstaller = {
+      imports = [ common ];
+      virtualisation.installBootLoader = false;
+      boot.loader.systemd-boot.configurationLimit = 1;
+      boot.loader.systemd-boot.uki = lib.mkIf signed {
+        privateKey = "/var/lib/sbctl/keys/db/db.key";
+        certificate = "/var/lib/sbctl/keys/db/db.pem";
+      };
+    };
   };
   testScript = { nodes, ... }: ''
     import os
@@ -322,6 +343,50 @@ in
         machine.succeed(f"{second}/bin/switch-to-configuration boot")
         assert snapshot() == before
 
+    ${lib.optionalString xbootldr ''
+      with subtest("Boot-partition archive tampering cannot enter a store-backed UKI"):
+          machine.succeed("printf untrusted-extra-archive > /boot/extra-uki.cpio")
+          machine.succeed(f"{second}/bin/switch-to-configuration boot")
+          machine.reboot()
+          check_boot(second, "uki.test=second", 3)
+    ''}
+
+    ${lib.optionalString signed ''
+      with subtest("Signing-mode changes tolerate unavailable historical secrets"):
+          error = machine.succeed(f"${nodes.unsignedInstaller.system.build.installBootLoader} {second} 2>&1")
+          assert "ignoring unusable retained UKI" in error, error
+          machine.succeed(f"${lib.getExe pkgs.sbctl} sign {esp}/EFI/systemd/systemd-bootx64.efi")
+          machine.succeed(f"${lib.getExe pkgs.sbctl} sign {esp}/EFI/BOOT/BOOTX64.EFI")
+          error = machine.succeed(f"{second}/bin/switch-to-configuration boot 2>&1")
+          assert "ignoring unusable retained UKI" in error, error
+          machine.succeed("printf 'disposable-uki-fixture\\n' > /root/uki-secret-first")
+          machine.succeed("printf 'disposable-legacy-fixture\\n' > /root/uki-secret-legacy")
+          install(second)
+          first_image = image_for(2)
+          machine.succeed("rm /root/uki-secret-first /root/uki-secret-legacy")
+          machine.reboot()
+          check_boot(second, "uki.test=second", 3)
+    ''}
+
+    ${lib.optionalString (!signed) ''
+      with subtest("Leaving UKI mode reports missing old inputs and restores legacy boot"):
+          error = machine.succeed(f"${nodes.legacyInstaller.system.build.installBootLoader} {second} 2>&1")
+          assert "Using the pristine initrd without runtime secrets" in error, error
+          machine.succeed("printf 'disposable-uki-fixture\\n' > /root/uki-secret-first")
+          machine.succeed("printf 'disposable-legacy-fixture\\n' > /root/uki-secret-legacy")
+          machine.succeed(f"${nodes.legacyInstaller.system.build.installBootLoader} {second}")
+          machine.reboot()
+          machine.wait_for_unit("multi-user.target")
+          machine.succeed(f'test "$(readlink -f /run/current-system)" = "{second}"')
+          machine.fail("bootctl status | grep -F systemd-stub")
+          machine.succeed("grep -Fx disposable-uki-fixture /run/uki-test-secret")
+          install(second)
+          first_image = image_for(2)
+          machine.succeed("rm /root/uki-secret-first /root/uki-secret-legacy")
+          machine.reboot()
+          check_boot(second, "uki.test=second", 3)
+    ''}
+
     with subtest("Missing secrets for the requested default remain fatal"):
         machine.succeed("mv /root/uki-secret-second /root/saved-secret")
         before = snapshot()
@@ -329,13 +394,17 @@ in
         assert snapshot() == before
         machine.succeed("mv /root/saved-secret /root/uki-secret-second")
 
-    with subtest("Retained UKIs still require intact executable contents"):
-        machine.succeed(f"cp {shlex.quote(first_image)} /root/retained.efi")
+    with subtest("Damaged retired-secret UKIs fall back without authenticating their contents"):
         machine.succeed(f"printf X | dd of={shlex.quote(first_image)} bs=1 seek=512 count=1 conv=notrunc")
-        before = snapshot()
-        machine.fail(f"{second}/bin/switch-to-configuration boot")
-        assert snapshot() == before
-        machine.succeed(f"cp /root/retained.efi {shlex.quote(first_image)}")
+        error = machine.succeed(f"{second}/bin/switch-to-configuration boot 2>&1")
+        assert "ignoring unusable retained UKI" in error, error
+        fallback_image = image_for(2)
+        machine.succeed(f"${pkgs.binutils}/bin/objcopy --dump-section .initrd=/root/fallback-initrd {fallback_image} /root/inspected.efi")
+        machine.fail("grep -aF disposable-uki-fixture /root/fallback-initrd")
+        machine.succeed("printf 'disposable-uki-fixture\\n' > /root/uki-secret-first")
+        install(second)
+        first_image = image_for(2)
+        machine.succeed("rm /root/uki-secret-first")
 
     with subtest("A corrupted existing UKI is refused before menu/default changes"):
         machine.succeed(f"cp {shlex.quote(second_image)} /root/original.efi")
@@ -393,6 +462,14 @@ in
         machine.reboot()
         check_boot(recovery, "uki.specialisation=1", 2, specialisation=True)
 
+    with subtest("A rollback target remains bootable within configurationLimit"):
+        machine.succeed(f"${nodes.limitedInstaller.system.build.installBootLoader} {recovery}")
+        machine.fail("grep -l 'version Generation 3 ' /boot/loader/entries/nixos-*.conf")
+        machine.reboot()
+        check_boot(recovery, "uki.specialisation=1", 2, specialisation=True)
+        machine.succeed(f"{recovery}/bin/switch-to-configuration boot")
+        machine.succeed(f"test -e {shlex.quote(second_image)}")
+
     with subtest("Pruning removes only unreferenced NixOS boot files"):
         machine.succeed("nix-env -p /nix/var/nix/profiles/system --delete-generations 3")
         machine.succeed(f"{recovery}/bin/switch-to-configuration boot")
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 5c267681ddd6..29491994d934 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -242,6 +242,7 @@ let
 in
 {
   uki = runTestOn [ "x86_64-linux" ] (import ./systemd-boot-uki.nix { });
+  ukiXbootldr = runTestOn [ "x86_64-linux" ] (import ./systemd-boot-uki.nix { xbootldr = true; });
   ukiSecureBoot = runTestOn [ "x86_64-linux" ] (import ./systemd-boot-uki.nix { signed = true; });
   ukiSecureBootXbootldr = runTestOn [ "x86_64-linux" ] (
     import ./systemd-boot-uki.nix {
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 248a38006a9c..7297f13060ea 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -780,6 +780,7 @@ stdenv.mkDerivation (finalAttrs: {
           systemd-boot-uki
           systemd-boot-ukiSecureBoot
           systemd-boot-ukiSecureBootXbootldr
+          systemd-boot-ukiXbootldr
           systemd-boot-specialisation
           systemd-boot-switch-test
           systemd-boot-update
