From: "Nicholas Gigliotti" <ndgigliotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/systemd-boot: add install-time unified kernel images
Date: Tue, 06 Oct 2026 02:53:40 +0000
Message-ID: <570723.patch.e73a2e5d5e29@nixpkgs.nixlore.dev>
In-Reply-To: <570723@nixpkgs.nixlore.dev>
References: <570723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570723/commits/e73a2e5d5e290fcbd41427d1dfa1463b2038c58c
X-GitHub-Login: ndgigliotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assemble retained generations and specialisations with the selected systemd's
ukify and systemd-stub from existing bootspec data. Support optional runtime
signing keys without placing private key contents in the Nix store. Verify
staged and retained images before publishing entries, preserve boot-counting
identity and handle retired non-default initrd secrets.

Add extraPrepareCommands for extra initrds while retaining extraInstallCommands
timing and XBOOTLDR path semantics. Signed mode verifies separately provisioned
managers matching systemd.package and refuses manager upgrades; provisioning,
key enrollment and TPM policy remain separate.

Add unsigned, Secure Boot and signed XBOOTLDR VM lifecycle/refusal tests, extra
initrd canary coverage, passthru registrations and release notes. Related to
NixOS/nixpkgs#413077 and the prebuilt-UKI discussion in #413434; this approach
assembles images at installation instead of adding a prebuilt bootspec path.

Assisted-by: Codex (gpt-6.1-sol)
Assisted-by: Claude Code (claude-opus-5[1m])
---
 .../manual/release-notes/rl-2611.section.md   |  13 +
 nixos/modules/system/boot/extra-initrd.nix    |   5 +-
 .../systemd-boot/systemd-boot-builder.py      | 557 +++++++++++++++++-
 .../boot/loader/systemd-boot/systemd-boot.nix | 121 ++++
 nixos/tests/all-tests.nix                     |   2 +-
 nixos/tests/extra-initrd.nix                  |  51 +-
 nixos/tests/systemd-boot-uki.nix              | 405 +++++++++++++
 nixos/tests/systemd-boot.nix                  |   8 +
 pkgs/os-specific/linux/systemd/default.nix    |   3 +
 9 files changed, 1123 insertions(+), 42 deletions(-)
 create mode 100644 nixos/tests/systemd-boot-uki.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 61904296d91f..31560280218f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -399,6 +399,19 @@ The above example can be migrated via the following structured code block:
 
 - `boot.loader.systemd-boot` gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
 
+- [`boot.loader.systemd-boot.uki.enable`](#opt-boot.loader.systemd-boot.uki.enable)
+  assembles and installs unified kernel images using upstream systemd-stub and
+  ukify, with optional signing through runtime key paths. It retains generation
+  selection, specialisations and boot counting. Signed mode requires separately
+  provisioned signed systemd-boot managers matching `systemd.package`; it verifies
+  and preserves them and refuses manager upgrades. Key enrollment and TPM policy
+  management remain separate. Allow space for a kernel and initrd in every UKI,
+  and temporary staging space for new images. Extra initrd archives can be
+  prepared before assembly using the new
+  [`boot.loader.systemd-boot.extraPrepareCommands`](#opt-boot.loader.systemd-boot.extraPrepareCommands)
+  hook; `extraInstallCommands` keeps its existing after-menu timing. Archives are
+  resolved relative to XBOOTLDR when configured, otherwise the ESP.
+
 - The Wordpress module now supports auto database migrations using wp-cli, which gets triggered after every package version update.
 
 - `services.nginx` gained a [`lua`](#opt-services.nginx.lua.enable) option to enable Lua scripting via OpenResty's lua-nginx-module on a stock nginx, configuring `lua_package_path`/`lua_package_cpath` from the packages listed in [`services.nginx.lua.extraPackages`](#opt-services.nginx.lua.extraPackages). Use this to add Lua to a regular nginx; for the full OpenResty platform (libraries that rely on its bundled lualib, such as `lua-resty-openidc`), set `services.nginx.package` to `pkgs.openresty` instead — the option configures the Lua search path for it too.
diff --git a/nixos/modules/system/boot/extra-initrd.nix b/nixos/modules/system/boot/extra-initrd.nix
index 22451c64da7d..7e4111937ecf 100644
--- a/nixos/modules/system/boot/extra-initrd.nix
+++ b/nixos/modules/system/boot/extra-initrd.nix
@@ -5,8 +5,9 @@
       type = lib.types.listOf lib.types.str;
       default = [ ];
       description = ''
-        List of paths relative to the ESP that are combined with the NixOS
-        main initrd before being passed to the kernel.
+        List of paths relative to the boot partition that are combined with the NixOS
+        main initrd before being passed to the kernel. With systemd-boot this is
+        the XBOOTLDR partition when configured, otherwise the ESP.
       '';
     };
   };
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 6ee42b7957d7..92c20483e3c6 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -13,7 +13,9 @@ import sys
 import tempfile
 import warnings
 import json
-from typing import NamedTuple, Any, Protocol, Sequence
+import stat
+import struct
+from typing import NamedTuple, Any, Protocol, Sequence, BinaryIO
 from dataclasses import dataclass
 from pathlib import Path
 
@@ -36,9 +38,11 @@ CAN_TOUCH_EFI_VARIABLES = "@canTouchEfiVariables@" == "1"
 GRACEFUL = "@graceful@" == "1"
 COPY_EXTRA_FILES = "@copyExtraFiles@"
 CHECK_MOUNTPOINTS = "@checkMountpoints@"
+PREPARE_EXTRA_FILES = "@prepareExtraFiles@"
 STORE_DIR = "@storeDir@"
 BOOT_COUNTING_TRIES = "@bootCountingTries@"
 BOOT_COUNTING = "@bootCounting@" == "True"
+UKI_CONFIG = json.loads(Path("@ukiConfig@").read_text())
 
 
 @dataclass(frozen=True)
@@ -55,6 +59,7 @@ class BootSpec:
     sortKey: str  # noqa: N815
     devicetree: Path | None = None  # noqa: N815
     initrdSecrets: str | None = None  # noqa: N815
+    uname: str | None = None
 
 
 class WriteBootFile(Protocol):
@@ -369,6 +374,7 @@ def bootspec_from_json(bootspec_json: dict[str, Any]) -> BootSpec:
         sortKey=sortKey,
         devicetree=devicetree,
         extraInitrdPaths=extraInitrdPaths,
+        uname=systemdBootExtension.get("uname"),
     )
 
 
@@ -382,16 +388,449 @@ def boot_path(file: Path) -> Path:
     )
 
 
