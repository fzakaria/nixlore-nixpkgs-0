From: "tbontb-iaq" <tbontb-iaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: Copilot's static-PIE tgrep binary segfaults after autoPatchelfHook adds RUNPATH
Date: Thu, 26 Nov 2026 02:42:30 +0000
Message-ID: <593403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593403
X-GitHub-Login: tbontb-iaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## System

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.64, NixOS, 26.05 (Yarara), 26.05.20261120.ab5c18f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `nixpkgs-unstable` rev `0bb8272318b4ca41bf0edc6224df3e3e3046b70d`, vscode 1.146
 - build tooling involved: `auto-patchelf` 0-unstable-2024-08-14, `patchelf` 0.15.2 (the version in that rev's stdenv)

## Symptom

Starting VS Code (`pkgs.unstable.vscode.fhs`) pops up a crash notice, and systemd-coredump records:
```
PID: ... (tgrep)   Signal: 11 (SEGV)
Command Line: /nix/store/...-vscode-1.146/lib/vscode/resources/app/node_modules/@github/copilot-sdk-linux-x64/tgrep/bin/linux-x64/tgrep count-files <dir>
Stack trace:
#0  ...tgrep + 0xaacb7d __memcpy_fwd
```
This is GitHub Copilot's code-search/statistics helper, so Copilot indexing silently degrades.

## Reproducer

Crash is independent of arguments, cwd and target directory — any invocation segfaults:
```
$ tgrep --version
Segmentation fault (core dumped)   # exit 139

$ tgrep count-files /tmp/emptydir
Segmentation fault (core dumped)   # exit 139
```
All copies of the binary inside the vscode output are affected (same md5):

 - `resources/app/node_modules/@github/copilot-sdk-linux-x64/tgrep/bin/linux-x64/tgrep`
 - `resources/app/extensions/copilot/node_modules/@github/copilot/tgrep/bin/linux-x64/tgrep`
 - `resources/app/extensions/copilot/node_modules/@github/copilot/sdk/tgrep/bin/linux-x64/tgrep`

## Same upstream binary works

The identical upstream release from npm (`@github/copilot-linux-x64@1.0.73`) runs fine:
```
$ tgrep count-files /tmp/emptydir
0 text files (0 binary skipped, 0 errors) in 5ms
```
| | upstream (npm) | after nixpkgs fixup |
|---|---|---|
| md5 | `729f9b1e…` | `599656da…` |
| size | 5876448 | 6206768 |
| `tgrep --version` | exit 0 | exit 139 |

## ELF evidence

`tgrep` is a static PIE: `ET_DYN`, **no `PT_INTERP`**, only `R_X86_64_RELATIVE` relocations, self-relocation performed by glibc's static-PIE startup.

Upstream:
```
LOAD     0x42acf0 0x42bcf0 ...
DYNAMIC  0x46f948 0x470948 ...      # inside the existing RW LOAD
TLS      0x42acf0 0x42bcf0 ...
```
After nixpkgs fixup, `PT_DYNAMIC`/`.rela.dyn` have been moved into a **newly appended `PT_LOAD`**, and a RUNPATH appeared:
```
LOAD     0x42acf0 0x42bcf0 ...
DYNAMIC  0x596000 0x476000 ...      # p_offset != p_vaddr
LOAD     0x596000 0x476000 ...      # appended segment
RUNPATH  /nix/store/...-webkitgtk-2.54.2+abi=4.1/lib
```
The RUNPATH value matches `vscode/generic.nix`'s `appendRunpaths`, i.e. `autoPatchelfHook`/patchelf was applied to this static binary.

## Crash site (verified)
```
$ gdb --args tgrep count-files /tmp/emptydir
Program received signal SIGSEGV
#0  memcpy ()
#1  __copy_tls ()
rsi 0x426638   # unrelocated, in-image address
rdx 0x28
```
Verified facts: the CPU faults inside `memcpy` called from `__copy_tls`, with the source pointer being a small in-image address (i.e. it was never rebased), so the static-PIE self-relocation pass did not produce a usable address for the TLS init image. The only difference between the working upstream file and the crashing file is the patchelf rewrite (identical inputs otherwise: md5 of the upstream release matches the pre-fixup binary).

Inferred mechanism (not verified against patchelf/glibc source): moving `PT_DYNAMIC`/`.rela.dyn` into an appended `PT_LOAD` whose `p_offset != p_vaddr` changes the layout that glibc's static-PIE startup derives its load bias from, so relocations are applied (or not) against the wrong base. patchelf 0.15.2 is fairly old; if later patchelf versions preserve the layout correctly, bumping might also fix it, but the robust fix is not to patch statically linked binaries at all.

`patchelf --remove-rpath` on a copy does not repair it (the layout is already rewritten), so the binary has to be left untouched.

Note that appending a RUNPATH to a binary without `PT_INTERP` has no effect at all: nothing will ever read `DT_RUNPATH`, so the patch only harms static binaries.

## Suggested fix

Preferred: make `auto-patchelf` skip pure static ELF objects (no `PT_INTERP`), since patching them cannot help and can break static-PIE self-relocation. Any per-file opt-out (`dontAutoPatchelfFiles`-like) would also do.

Immediate mitigation for `vscode`: exclude the `tgrep` binaries (and generally static PIE ELFs) from the rpath rewriting in `pkgs/applications/editors/vscode/generic.nix` (`appendRunpaths`, currently still present on master).

AI disclosure: this report was drafted with an AI coding assistant and reviewed by the reporter.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/593403
