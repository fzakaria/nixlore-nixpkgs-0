From: "Nicholas Gigliotti" <ndgigliotti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/systemd-boot: clarify UKI documentation and comments
Date: Tue, 06 Oct 2026 02:53:41 +0000
Message-ID: <570723.patch.5b5ee1a06426@nixpkgs.nixlore.dev>
In-Reply-To: <570723@nixpkgs.nixlore.dev>
References: <570723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570723/commits/5b5ee1a0642657989e29d82972c7ec2f895006c9
X-GitHub-Login: ndgigliotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lead the release note with a minimal enablement example. Describe staging separately from preparation-hook writes and remove redundant comments. Runtime behavior is unchanged.

Assisted-by: Codex (gpt-6.1-sol)
---
 .../doc/manual/release-notes/rl-2611.section.md  | 16 +++++++++++-----
 .../loader/systemd-boot/systemd-boot-builder.py  |  5 ++---
 .../boot/loader/systemd-boot/systemd-boot.nix    |  4 ++--
 nixos/tests/systemd-boot-uki.nix                 |  1 -
 4 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 31560280218f..116d61cf58d2 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -399,15 +399,21 @@ The above example can be migrated via the following structured code block:
 
 - `boot.loader.systemd-boot` gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
 
-- [`boot.loader.systemd-boot.uki.enable`](#opt-boot.loader.systemd-boot.uki.enable)
-  assembles and installs unified kernel images using upstream systemd-stub and
-  ukify, with optional signing through runtime key paths. It retains generation
+- Enable unified kernel images for systemd-boot:
+
+  ```nix
+  boot.loader.systemd-boot.uki.enable = true;
+  ```
+
+  [`boot.loader.systemd-boot.uki.enable`](#opt-boot.loader.systemd-boot.uki.enable)
+  assembles and installs images using upstream systemd-stub and ukify, with
+  optional signing through runtime key paths. It retains generation
   selection, specialisations and boot counting. Signed mode requires separately
   provisioned signed systemd-boot managers matching `systemd.package`; it verifies
   and preserves them and refuses manager upgrades. Key enrollment and TPM policy
   management remain separate. Allow space for a kernel and initrd in every UKI,
-  and temporary staging space for new images. Extra initrd archives can be
-  prepared before assembly using the new
+  and temporary staging space for new images. Prepare extra initrd archives
+  before assembly using the new
   [`boot.loader.systemd-boot.extraPrepareCommands`](#opt-boot.loader.systemd-boot.extraPrepareCommands)
   hook; `extraInstallCommands` keeps its existing after-menu timing. Archives are
   resolved relative to XBOOTLDR when configured, otherwise the ESP.
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 92c20483e3c6..7c5d3ffb14ad 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -604,7 +604,7 @@ def uki_identifier(image: PEImage) -> str:
 
 @functools.cache
 def retained_uki_candidates(work: Path) -> dict[bytes, list[Path]]:
-    # Index just the section table and command line once per installation. Large
+    # Index the section table and command line once per installation. Large
     # payloads are read only for a matching closure, never cached across images.
     candidates: dict[bytes, list[Path]] = {}
     for image in sorted((BOOT_MOUNT_POINT / NIXOS_DIR).glob("*-uki.efi")):
@@ -653,7 +653,7 @@ def check_staging_space(work: Path, required: int) -> None:
 def uki_boot_file(
     bootspec: BootSpec, work: Path, generation: int, *, critical: bool
 ) -> BootFile:
-    # Assemble privately before changing the ESP, boot manager or default.
+    # Stage images privately before publishing UKIs, entries or the default.
     directory = Path(tempfile.mkdtemp(dir=work))
     initrd = directory / "initrd"
     check_staging_space(work, bootspec.initrd.stat().st_size)
@@ -791,7 +791,6 @@ def uki_boot_file(
             or section.size != stub_payload.header.sections[name].size
         ):
             raise ValueError(f"UKI stub mismatch: {name}")
-    # Compute normalized contents once, including every executable byte.
     identifier = uki_identifier(payload)
     # Release large payload buffers before reading an installed image.
     del expected, sections, payload, stub_sections, stub_payload, contents, retained
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index bd736c4d106b..982c744fda74 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -233,7 +233,7 @@ in
 
           Signing requires an existing systemd-boot manager signed with this
           certificate, matching {option}`systemd.package`, at both the normal
-          and fallback EFI paths. This initial implementation verifies and
+          and fallback EFI paths. The installer verifies and
           preserves those managers; it refuses manager upgrades. Key enrollment
           and manager provisioning, including firmware boot entry registration,
           are separate administrative steps. In signed mode the installer does
@@ -342,7 +342,7 @@ in
       type = types.lines;
       description = ''
         Additional shell commands run before preparing boot files and generating
-        menu entries. Use this to create boot-partition-relative archives listed in
+        menu entries. Create boot-partition-relative archives listed in
         {option}`system.boot.extraInitrd.paths` before UKI assembly, including
         during the first installation. The boot partition is XBOOTLDR when
         configured, otherwise the ESP. These commands may change extra files
diff --git a/nixos/tests/systemd-boot-uki.nix b/nixos/tests/systemd-boot-uki.nix
index 661dba893b55..46e860c818fb 100644
--- a/nixos/tests/systemd-boot-uki.nix
+++ b/nixos/tests/systemd-boot-uki.nix
@@ -94,7 +94,6 @@ in
       boot.loader.systemd-boot.extraPrepareCommands = ''
         printf 'disposable-legacy-fixture\n' > /root/uki-secret-legacy
       '';
-      # UKIs duplicate the initrd for each generation and specialisation.
       virtualisation.useBootLoader = lib.mkForce false;
       # The custom disk image below installs systemd-boot; suppress the
       # direct-kernel QEMU module's assumption that secrets are unsupported.
