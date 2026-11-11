From: "alsaghir" <alsaghir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] github-copilot-app: build with patchelfUnstable to fix startup crash
Date: Wed, 11 Nov 2026 00:20:04 +0000
Message-ID: <586495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586495
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux the app aborts immediately on launch:

```
Inconsistency detected by ld.so: ../sysdeps/x86_64/dl-machine.h:498:
elf_machine_rela_relative: Assertion `ELFW(R_TYPE) (reloc->r_info) == R_X86_64_RELATIVE' failed!
```

### Cause

The default `patchelf` was reverted 0.19.2 → 0.15.2 in 61a15beb37 (#577387). When `autoPatchelfHook` rewrites the ~560 MB main binary, 0.15.2 relocates `.rela.dyn` to the end of the file but corrupts its second entry, flipping it from `R_X86_64_RELATIVE` to `R_X86_64_PLT32`, which trips the `RELACOUNT` assertion in `ld.so`.

`readelf -r` on the main binary, second relocation entry:

| patchelf | 2nd `.rela.dyn` entry | app starts |
|----------|-----------------------|------------|
| 0.15.2   | `R_X86_64_PLT32` (offset `0x20`) | ❌ ld.so assertion |
| 0.18.0   | `R_X86_64_PLT32` | ❌ |
| 0.19.2   | `R_X86_64_RELATIVE` | ✅ |

### Fix

Build with `patchelfUnstable` (currently 0.19.2), the same workaround already used by `firefox-bin`, `thunderbird-bin`, `cf` and others for binaries that 0.15.x cannot patch correctly.

Verified after the change:

```
$ readelf -r -W result/bin/.github-copilot-app-wrapped | grep -c R_X86_64_PLT32
0
$ ./result/bin/github-copilot-app   # launches normally
```

cc maintainer @rachalaraj, and #577387.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Diagnosis and text assisted by an AI tool; reviewed and tested by me.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586495
base-commit: 37fd8767ba2e38eb640373240b98a1d181808773
