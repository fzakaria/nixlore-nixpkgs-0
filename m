From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wemeet: fix aarch64 load failure on 16K-page kernels
Date: Thu, 24 Sep 2026 13:10:26 +0000
Message-ID: <566506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566506
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wemeet` on `aarch64-linux` currently fails to start on any kernel using a page size larger than 4K (proven: Apple Silicon/Asahi (mandatory 16K pages), probably also affects many Android 15+ devices (16K)):

```
wemeetapp: error while loading shared libraries: libImSDK.so: ELF load command address/offset not page-aligned
```

## WIP(!)

The below fix still doesn't enable a fully functioning install, at least logging in with QR code doesn't work because Qt5WebEngine's Chrome internals also don't work on 16k pages. There is no known fix for this, other than running in e.g. muvm.

## Root cause

The vendor arm64 `.deb` ships several libraries (`libImSDK.so` and others) with `PT_LOAD` segments aligned to 4K. glibc's `ld.so` checks segment alignment against the _runtime_ page size, not the segment's own `p_align` (`elf/dl-load.c`), so these fail to load wherever the page size is larger than 4K. Reproduces on the pristine vendor binary before `autoPatchelfHook` touches it, and confirmed via `dlopen()`/`strace` that the mmap for the offending segment never even gets attempted -- the loader rejects it purely from the header check.

`patchelf` cannot fix this: it only aligns segments it adds or grows itself, never the object's pre-existing ones.

## Fix

`elf-16k-align-fix.py`: reads each `PT_LOAD`'s `p_offset`/`p_vaddr`, and where `(p_vaddr - p_offset) % PAGE_SIZE != 0`, inserts raw padding into the file before that segment so the offset moves into alignment. `p_vaddr` is never touched, so relocations and relative addressing stay correct -- this is a pure file-layout shift, not a relink. `PAGE_SIZE` is set to 65536 (not just 16384) so the result also works on 64K-page kernels, matching what nixpkgs' own aarch64 toolchain already defaults to for its own builds.

Wired in via `postFixupHooks` rather than a plain `postFixup` attribute, because it has to run _after_ `autoPatchelfHook`: auto-patchelf's own RPATH-driven segment growth can itself append a new, still-misaligned segment, so running before it would miss that case. `aarch64-linux` only; no-op on `x86_64-linux`.

## Testing

- Built this exact branch natively on `aarch64-linux` on real Apple Silicon hardware (Asahi Linux, 16K-page kernel):
  `nix build --impure github:ppenguin/nixpkgs/wemeet-aarch64-16k-page-align#legacyPackages.aarch64-linux.wemeet`.
  Before the fix, `wemeet` fails immediately with the error above; with this branch, it starts through Qt/X11 init with no alignment error.
- `nix-build -A wemeet` still builds and runs cleanly on `x86_64-linux` (code path is unaffected -- the added logic only runs under `selectSystem`'s `aarch64-linux` branch).
- Confirmed with `dlopen()`+`strace` (before landing on the final approach) that the failure is a pure header-validation reject with no mmap attempted, that it reproduces on the pristine vendor binary before `autoPatchelfHook` runs, and that the realigned output passes `readelf`/`nix-instantiate --parse`.
- Could not get an emulated `aarch64-linux` build working via qemu-user binfmt on an x86_64 machine to double-check there -- `autoPatchelfHook` hits `ModuleNotFoundError: No module named 'elftools'` under that emulation, but confirmed this is pre-existing and unrelated: it reproduces identically on unmodified `master`.

## AI disclosure

Root-cause analysis, the fix, and this description were produced with Claude Code (model: `claude-sonnet-5`) under my direction and review, per this repo's [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy). Commit carries the required `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566506
base-commit: 7110cd7e531493ac84c63866678f03f2e8bd1308