+class PESection(NamedTuple):
+    size: int
+    raw_size: int
+    offset: int
+
+
+@dataclass
+class PEHeader:
+    machine: int
+    entrypoint: int
+    optional: int
+    security: int
+    certificate_offset: int
+    sections: dict[str, PESection]
+
+    @staticmethod
+    def read(file: BinaryIO, length: int, path: Path) -> "PEHeader":
+        def read_at(offset: int, size: int) -> bytes:
+            if offset < 0 or offset + size > length:
+                raise ValueError(f"Truncated PE image: {path}")
+            file.seek(offset)
+            data = file.read(size)
+            if len(data) != size:
+                raise ValueError(f"Truncated PE image: {path}")
+            return data
+
+        dos = read_at(0, 64)
+        if dos[:2] != b"MZ":
+            raise ValueError(f"Not a PE image: {path}")
+        offset = struct.unpack_from("<I", dos, 60)[0]
+        coff = read_at(offset, 24)
+        if offset < 64 or coff[:4] != b"PE\0\0":
+            raise ValueError(f"Invalid PE header: {path}")
+        machine, count = struct.unpack_from("<HH", coff, 4)
+        optional_size = struct.unpack_from("<H", coff, 20)[0]
+        optional = offset + 24
+        header = read_at(optional, optional_size)
+        magic = struct.unpack_from("<H", header)[0] if optional_size >= 2 else 0
+        directory_start = {0x10B: 96, 0x20B: 112}.get(magic)
+        if directory_start is None or optional_size < directory_start + 5 * 8:
+            raise ValueError(f"Missing PE security directory: {path}")
+        directory_count = struct.unpack_from("<I", header, directory_start - 4)[0]
+        if (
+            directory_count < 5
+            or directory_count > (optional_size - directory_start) // 8
+        ):
+            raise ValueError(f"Invalid PE data directories: {path}")
+        security = optional + directory_start + 4 * 8
+        certificate_offset, certificate_size = struct.unpack_from(
+            "<II", header, directory_start + 4 * 8
+        )
+        table = read_at(optional + optional_size, count * 40)
+        headers_end = optional + optional_size + len(table)
+        sections: dict[str, PESection] = {}
+        for index in range(count):
+            position = index * 40
+            try:
+                name = table[position : position + 8].rstrip(b"\0").decode("ascii")
+            except UnicodeDecodeError as error:
+                raise ValueError(f"Invalid PE section name: {path}") from error
+            size, _, raw_size, raw_offset = struct.unpack_from(
+                "<IIII", table, position + 8
+            )
+            if name in sections or (
+                raw_size
+                and (
+                    size > raw_size
+                    or raw_offset < headers_end
+                    or raw_offset + raw_size > length
+                )
+            ):
+                raise ValueError(f"Invalid PE section: {path}: {name}")
+            sections[name] = PESection(size, raw_size, raw_offset)
+        if certificate_size:
+            payload_end = max(
+                [headers_end]
+                + [
+                    section.offset + section.raw_size
+                    for section in sections.values()
+                    if section.raw_size
+                ]
+            )
+            if (
+                certificate_offset < payload_end
+                or certificate_offset + certificate_size != length
+            ):
+                raise ValueError(f"Invalid PE certificate table: {path}")
+        elif certificate_offset:
+            raise ValueError(f"Invalid empty PE certificate table: {path}")
+        return PEHeader(
+            machine,
+            struct.unpack_from("<I", header, 16)[0],
+            optional,
+            security,
+            certificate_offset,
+            sections,
+        )
+
+
+@dataclass
+class PEImage:
+    data: bytes
+    header: PEHeader
+
+    @staticmethod
+    def read(path: Path) -> "PEImage":
+        # Parse headers using bounded reads; load executable bytes only once.
+        with path.open("rb") as file:
+            header = PEHeader.read(file, os.fstat(file.fileno()).st_size, path)
+            file.seek(0)
+            return PEImage(file.read(), header)
+
+    def sections(self) -> dict[str, memoryview]:
+        data = memoryview(self.data)
+        return {
+            name: data[section.offset : section.offset + section.size]
+            if section.raw_size
+            else data[:0]
+            for name, section in self.header.sections.items()
+        }
+
+    def digest(self, certificate: bytes = b"") -> str:
+        # Authenticode changes the checksum, security directory, terminal
+        # certificate table and alignment padding. Hash every other byte without
+        # allocating a second full image or copies of its kernel/initrd sections.
+        end = self.header.certificate_offset or len(self.data)
+        while end and self.data[end - 1] == 0:
+            end -= 1
+        data = memoryview(self.data)
+        identity = hashlib.sha256()
+        position = 0
+        for offset, size in ((self.header.optional + 64, 4), (self.header.security, 8)):
+            identity.update(data[position : min(offset, end)])
+            identity.update(b"\0" * max(0, min(size, end - offset)))
+            position = offset + size
+        identity.update(data[position:end])
+        identity.update(certificate)
+        return identity.hexdigest()
+
+
+def verify_signature(path: Path) -> None:
+    if UKI_CONFIG["certificate"] is not None:
+        run([UKI_CONFIG["sbverify"], "--cert", UKI_CONFIG["certificate"], path])
+
+
+def check_signing_inputs() -> None:
+    if UKI_CONFIG["privateKey"] is None:
+        return
+    key = Path(UKI_CONFIG["privateKey"])
+    if not key.is_absolute() or key.resolve().is_relative_to(STORE_DIR):
+        raise ValueError(
+            "UKI private key must be an absolute path outside the Nix store"
+        )
+    info = key.stat()
+    if not stat.S_ISREG(info.st_mode) or info.st_uid != 0 or info.st_mode & 0o077:
+        raise ValueError(
+            "UKI private key must be a private root-owned file outside the Nix store"
+        )
+    key = key.resolve()
+    for parent in key.parents:
+        info = parent.stat()
+        if info.st_uid != 0 or info.st_mode & 0o022:
+            raise ValueError(
+                "UKI private key directories must be owned and writable only by root"
+            )
+    UKI_CONFIG["privateKey"] = str(key)
+    # The certificate is public and may live in the immutable Nix store. Its
+    # runtime path must still be protected against replacement by other users.
+    certificate = Path(UKI_CONFIG["certificate"])
+    if not certificate.is_absolute() or not certificate.is_file():
+        raise ValueError(
+            f"UKI certificate must be an absolute path to a PEM file: {certificate}"
+        )
+    certificate = certificate.resolve()
+    protected_paths = (
+        [certificate]
+        if certificate.is_relative_to(STORE_DIR)
+        else [certificate, *certificate.parents]
+    )
+    for protected in protected_paths:
+        info = protected.stat()
+        if info.st_uid != 0 or info.st_mode & 0o022:
+            raise ValueError(
+                f"UKI certificate and directories must be owned and writable only by root: {protected}"
+            )
+
+    UKI_CONFIG["certificate"] = str(certificate)
+
+
+def check_signed_managers() -> None:
+    arch = UKI_CONFIG["efiArch"]
+    source = Path(SYSTEMD) / f"lib/systemd/boot/efi/systemd-boot{arch}.efi"
+    expected = PEImage.read(source).digest()
+    for relative in (
+        f"EFI/systemd/systemd-boot{arch}.efi",
+        f"EFI/BOOT/BOOT{arch.upper()}.EFI",
+    ):
+        installed = EFI_SYS_MOUNT_POINT / relative
+        verify_signature(installed)
+        if PEImage.read(installed).digest() != expected:
+            raise ValueError(
+                f"Signed manager {installed} differs from {source}; provision this systemd.package manager signed with {UKI_CONFIG['certificate']} separately before installing the generation"
+            )
+
+
+def uki_identifier(image: PEImage) -> str:
+    certificate = (
+        Path(UKI_CONFIG["certificate"]).read_bytes()
+        if UKI_CONFIG["certificate"] is not None
+        else b""
+    )
+    return image.digest(certificate)
+
+
+@functools.cache
+def retained_uki_candidates(work: Path) -> dict[bytes, list[Path]]:
+    # Index just the section table and command line once per installation. Large
+    # payloads are read only for a matching closure, never cached across images.
+    candidates: dict[bytes, list[Path]] = {}
+    for image in sorted((BOOT_MOUNT_POINT / NIXOS_DIR).glob("*-uki.efi")):
+        if re.fullmatch(r"[0-9a-f]{64}-uki\.efi", image.name) is None:
+            continue
+        with image.open("rb") as file:
+            header = PEHeader.read(file, os.fstat(file.fileno()).st_size, image)
+            section = header.sections.get(".cmdline")
+            if section is None or not section.raw_size:
+                continue
+            file.seek(section.offset)
+            candidates.setdefault(file.read(section.size), []).append(image)
+    return candidates
+
+
+def retained_uki_initrd(
+    expected: dict[str, bytes], pristine: bytes, work: Path
+) -> bytes | None:
+    for image in retained_uki_candidates(work).get(expected[".cmdline"], []):
+        payload = PEImage.read(image)
+        sections = payload.sections()
+        verify_signature(image)
+        if image.name != f"{uki_identifier(payload)}-uki.efi":
+            raise ValueError(f"Retained UKI contents do not match their name: {image}")
+        for name, contents in expected.items():
+            if name != ".initrd" and sections.get(name) != contents:
+                raise ValueError(f"Retained UKI payload mismatch: {image}: {name}")
+        if sections.get(".dtb") != expected.get(".dtb"):
+            raise ValueError(f"Retained UKI devicetree mismatch: {image}")
+        initrd = sections.get(".initrd")
+        if initrd is None or initrd[: len(pristine)] != pristine:
+            raise ValueError(f"Retained UKI initrd mismatch: {image}")
+        return bytes(initrd)
+    return None
+
+
+def check_staging_space(work: Path, required: int) -> None:
+    filesystem = os.statvfs(work)
+    if required + 1024 * 1024 > filesystem.f_bavail * filesystem.f_frsize:
+        raise OSError(
+            errno.ENOSPC,
+            "Insufficient UKI temporary staging space; set TMPDIR to a larger filesystem",
+        )
+
+
+def uki_boot_file(
+    bootspec: BootSpec, work: Path, generation: int, *, critical: bool
+) -> BootFile:
+    # Assemble privately before changing the ESP, boot manager or default.
+    directory = Path(tempfile.mkdtemp(dir=work))
+    initrd = directory / "initrd"
+    check_staging_space(work, bootspec.initrd.stat().st_size)
+    shutil.copyfile(bootspec.initrd, initrd)
+    secrets_failed = False
+    if bootspec.initrdSecrets is not None:
+        try:
+            run([bootspec.initrdSecrets, initrd])
+        except subprocess.CalledProcessError:
+            if critical:
+                raise
+            secrets_failed = True
+
+    cmdline = " ".join([f"init={bootspec.init}"] + bootspec.kernelParams).encode()
+    cmdline_file = directory / "cmdline"
+    cmdline_file.write_bytes(cmdline)
+    os_release = bootspec.toplevel / "etc/os-release"
+    uname = bootspec.uname.encode() if bootspec.uname is not None else None
+    stub = Path(SYSTEMD) / f"lib/systemd/boot/efi/linux{UKI_CONFIG['efiArch']}.efi.stub"
+    unsigned = directory / "unsigned.efi"
+    command: list[str | Path] = [
+        UKI_CONFIG["ukify"],
+        "build",
+        "--config=/dev/null",
+        f"--efi-arch={UKI_CONFIG['efiArch']}",
+        f"--stub={stub}",
+        f"--linux={bootspec.kernel}",
+        f"--initrd={initrd}",
+        f"--cmdline=@{cmdline_file}",
+        f"--os-release=@{os_release}",
+        "--no-sign-kernel",
+        "--no-measure",
+        "--no-policy-digest",
+        f"--output={unsigned}",
+    ]
+    expected = {
+        ".linux": bootspec.kernel.read_bytes(),
+        ".cmdline": cmdline,
+        ".osrel": os_release.read_bytes(),
+    }
+    if uname is not None:
+        command.append(f"--uname={uname.decode()}")
+        expected[".uname"] = uname
+    # Older bootspecs omit uname; let upstream ukify infer it from the kernel.
+    if bootspec.devicetree is not None:
+        command.append(f"--devicetree={bootspec.devicetree}")
+        expected[".dtb"] = bootspec.devicetree.read_bytes()
+    retained = None
+    if secrets_failed:
+        retained = retained_uki_initrd(expected, bootspec.initrd.read_bytes(), work)
+        # Unsigned migration may preserve legacy secrets. In signed mode an
+        # unauthenticated legacy tail must never be promoted into a signed UKI.
+        previous = None
+        if bootspec.initrdSecrets is not None:
+            previous = (
+                BOOT_MOUNT_POINT
+                / BootFile.from_initrd(
+                    generation, bootspec.initrd, Path(bootspec.initrdSecrets)
+                ).path
+            )
+        if retained is not None:
+            initrd.write_bytes(retained)
+        elif (
+            UKI_CONFIG["privateKey"] is None
+            and previous is not None
+            and previous.exists()
+        ):
+            if not previous.read_bytes().startswith(bootspec.initrd.read_bytes()):
+                raise ValueError(f"Installed legacy initrd mismatch: {previous}")
+            shutil.copyfile(previous, initrd)
+        else:
+            # Match the legacy non-default fallback, discarding any partial
+            # output left by the failed appender.
+            shutil.copyfile(bootspec.initrd, initrd)
+        print(
+            "warning: failed to update initrd secrets for an older "
+            f"generation ({generation}). Using its previous installed initrd "
+            "if authenticated (or signing is disabled), otherwise its pristine initrd.",
+            file=sys.stderr,
+        )
+    if retained is None:
+        with initrd.open("ab") as output:
+            for extra in bootspec.extraInitrdPaths:
+                if extra.is_absolute() or ".." in extra.parts:
+                    raise ValueError(
+                        f"Extra initrd path must be boot-partition-relative: {extra}"
+                    )
+                # Linux permits concatenated, four-byte-aligned initramfs archives.
+                output.write(b"\0" * (-output.tell() % 4))
+                with (BOOT_MOUNT_POINT / extra).open("rb") as input_file:
+                    shutil.copyfileobj(input_file, output)
+    expected[".initrd"] = initrd.read_bytes()
+    # Reserve room for ukify output and, when signing, a second image. The
+    # appender may grow the initrd; recheck its actual size before assembly.
+    size = (
+        sum(len(contents) for contents in expected.values())
+        + stub.stat().st_size
+        + 1024 * 1024
+    )
+    check_staging_space(work, size * (2 if UKI_CONFIG["privateKey"] is not None else 1))
+    run(command)
+    image = unsigned
+    if UKI_CONFIG["privateKey"] is not None:
+        image = directory / "signed.efi"
+        run(
+            [
+                UKI_CONFIG["sbsign"],
+                "--key",
+                UKI_CONFIG["privateKey"],
+                "--cert",
+                UKI_CONFIG["certificate"],
+                "--output",
+                image,
+                unsigned,
+            ]
+        )
+    verify_signature(image)
+    payload = PEImage.read(image)
+    sections = payload.sections()
+    stub_payload = PEImage.read(stub)
+    stub_sections = stub_payload.sections()
+    if (payload.header.machine, payload.header.entrypoint) != (
+        stub_payload.header.machine,
+        stub_payload.header.entrypoint,
+    ):
+        raise ValueError("UKI does not execute the selected systemd-stub")
+    for name, contents in expected.items():
+        if sections.get(name) != contents:
+            raise ValueError(f"UKI payload mismatch: {name}")
+    for name, stub_contents in stub_sections.items():
+        section = payload.header.sections.get(name)
+        if name != ".sbat" and (
+            sections.get(name) != stub_contents
+            or section is None
+            or section.size != stub_payload.header.sections[name].size
+        ):
+            raise ValueError(f"UKI stub mismatch: {name}")
+    # Compute normalized contents once, including every executable byte.
+    identifier = uki_identifier(payload)
+    # Release large payload buffers before reading an installed image.
+    del expected, sections, payload, stub_sections, stub_payload, contents, retained
+    relative = NIXOS_DIR / f"{identifier}-uki.efi"
+    installed = BOOT_MOUNT_POINT / relative
+    if installed.exists():
+        verify_signature(installed)
+        if uki_identifier(PEImage.read(installed)) != identifier:
+            raise ValueError(
+                f"Existing UKI contents do not match their name: {installed}"
+            )
+        shutil.rmtree(directory)
+        return BootFile(relative, CopyWriter(installed))
+    # Keep only unique, new, verified images until publication. Reinstalling
+    # retained generations no longer accumulates images or scratch initrds.
+    staged = work / relative.name
+    if not staged.exists():
+        image.rename(staged)
+    shutil.rmtree(directory)
+    return BootFile(relative, CopyWriter(staged))
+
+
 def boot_file(
     profile: str | None,
     generation: int,
     specialisation: str | None,
     machine_id: str | None,
     bootspec: BootSpec,
+    work: Path,
+    *,
+    critical: bool,
 ) -> tuple[BootFileList, str]:
     if specialisation:
         bootspec = bootspec.specialisations[specialisation]
