From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/proxmox-image: write the vma archive through a pipe
Date: Mon, 02 Nov 2026 15:08:32 +0000
Message-ID: <582272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582272
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building a Proxmox image (`system.build.images.proxmox` / `nixos-rebuild build-image --image-variant proxmox`) fails when the Nix build directory is on a block device with 4096-byte logical sectors, for example a LUKS2 volume created with `--sector-size 4096`:
```
vma_queue_write: write error - Invalid argument
```
The reason is in Proxmox' vma writer (`vma-writer.c` from `0027-PVE-Backup-add-vma-backup-format-code.patch`): for a regular output file it adds `O_DIRECT` unless the target directory is on tmpfs, and it writes with 512-byte aligned buffers. With `O_DIRECT`, writes must be aligned to the logical sector size, so on 4K-sector devices every write returns `EINVAL`.

vma also supports an `exec:<command>` target, which it opens with `popen()`. A pipe never gets `O_DIRECT`, so this change lets vma stream directly into `zstd`:
```nix
vma create "exec:${pkgs.zstd}/bin/zstd -q -o ${config.image.fileName}" ...
```
Side effects:
- the uncompressed intermediate `.vma` file and the separate `zstd` step are gone (less disk usage during the build)
- vma does not check the exit status of the `exec:` command (only whether `pclose()` fails), so the archive is tested with `zstd -t` afterwards and the build fails if it is broken

Related: #229313 removed `O_DIRECT` with a source patch for the tmpfs case; that patch is no longer in the module, and upstream vma now skips `O_DIRECT` on tmpfs itself. The 4K-sector case is still affected. This change avoids carrying a patch to the C code.

Current workaround: build with `--option build-dir` pointing to a tmpfs.

Testing (x86_64-linux, module identical to this branch, on top of nixos-unstable 1c89083):
- Built a Proxmox image for a real host config on a 4K-sector LUKS2 disk: fails before the change, succeeds after it.
- `zstd -t` on the result passes; `vma verify` on the decompressed archive passes; `vma config` / `vma list` show the expected config and `drive-virtio0`.
- Restored a freshly built image on Proxmox VE (with "Unique"): boots, no failed units, no boot errors in the journal, DHCP + SSH work, `nix-store --verify --check-contents` passes.

AI disclosure: this change was prepared with Claude Code (Claude Opus 5.5), which did the analysis of the vma source, wrote the patch, the commit message and this description, and ran the builds and checks listed above. I reviewed the change, and the commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582272
base-commit: 8764755d25edfd64437c901ef8023289ee8c6b40