-    kernel = BootFile.from_source(bootspec.kernel)
+    kernel = (
+        uki_boot_file(bootspec, work, generation, critical=critical)
+        if UKI_CONFIG["enable"]
+        else BootFile.from_source(bootspec.kernel)
+    )
     initrd = BootFile.from_initrd(
         generation,
         bootspec.initrd,
@@ -415,20 +854,33 @@ def boot_file(
         [
             f"title {title}",
             f"version {description}",
-            f"linux /{str(kernel.path)}",
-            f"initrd /{str(initrd.path)}",
         ]
-        + list(map(lambda initrd: f"initrd /{initrd}", bootspec.extraInitrdPaths))
+        + (
+            [f"uki /{kernel.path}"]
+            if UKI_CONFIG["enable"]
+            else [
+                f"linux /{kernel.path}",
+                f"initrd /{initrd.path}",
+                *[f"initrd /{extra}" for extra in bootspec.extraInitrdPaths],
+                f"options {kernel_params}",
+            ]
+        )
         + [
-            f"options {kernel_params}",
             f"machine-id {machine_id}" if machine_id is not None else None,
-            f"devicetree /{str(devicetree.path)}" if devicetree is not None else None,
+            f"devicetree /{devicetree.path}"
+            if devicetree is not None and not UKI_CONFIG["enable"]
+            else None,
             f"sort-key {bootspec.sortKey}",
         ]
     )
     contents = "\n".join(filter(None, boot_entry))
     entry, bootctl_id = BootFile.from_entry(contents.encode("utf-8"))
-    return (list(filter(None, [kernel, initrd, devicetree, entry])), bootctl_id)
+    return (
+        [kernel, entry]
+        if UKI_CONFIG["enable"]
+        else list(filter(None, [kernel, initrd, devicetree, entry])),
+        bootctl_id,
+    )
 
 
 def get_generations(profile: str | None = None) -> list[SystemIdentifier]:
@@ -474,21 +926,34 @@ def get_profiles() -> list[str]:
 
 
 def install_bootloader(args: argparse.Namespace) -> None:
-    try:
-        with open("/etc/machine-id") as machine_file:
-            machine_id = machine_file.readlines()[0].strip()
-    except IOError as e:
-        if e.errno != errno.ENOENT:
-            raise
-        machine_id = None
+    with tempfile.TemporaryDirectory(prefix="systemd-boot-uki-") as directory:
+        install_bootloader_staged(args, Path(directory))
 
-    if os.getenv("NIXOS_INSTALL_GRUB") == "1":
-        warnings.warn(
-            "NIXOS_INSTALL_GRUB env var deprecated, use NIXOS_INSTALL_BOOTLOADER",
-            DeprecationWarning,
+
+def check_uki_space(boot_files: BootFileList) -> None:
+    filesystem = os.statvfs(BOOT_MOUNT_POINT)
+    cluster = filesystem.f_frsize
+    required = 1024 * 1024  # Directory entries and filesystem metadata.
+    seen: set[Path] = set()
+    for boot_file in boot_files:
+        if boot_file.path in seen or (BOOT_MOUNT_POINT / boot_file.path).exists():
+            continue
+        seen.add(boot_file.path)
+        writer = boot_file.writer
+        if isinstance(writer, CopyWriter):
+            size = writer.source.stat().st_size
+        elif isinstance(writer, ContentsWriter):
+            size = len(writer.contents)
+        else:
+            raise TypeError("Unexpected UKI writer")
+        required += ((size + cluster - 1) // cluster + 1) * cluster
+    if required > filesystem.f_bavail * cluster:
+        raise OSError(
+            errno.ENOSPC, "Insufficient boot filesystem space for staged UKIs"
         )
-        os.environ["NIXOS_INSTALL_BOOTLOADER"] = "1"
 
+
+def update_boot_manager() -> None:
     # flags to pass to bootctl install/update
     bootctl_flags = []
 
@@ -535,6 +1000,30 @@ def install_bootloader(args: argparse.Namespace) -> None:
                     f"bootctl update failed: {error} {json.dumps(error_params)}"
                 )
 
+
+def install_bootloader_staged(args: argparse.Namespace, work: Path) -> None:
+    check_signing_inputs()
+    if UKI_CONFIG["privateKey"] is not None:
+        check_signed_managers()
+    try:
+        with open("/etc/machine-id") as machine_file:
+            machine_id = machine_file.readlines()[0].strip()
+    except IOError as e:
+        if e.errno != errno.ENOENT:
+            raise
+        machine_id = None
+
+    if os.getenv("NIXOS_INSTALL_GRUB") == "1":
+        warnings.warn(
+            "NIXOS_INSTALL_GRUB env var deprecated, use NIXOS_INSTALL_BOOTLOADER",
+            DeprecationWarning,
+        )
+        os.environ["NIXOS_INSTALL_BOOTLOADER"] = "1"
+
+    if not UKI_CONFIG["enable"]:
+        update_boot_manager()
+
+    LOADER_CONF.parent.mkdir(parents=True, exist_ok=True)
     (BOOT_MOUNT_POINT / NIXOS_DIR).mkdir(parents=True, exist_ok=True)
     (BOOT_MOUNT_POINT / "loader/entries").mkdir(parents=True, exist_ok=True)
 
@@ -559,12 +1048,16 @@ def install_bootloader(args: argparse.Namespace) -> None:
     default_config = Path(args.default_config)
     default_entry_id: str | None = None
 
+    run([PREPARE_EXTRA_FILES])
+
     for gen in gens:
         bootspec = get_bootspec(gen.profile, gen.generation)
         if bootspec is None:
             continue
         is_default = Path(bootspec.init).parent == default_config
-        new_boot_files, new_bootctl_id = boot_file(*gen, machine_id, bootspec)
+        new_boot_files, new_bootctl_id = boot_file(
+            *gen, machine_id, bootspec, work, critical=is_default
+        )
         boot_files.extend(new_boot_files)
         if is_default:
             default_entry_id = new_bootctl_id
@@ -577,21 +1070,38 @@ def install_bootloader(args: argparse.Namespace) -> None:
                 specialisation_name,
                 machine_id,
                 bootspec,
+                work,
+                critical=is_default,
             )
             boot_files.extend(new_boot_files)
             if is_default:
                 default_entry_id = new_bootctl_id
                 critical_paths.update(bf.path for bf in new_boot_files)
 
+    if UKI_CONFIG["enable"] and default_entry_id is None:
+        raise ValueError(
+            "Requested default generation has no usable bootspec; refusing UKI installation"
+        )
+
+    if UKI_CONFIG["enable"]:
+        check_uki_space(boot_files)
+
+    if UKI_CONFIG["enable"] and UKI_CONFIG["privateKey"] is None:
+        update_boot_manager()
+
     # Garbage-collect stale kernels/initrds/entries before re-populating extra
     # files, so that user-supplied extraEntries (which may also live under
     # loader/entries and start with `nixos-`) are not removed again.
-    garbage_collect(boot_files)
+    if not UKI_CONFIG["enable"]:
+        garbage_collect(boot_files)
 
     write_boot_files(boot_files, critical_paths)
 
     write_loader_conf(default_entry_id)
 
+    if UKI_CONFIG["enable"]:
+        garbage_collect(boot_files)
+
     remove_extra_files()
     run([COPY_EXTRA_FILES])
 
@@ -664,6 +1174,9 @@ def main() -> None:
 
     try:
         install_bootloader(args)
+    except (ValueError, OSError, subprocess.CalledProcessError) as error:
+        print(f"error: {error}", file=sys.stderr)
+        sys.exit(1)
     finally:
         # Since fat32 provides little recovery facilities after a crash,
         # it can leave the system in an unbootable state, when a crash/outage
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 31590bb1101b..bd736c4d106b 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -96,8 +96,28 @@ let
         )}
       '';
 
+      prepareExtraFiles = pkgs.writeShellScript "prepare-extra-files" ''
+        set -euo pipefail
+        ${cfg.extraPrepareCommands}
+      '';
+
       bootCountingTries = cfg.bootCounting.tries;
       bootCounting = if cfg.bootCounting.enable then "True" else "False";
+
+      ukiConfig = pkgs.writeText "systemd-boot-uki.json" (
+        builtins.toJSON {
+          inherit (cfg.uki) enable;
+          inherit (pkgs.stdenv.hostPlatform) efiArch;
+          ukify =
+            if cfg.uki.enable then
+              "${config.systemd.package.override { withUkify = true; }}/lib/systemd/ukify"
+            else
+              "";
+          inherit (cfg.uki) privateKey certificate;
+          sbsign = if cfg.uki.privateKey != null then "${pkgs.sbsigntool}/bin/sbsign" else "";
+          sbverify = if cfg.uki.privateKey != null then "${pkgs.sbsigntool}/bin/sbverify" else "";
+        }
+      );
     };
   };
 
@@ -176,6 +196,70 @@ in
       '';
     };
 
+    uki = {
+      enable = mkEnableOption "install-time unified kernel images using systemd-stub" // {
+        description = ''
+          Assemble unified kernel images from each retained generation's bootspec
+          using upstream systemd-stub and ukify during bootloader installation.
+          Generation selection, specialisations and boot counting use the existing
+          systemd-boot entries. This does not use {option}`boot.uki` build settings.
+
+          Each image contains its own kernel and initrd, including initrd secrets.
+          Allow sufficient space on the boot filesystem for all retained images
+          and in `TMPDIR` for new images and assembly scratch files. Unchanged
+          installed images are verified and reused; they do not accumulate in
+          temporary storage. Set `TMPDIR` to a larger filesystem if necessary.
+          Existing images are pruned only after new images and entries are installed.
+
+          Extra initrd archives are resolved relative to the boot partition (XBOOTLDR if
+          configured, otherwise the ESP) and must exist
+          before assembly. Create them with
+          {option}`boot.loader.systemd-boot.extraPrepareCommands`; the existing
+          {option}`boot.loader.systemd-boot.extraInstallCommands` hook runs after
+          assembly and menu generation.
+        '';
+      };
+
+      privateKey = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "/var/lib/sbctl/keys/db/db.key";
+        description = ''
+          Runtime absolute path to a PEM private key for signing UKIs. The key
+          must be owned by root and inaccessible to other users, and must not
+          reside in the Nix store. Its resolved parent directories must be owned
+          and writable only by root. Set {option}`boot.loader.systemd-boot.uki.certificate`
+          alongside it. When null, UKIs are installed unsigned.
+
+          Signing requires an existing systemd-boot manager signed with this
+          certificate, matching {option}`systemd.package`, at both the normal
+          and fallback EFI paths. This initial implementation verifies and
+          preserves those managers; it refuses manager upgrades. Key enrollment
+          and manager provisioning, including firmware boot entry registration,
+          are separate administrative steps. In signed mode the installer does
+          not run `bootctl install/update`, touch EFI variables or apply
+          {option}`boot.loader.systemd-boot.graceful`.
+
+          Retired runtime secrets are preserved from authenticated installed
+          UKIs. During migration, unauthenticated legacy initrd tails cannot be
+          signed: keep the runtime secret files available for the first signed
+          installation, or the non-default generation receives a pristine initrd.
+        '';
+      };
+
+      certificate = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "/var/lib/sbctl/keys/db/db.pem";
+        description = ''
+          Runtime absolute path to the PEM certificate matching
+          {option}`boot.loader.systemd-boot.uki.privateKey`. The certificate is
+          public and may reside in the Nix store. Certificates outside the store and their
+          parent directories must be owned and writable only by root.
+        '';
+      };
+    };
+
     sortKey = mkOption {
       default = "nixos";
       type = types.str;
@@ -253,6 +337,21 @@ in
       '';
     };
 
+    extraPrepareCommands = mkOption {
+      default = "";
+      type = types.lines;
+      description = ''
+        Additional shell commands run before preparing boot files and generating
+        menu entries. Use this to create boot-partition-relative archives listed in
+        {option}`system.boot.extraInitrd.paths` before UKI assembly, including
+        during the first installation. The boot partition is XBOOTLDR when
+        configured, otherwise the ESP. These commands may change extra files
+        even if subsequent bootloader installation fails. Commands that need the
+        generated menu entries belong in
+        {option}`boot.loader.systemd-boot.extraInstallCommands` instead.
+      '';
+    };
+
     extraInstallCommands = mkOption {
       default = "";
       example = ''
@@ -539,6 +638,27 @@ in
 
   config = mkIf cfg.enable {
     assertions = [
+      {
+        assertion = (cfg.uki.privateKey == null) == (cfg.uki.certificate == null);
+        message = "systemd-boot UKI signing requires both privateKey and certificate.";
+      }
+      {
+        assertion = cfg.uki.privateKey == null || cfg.uki.enable;
+        message = "systemd-boot UKI signing requires uki.enable.";
+      }
+      {
+        assertion =
+          cfg.uki.privateKey == null
+          || (
+            cfg.uki.certificate != null
+            && (
+              hasPrefix "/" cfg.uki.privateKey
+              && !(hasPrefix builtins.storeDir cfg.uki.privateKey)
+              && hasPrefix "/" cfg.uki.certificate
+            )
+          );
+        message = "systemd-boot UKI signing requires absolute runtime paths and a private key outside the Nix store.";
+      }
       {
         assertion = (hasPrefix "/" efi.efiSysMountPoint);
         message = "The ESP mount point '${toString efi.efiSysMountPoint}' must be an absolute path";
@@ -646,6 +766,7 @@ in
 
     boot.bootspec.extensions."org.nixos.systemd-boot" = {
       inherit (config.boot.loader.systemd-boot) sortKey;
+      uname = config.boot.kernelPackages.kernel.modDirVersion;
       devicetree = lib.mkIf cfg.installDeviceTree "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
     };
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a446bad2b517..cbdac9713309 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -626,7 +626,7 @@ in
   etebase-server = runTest ./etebase-server.nix;
   etesync-dav = runTest ./etesync-dav.nix;
   evcc = runTest ./evcc.nix;
-  extra-initrd = import ./extra-initrd.nix { inherit runTest; };
+  extra-initrd = import ./extra-initrd.nix { inherit runTest lib; };
   facter = runTest ./facter;
   fail2ban = runTest ./fail2ban.nix;
   fakeroute = runTest ./fakeroute.nix;
diff --git a/nixos/tests/extra-initrd.nix b/nixos/tests/extra-initrd.nix
index 9fd7084d1345..e5abdde292ba 100644
--- a/nixos/tests/extra-initrd.nix
+++ b/nixos/tests/extra-initrd.nix
@@ -1,4 +1,4 @@
-{ runTest }:
+{ runTest, lib }:
 let
   common =
     { config, pkgs, ... }:
@@ -50,26 +50,43 @@ let
       # the extra initrd and our initrd mount unit bound it into sysroot
       assert machine.succeed("cat /run/canary.txt").strip() == "canary"
     '';
-in
-{
-  systemd-boot = runTest (
-    { pkgs, ... }: {
-      name = "systemd-boot-extra-initrd";
+  systemdBootTest =
+    uki:
+    runTest (
+      { pkgs, ... }: {
+        name = "systemd-boot-extra-initrd" + lib.optionalString uki "-uki";
 
-      nodes.machine = { config, ... }: {
-        imports = [ common ];
+        nodes.machine = { config, ... }: {
+          imports = [ common ];
 
-        boot.loader.systemd-boot = {
-          enable = true;
-          extraInstallCommands = ''
-            cp ${canaryCpio pkgs} ${config.boot.loader.efi.efiSysMountPoint}/${extraInitrdPath}
-          '';
+          boot.loader.systemd-boot = {
+            enable = true;
+            uki.enable = uki;
+            ${if uki then "extraPrepareCommands" else "extraInstallCommands"} = ''
+              cp ${canaryCpio pkgs} ${config.boot.loader.efi.efiSysMountPoint}/${extraInitrdPath}
+            '';
+          };
         };
-      };
 
-      inherit testScript;
-    }
-  );
+        testScript =
+          lib.optionalString uki "machine.start(allow_reboot=True)\n"
+          + testScript
+          + lib.optionalString uki ''
+            machine.succeed("bootctl status | grep -F systemd-stub")
+            # A conflicting installer-CWD archive must not override the ESP file.
+            machine.succeed("printf incorrect > /root/custom.cpio")
+            machine.succeed("cd /root; /run/current-system/bin/switch-to-configuration boot")
+            machine.reboot()
+            machine.wait_for_unit("multi-user.target")
+            assert machine.succeed("cat /run/canary.txt").strip() == "canary"
+            machine.succeed("bootctl status | grep -F systemd-stub")
+          '';
+      }
+    );
+in
+{
+  systemd-boot = systemdBootTest false;
+  systemd-boot-uki = systemdBootTest true;
 
   limine = runTest {
     name = "limine-extra-initrd";
diff --git a/nixos/tests/systemd-boot-uki.nix b/nixos/tests/systemd-boot-uki.nix
new file mode 100644
index 000000000000..661dba893b55
--- /dev/null
+++ b/nixos/tests/systemd-boot-uki.nix
@@ -0,0 +1,405 @@
+{
+  signed ? false,
+  xbootldr ? false,
+}:
+{ pkgs, lib, ... }:
+let
+  extraArchive = pkgs.runCommand "uki-extra-initrd.cpio" { nativeBuildInputs = [ pkgs.cpio ]; } ''
+    printf disposable-extra-archive > uki-extra-canary
+    find . -print0 | cpio --null -o --format=newc > $out
+  '';
+  common = {
+    # The XBOOTLDR machine uses the explicit disk image below; candidate nodes
+    # supply closures only and must not request QEMU's default system image.
+    virtualisation.useBootLoader = if xbootldr then lib.mkForce false else true;
+    virtualisation.directBoot.enable = lib.mkIf xbootldr false;
+    boot.loader.supportsInitrdSecrets = lib.mkIf xbootldr (lib.mkOverride 0 true);
+    virtualisation.useEFIBoot = true;
+    virtualisation.memorySize = 2048;
+    virtualisation.diskSize = 4096;
+    # Every candidate closure must retain the custom disk's partition layout.
+    virtualisation.useDefaultFilesystems = lib.mkIf xbootldr false;
+    virtualisation.bootPartition = lib.mkIf xbootldr null;
+    virtualisation.fileSystems = lib.mkIf xbootldr {
+      "/" = {
+        device = "/dev/vda3";
+        fsType = "ext4";
+      };
+      "/boot" = {
+        device = "/dev/vda2";
+        fsType = "vfat";
+        noCheck = true;
+      };
+      "/efi" = {
+        device = "/dev/vda1";
+        fsType = "vfat";
+        noCheck = true;
+      };
+    };
+    boot.loader.systemd-boot = {
+      enable = true;
+      uki.enable = true;
+      bootCounting.enable = true;
+    };
+    boot.loader.efi.canTouchEfiVariables = true;
+    boot.loader.efi.efiSysMountPoint = if xbootldr then "/efi" else "/boot";
+    boot.loader.systemd-boot.xbootldrMountPoint = lib.mkIf xbootldr "/boot";
+    system.boot.extraInitrd.paths = lib.optionals xbootldr [ "extra-uki.cpio" ];
+    boot.loader.systemd-boot.extraPrepareCommands = lib.mkIf xbootldr ''
+      cp ${extraArchive} /boot/extra-uki.cpio
+    '';
+    boot.initrd.systemd.mounts = lib.optionals xbootldr [
+      {
+        what = "/uki-extra-canary";
+        where = "/sysroot/run/uki-extra-canary";
+        type = "none";
+        options = "bind";
+        unitConfig.DefaultDependencies = false;
+        requiredBy = [ "initrd-fs.target" ];
+        before = [ "initrd-fs.target" ];
+      }
+    ];
+    boot.initrd.systemd.enable = true;
+    system.switch.enable = true;
+    nix.enable = true;
+    environment.etc."machine-id".text = "1234567890abcdef1234567890abcdef\n";
+  };
+  candidate = marker: {
+    imports = [ common ];
+    # These nodes supply closures; only the bootstrap machine is started.
+    virtualisation.installBootLoader = false;
+    boot.kernelParams = [ "uki.test=${marker}" ];
+    boot.loader.systemd-boot.uki = lib.mkIf signed {
+      privateKey = "/var/lib/sbctl/keys/db/db.key";
+      certificate = "/var/lib/sbctl/keys/db/db.pem";
+    };
+    boot.initrd.secrets."/run/uki-test-secret" = "/root/uki-secret-${marker}";
+    specialisation.recovery.configuration.boot.kernelParams = [ "uki.specialisation=1" ];
+  };
+in
+{
+  name =
+    "systemd-boot-uki"
+    + lib.optionalString signed "-secure-boot"
+    + lib.optionalString xbootldr "-xbootldr";
+  meta.maintainers = with lib.maintainers; [ julienmalka ];
+  nodes = {
+    machine = { nodes, config, ... }: {
+      imports = [ common ];
+      # Exercise migration from legacy systemd-boot entries on first install.
+      boot.loader.systemd-boot.uki.enable = lib.mkForce false;
+      # Model an older bootspec without the new uname extension.
+      boot.bootspec.extensions."org.nixos.systemd-boot".uname = lib.mkForce null;
+      boot.initrd.secrets."/run/uki-legacy-secret" = "/root/uki-secret-legacy";
+      boot.loader.systemd-boot.extraPrepareCommands = ''
+        printf 'disposable-legacy-fixture\n' > /root/uki-secret-legacy
+      '';
+      # UKIs duplicate the initrd for each generation and specialisation.
+      virtualisation.useBootLoader = lib.mkForce false;
+      # The custom disk image below installs systemd-boot; suppress the
+      # direct-kernel QEMU module's assumption that secrets are unsupported.
+      boot.loader.supportsInitrdSecrets = lib.mkOverride 0 true;
+      virtualisation.directBoot.enable = false;
+      virtualisation.useDefaultFilesystems = false;
+      virtualisation.bootPartition = null;
+      virtualisation.fileSystems = {
+        "/" = {
+          device = if xbootldr then "/dev/vda3" else "/dev/vda2";
+          fsType = "ext4";
+        };
+        "/boot" = {
+          device = if xbootldr then "/dev/vda2" else "/dev/vda1";
+          fsType = "vfat";
+          noCheck = true;
+        };
+      }
+      // lib.optionalAttrs xbootldr {
+        "/efi" = {
+          device = "/dev/vda1";
+          fsType = "vfat";
+          noCheck = true;
+        };
+      };
+      system.build.diskImage = import ../lib/make-disk-image.nix {
+        inherit config pkgs lib;
+        label = "nixos";
+        format = "qcow2";
+        partitionTableType = if xbootldr then "efixbootldr" else "efi";
+        bootSize = "1024M";
+        touchEFIVars = true;
+        installBootLoader = true;
+        copyChannel = false;
+      };
+      virtualisation.efi.variables = "${config.system.build.diskImage}/efi-vars.fd";
+      environment.systemPackages = [
+        pkgs.sbctl
+        pkgs.sbsigntool
+        pkgs.openssl
+        pkgs.binutils
+        pkgs.python3
+      ];
+      system.extraDependencies = [
+        nodes.first.system.build.toplevel
+        nodes.second.system.build.toplevel
+      ];
+    };
+    first = candidate "first";
+    second = candidate "second";
+  };
+  testScript = { nodes, ... }: ''
+    import os
+    import shlex
+    import subprocess
+    import tempfile
+
+    disk = tempfile.NamedTemporaryFile()
+    subprocess.run([
+        "${nodes.machine.virtualisation.qemu.package}/bin/qemu-img", "create",
+        "-f", "qcow2", "-F", "qcow2", "-b",
+        "${nodes.machine.system.build.diskImage}/nixos.qcow2", disk.name,
+    ], check=True)
+    os.environ["NIX_DISK_IMAGE"] = disk.name
+
+    first = "${nodes.first.system.build.toplevel}"
+    second = "${nodes.second.system.build.toplevel}"
+    recovery = "${nodes.first.specialisation.recovery.configuration.system.build.toplevel}"
+    certificate = "/var/lib/sbctl/keys/db/db.pem"
+    esp = "${if xbootldr then "/efi" else "/boot"}"
+
+    def check_boot(system_path, marker, generation, specialisation=False):
+        machine.wait_for_unit("multi-user.target")
+        machine.succeed(f'test "$(readlink -f /run/current-system)" = "{system_path}"')
+        machine.succeed(f"grep -F '{marker}' /proc/cmdline")
+        machine.succeed("bootctl status | grep -F systemd-stub")
+        ${lib.optionalString signed ''
+          machine.succeed("bootctl status | grep -F 'Secure Boot: enabled (user)'")
+        ''}
+        machine.succeed("grep -Fx disposable-uki-fixture /run/uki-test-secret")
+        ${lib.optionalString xbootldr ''
+          machine.succeed("grep -Fx disposable-extra-archive /run/uki-extra-canary")
+              machine.fail("test -e /efi/extra-uki.cpio")
+        ''}
+        title = "NixOS (recovery)" if specialisation else "NixOS"
+        # A previously blessed rollback entry does not pull in boot-complete.target.
+        machine.wait_until_succeeds(
+            f"entry=$(grep -l 'version Generation {generation} ' /boot/loader/entries/nixos-*.conf | "
+            f"xargs grep -lFx 'title {title}'); test -n \"$entry\"; "
+            "case $entry in *+*) exit 1;; esac"
+        )
+
+    def image_for(generation):
+        entry = machine.succeed(
+            f"grep -l 'version Generation {generation} ' /boot/loader/entries/nixos-*.conf | "
+            "xargs grep -l '^title NixOS$'"
+        ).strip()
+        return "/boot" + machine.succeed(f"sed -n 's/^uki //p' {shlex.quote(entry)}").strip()
+
+    def snapshot():
+        return machine.succeed(f"find /boot {esp} -type f -exec sha256sum {{}} + | sort -u")
+
+    def install(system_path):
+        machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {system_path}")
+        machine.succeed(f"{system_path}/bin/switch-to-configuration boot")
+
+    machine.start(allow_reboot=True)
+    machine.wait_for_unit("multi-user.target")
+    machine.fail("bootctl status | grep -F systemd-stub")
+    machine.succeed("grep -Fx disposable-legacy-fixture /run/uki-legacy-secret")
+    ${lib.optionalString (!signed) ''machine.succeed("rm /root/uki-secret-legacy")''}
+    machine.succeed("printf 'disposable-uki-fixture\\n' | tee /root/uki-secret-first /root/uki-secret-second")
+    machine.succeed("mkdir -p /boot/EFI/other; printf preserved > /boot/EFI/other/keep.efi")
+
+    ${lib.optionalString signed ''
+      with subtest("Missing signing key leaves every existing boot file unchanged"):
+          machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {first}")
+          before = snapshot()
+          machine.fail(f"{first}/bin/switch-to-configuration boot")
+          assert snapshot() == before
+
+      # All enrollment and signing happen exclusively in this disposable guest.
+      machine.succeed("sbctl create-keys")
+      machine.succeed(f"sbctl sign {esp}/EFI/systemd/systemd-bootx64.efi")
+      machine.succeed(f"sbctl sign {esp}/EFI/BOOT/BOOTX64.EFI")
+      machine.succeed("sbctl enroll-keys --yes-this-might-brick-my-machine")
+
+      with subtest("A readable signing key is refused before publication"):
+          machine.succeed("chmod 0644 /var/lib/sbctl/keys/db/db.key")
+          before = snapshot()
+          machine.fail(f"{first}/bin/switch-to-configuration boot")
+          assert snapshot() == before
+          machine.succeed("chmod 0600 /var/lib/sbctl/keys/db/db.key")
+
+      with subtest("A replaceable public certificate is refused before publication"):
+          machine.succeed(f"chmod 0666 {certificate}")
+          before = snapshot()
+          error = machine.fail(f"{first}/bin/switch-to-configuration boot 2>&1")
+          assert "UKI certificate" in error and "Traceback" not in error, error
+          assert snapshot() == before
+          machine.succeed(f"chmod 0644 {certificate}")
+
+      with subtest("Mismatched certificate fails before ESP publication"):
+          machine.succeed(f"cp {certificate} /root/original.pem")
+          machine.succeed(
+              f"openssl req -new -x509 -newkey rsa:2048 -noenc -days 1 "
+              f"-subj /CN=DisposableWrongKey/ -keyout /root/wrong.key -out {certificate}"
+          )
+          before = snapshot()
+          machine.fail(f"{first}/bin/switch-to-configuration boot")
+          assert snapshot() == before
+          machine.succeed(f"cp /root/original.pem {certificate}")
+
+      with subtest("Signed migration never promotes an unauthenticated legacy initrd tail"):
+          machine.succeed("rm /root/uki-secret-legacy")
+          machine.succeed("entry=$(grep -l 'version Generation 1 ' /boot/loader/entries/nixos-*.conf); initrd=$(sed -n 's/^initrd //p' $entry | head -1); printf untrusted-legacy-tail >> /boot$initrd")
+          install(first)
+          legacy_image = image_for(1)
+          machine.succeed(f"objcopy --dump-section .initrd=/root/legacy-initrd {legacy_image} /root/inspected.efi")
+          machine.fail("grep -aF untrusted-legacy-tail /root/legacy-initrd")
+          machine.fail("grep -aF disposable-legacy-fixture /root/legacy-initrd")
+          machine.succeed("printf 'disposable-legacy-fixture\\n' > /root/uki-secret-legacy")
+      ${lib.optionalString xbootldr ''
+        # Signed mode must create ESP/loader itself, before publication.
+        machine.succeed("rm -rf /efi/loader")
+      ''}
+    ''}
+
+    with subtest("Install and actually boot the first UKI generation"):
+        install(first)
+        first_image = image_for(2)
+        machine.succeed(f"objcopy --dump-section .cmdline=/root/cmdline {shlex.quote(first_image)} /root/inspected.efi")
+        machine.succeed(f"grep -F 'init={first}/init' /root/cmdline")
+        ${lib.optionalString signed ''
+          machine.succeed(f"sbverify --cert {certificate} {shlex.quote(first_image)}")
+        ''}
+        machine.reboot()
+        check_boot(first, "uki.test=first", 2)
+
+    ${lib.optionalString signed ''machine.succeed("rm /root/uki-secret-legacy")''}
+
+    with subtest("Migration retains a legacy initrd whose runtime secret is retired"):
+        entry = machine.succeed(
+            "grep -l 'version Generation 1 ' /boot/loader/entries/nixos-*.conf"
+        ).strip()
+        entry_id = os.path.basename(entry).split("+")[0].removesuffix(".conf") + ".conf"
+        machine.succeed(f"bootctl set-oneshot {shlex.quote(entry_id)}")
+        machine.reboot()
+        machine.wait_for_unit("multi-user.target")
+        machine.succeed("bootctl status | grep -F systemd-stub")
+        machine.succeed("grep -Fx disposable-legacy-fixture /run/uki-legacy-secret")
+        machine.fail("test -e /root/uki-secret-legacy")
+        machine.reboot()
+        check_boot(first, "uki.test=first", 2)
+
+    with subtest("Actually boot the forward UKI generation"):
+        # An older generation's appender now fails, including its specialisation.
+        machine.succeed("rm /root/uki-secret-first")
+        first_hash = machine.succeed(f"sha256sum {shlex.quote(first_image)}")
+        with subtest("Insufficient temporary space is actionable and leaves boot files unchanged"):
+            machine.succeed("mkdir -p /root/uki-small-tmp; mount -t tmpfs -o size=4M tmpfs /root/uki-small-tmp")
+            before = snapshot()
+            error = machine.fail(f"TMPDIR=/root/uki-small-tmp {first}/bin/switch-to-configuration boot 2>&1")
+            assert "TMPDIR" in error and "Traceback" not in error, error
+            assert snapshot() == before
+            machine.succeed("umount /root/uki-small-tmp")
+        with subtest("Insufficient space fails before publication"):
+            machine.succeed(f"nix-env -p /nix/var/nix/profiles/system --set {second}")
+            machine.succeed(
+                "free=$(df --output=avail -B1 /boot | tail -1); "
+                "fallocate -l $((free - 4 * 1024 * 1024)) /boot/space-fixture"
+            )
+            before = snapshot()
+            machine.fail(f"{second}/bin/switch-to-configuration boot")
+            assert snapshot() == before
+            machine.succeed("rm /boot/space-fixture")
+        install(second)
+        assert machine.succeed(f"sha256sum {shlex.quote(first_image)}") == first_hash
+        second_image = image_for(3)
+        assert second_image != first_image
+        machine.reboot()
+        check_boot(second, "uki.test=second", 3)
+
+    with subtest("Reinstall preserves a blessed entry and image identity"):
+        before = snapshot()
+        machine.succeed(f"{second}/bin/switch-to-configuration boot")
+        assert snapshot() == before
+
+    with subtest("Missing secrets for the requested default remain fatal"):
+        machine.succeed("mv /root/uki-secret-second /root/saved-secret")
+        before = snapshot()
+        machine.fail(f"{second}/bin/switch-to-configuration boot")
+        assert snapshot() == before
+        machine.succeed("mv /root/saved-secret /root/uki-secret-second")
+
+    with subtest("Retained UKIs still require intact executable contents"):
+        machine.succeed(f"cp {shlex.quote(first_image)} /root/retained.efi")
+        machine.succeed(f"printf X | dd of={shlex.quote(first_image)} bs=1 seek=512 count=1 conv=notrunc")
+        before = snapshot()
+        machine.fail(f"{second}/bin/switch-to-configuration boot")
+        assert snapshot() == before
+        machine.succeed(f"cp /root/retained.efi {shlex.quote(first_image)}")
+
+    with subtest("A corrupted existing UKI is refused before menu/default changes"):
+        machine.succeed(f"cp {shlex.quote(second_image)} /root/original.efi")
+        machine.succeed(f"printf X | dd of={shlex.quote(second_image)} bs=1 seek=512 count=1 conv=notrunc")
+        before = snapshot()
+        machine.fail(f"{second}/bin/switch-to-configuration boot")
+        assert snapshot() == before
+        machine.succeed(f"cp /root/original.efi {shlex.quote(second_image)}")
+
+    with subtest("Malformed optional headers and duplicate zero-sized sections are refused"):
+        machine.succeed(f"cp {shlex.quote(second_image)} /root/pe-original.efi")
+        for mutation in ("short_header", "missing_directory", "duplicate_empty_section"):
+            script = (
+                "import struct; "
+                f"p={second_image!r}; f=open(p,'r+b'); h=f.read(4096); "
+                "pe=struct.unpack_from('<I',h,60)[0]; opt=pe+24; "
+            )
+            if mutation == "short_header":
+                script += "f.seek(pe+20); f.write(struct.pack('<H',20))"
+            elif mutation == "missing_directory":
+                script += "f.seek(opt+108); f.write(struct.pack('<I',4))"
+            else:
+                script += "table=opt+struct.unpack_from('<H',h,pe+20)[0]; f.seek(table); f.write(b'.cmdline'); f.seek(table+16); f.write(struct.pack('<I',0))"
+            machine.succeed("${pkgs.python3}/bin/python3 -c " + shlex.quote(script))
+            before = snapshot()
+            machine.fail(f"{second}/bin/switch-to-configuration boot")
+            assert snapshot() == before
+            machine.succeed(f"cp /root/pe-original.efi {shlex.quote(second_image)}")
+
+    ${lib.optionalString signed ''
+      with subtest("A trusted but different manager is refused before publication"):
+          manager = f"{esp}/EFI/systemd/systemd-bootx64.efi"
+          machine.succeed(f"cp {manager} /root/original-manager.efi")
+          machine.succeed("cp ${nodes.first.systemd.package}/lib/systemd/boot/efi/systemd-bootx64.efi /root/stale-manager.efi")
+          machine.succeed(r"sed -i 's/#### LoaderInfo: systemd-boot [0-9]/#### LoaderInfo: systemd-boot 0/' /root/stale-manager.efi")
+          machine.succeed(f"${pkgs.sbsigntool}/bin/sbsign --key /var/lib/sbctl/keys/db/db.key --cert {certificate} --output {manager} /root/stale-manager.efi")
+          machine.succeed(f"${pkgs.sbsigntool}/bin/sbverify --cert {certificate} {manager}")
+          before = snapshot()
+          error = machine.fail(f"{second}/bin/switch-to-configuration boot 2>&1")
+          assert manager in error and "${nodes.first.systemd.package}" in error, error
+          assert snapshot() == before
+          machine.succeed(f"cp /root/original-manager.efi {manager}")
+    ''}
+
+    with subtest("Actually boot rollback, then its specialisation"):
+        before = snapshot()
+        machine.fail(f"{recovery}/bin/switch-to-configuration boot")
+        assert snapshot() == before
+        machine.succeed("printf 'disposable-uki-fixture\\n' > /root/uki-secret-first")
+        machine.succeed("nix-env -p /nix/var/nix/profiles/system --rollback")
+        machine.succeed(f"{first}/bin/switch-to-configuration boot")
+        machine.reboot()
+        check_boot(first, "uki.test=first", 2)
+        machine.succeed(f"{recovery}/bin/switch-to-configuration boot")
+        machine.reboot()
+        check_boot(recovery, "uki.specialisation=1", 2, specialisation=True)
+
+    with subtest("Pruning removes only unreferenced NixOS boot files"):
+        machine.succeed("nix-env -p /nix/var/nix/profiles/system --delete-generations 3")
+        machine.succeed(f"{recovery}/bin/switch-to-configuration boot")
+        machine.fail(f"test -e {shlex.quote(second_image)}")
+        machine.succeed("grep -Fx preserved /boot/EFI/other/keep.efi")
+        machine.reboot()
+        check_boot(recovery, "uki.specialisation=1", 2, specialisation=True)
+  '';
+}
diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
index 93e58b8eabf2..5c267681ddd6 100644
--- a/nixos/tests/systemd-boot.nix
+++ b/nixos/tests/systemd-boot.nix
@@ -241,6 +241,14 @@ let
     );
 in
 {
+  uki = runTestOn [ "x86_64-linux" ] (import ./systemd-boot-uki.nix { });
+  ukiSecureBoot = runTestOn [ "x86_64-linux" ] (import ./systemd-boot-uki.nix { signed = true; });
+  ukiSecureBootXbootldr = runTestOn [ "x86_64-linux" ] (
+    import ./systemd-boot-uki.nix {
+      signed = true;
+      xbootldr = true;
+    }
+  );
   defaultEntry = defaultEntry { };
   garbage-collect-entry = garbage-collect-entry { };
 
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 958c424ba30e..248a38006a9c 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -777,6 +777,9 @@ stdenv.mkDerivation (finalAttrs: {
           systemd-boot-memtestSortKey
           systemd-boot-netbootxyz
           systemd-boot-secureBoot
+          systemd-boot-uki
+          systemd-boot-ukiSecureBoot
+          systemd-boot-ukiSecureBootXbootldr
           systemd-boot-specialisation
           systemd-boot-switch-test
           systemd-boot-update
