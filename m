From: "DanielTallon" <DanielTallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.nvidia_x11: nvidia-smi segfaults on start since patchelf 0.19.2
Date: Tue, 20 Oct 2026 13:45:17 +0000
Message-ID: <576412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576412
X-GitHub-Login: DanielTallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since the nixos-unstable update that moved patchelf from 0.15.2 to 0.19.2, `nvidia-smi` from `nvidia-x11` segfaults immediately on every invocation, before any library is loaded. The driver itself is unaffected (kernel module loads, desktop/GPU work); only the patched `bin/` executables are broken.

This looks like the upstream patchelf bug NixOS/patchelf#674: running `--interpreter` and `--set-rpath` in **one** patchelf invocation produces a broken binary. The nvidia-x11 builder does exactly that for `nvidia-smi`, `nvidia-cuda-mps-*`, `nvidia-debugdump` and `nvidia-powerd`:

https://github.com/NixOS/nixpkgs/blob/09063bd1f2b36fd9fd793c36dfade7bd40a93dfc/pkgs/os-specific/linux/nvidia-x11/builder.sh#L203-L204
```sh
patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
    --set-rpath $out/lib:$libPath $bin/bin/$i
```
In the resulting ELF the read-only `LOAD` segment overlaps the writable one and `.dynamic` ends up mapped read-only, so `ld.so` crashes with `SEGV_ACCERR` in `dl_main` (presumably when it writes `DT_DEBUG`).

Program headers of the old (working) and new (broken) build of the same driver:
```
old (patchelf 0.15.2)
  LOAD     0x000000 0x3ff000 ... 0x001000 RW
  DYNAMIC  0x000318 0x3ff318 ... 0x0001f0 RW
  LOAD     0x001000 0x400000 ... 0x003418 R
  Segment 03: .dynamic                                    <- inside the RW LOAD

new (patchelf 0.19.2)
  LOAD     0x000000 0x3ff000 ... 0x002670 RW              <- covers up to 0x401670
  LOAD     0x0012c4 0x4002c4 ... 0x003154 R               <- starts at 0x4002c4, overlaps
  DYNAMIC  0x002480 0x401480 ... 0x0001f0 RW
  Segment 06: .dynstr .dynamic .gnu.version ... .rela.plt <- .dynamic inside the R LOAD
```
Things ruled out:
- **glibc** (2.44-25 -> 2.44-57 changed in the same update): the old binary runs fine with the new `ld.so`, and the new binary crashes with the old `ld.so`.
- **Libraries**: `LD_DEBUG=libs` prints nothing before the crash, so no library has been loaded yet; forcing the previous openssl also still crashes.
- **Driver version**: unchanged (615.78.08) between the working and broken builds.

### Steps to reproduce

1. On nixos-unstable (09063bd) with `hardware.nvidia` enabled (proprietary driver 615.78.08, RTX 4070 SUPER), run `nvidia-smi`.
2. It segfaults (exit 139).

Standalone reproducer, re-patching the unmodified binary nixpkgs ships in `origBin/` with patchelf 0.19.2 from nixpkgs:
```sh
BIN=$(dirname $(dirname $(readlink -f $(command -v nvidia-smi))))   # nvidia-x11-*-bin output
RP=$(patchelf --print-rpath $BIN/bin/nvidia-smi)
INT=$(patchelf --print-interpreter $BIN/bin/nvidia-smi)

# single invocation, as builder.sh does
cp $BIN/origBin/nvidia-smi single && chmod +w single
patchelf --interpreter $INT --set-rpath "$RP" single
cmp single $BIN/bin/nvidia-smi && echo identical   # -> identical to the nixpkgs binary
./single -L                                        # -> Segmentation fault (exit 139)

# two invocations, rpath first
cp $BIN/origBin/nvidia-smi split && chmod +w split
patchelf --set-rpath "$RP" split
patchelf --interpreter $INT split
./split -L                                         # -> GPU 0: NVIDIA GeForce RTX 4070 SUPER ... (exit 0)
```
### Minimal reproducer
```nix
Re-patching the unmodified binary nixpkgs ships in `origBin/`, with patchelf 0.19.2 from nixpkgs:


BIN=$(dirname $(dirname $(readlink -f $(command -v nvidia-smi))))   # nvidia-x11-*-bin output
RP=$(patchelf --print-rpath $BIN/bin/nvidia-smi)
INT=$(patchelf --print-interpreter $BIN/bin/nvidia-smi)

# single invocation, as builder.sh does
cp $BIN/origBin/nvidia-smi single && chmod +w single
patchelf --interpreter $INT --set-rpath "$RP" single
cmp single $BIN/bin/nvidia-smi && echo identical   # -> identical to the nixpkgs binary
./single -L                                        # -> Segmentation fault (exit 139)

# two invocations, rpath first
cp $BIN/origBin/nvidia-smi split && chmod +w split
patchelf --set-rpath "$RP" split
patchelf --interpreter $INT split
./split -L                                         # -> GPU 0: NVIDIA GeForce RTX 4070 SUPER ... (exit 0)
```
### Expected behaviour

`nvidia-smi` runs, as it did with the previous build of the same driver (patched with patchelf 0.15.2).

### Screenshots

_No response_

### Relevant log output
```console
$ nvidia-smi
Segmentation fault (core dumped)

systemd-coredump stack trace:
#0  dl_main (/nix/store/...-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x25a74)
#1  _dl_sysdep_start
#2  _dl_start
#3  _start
Signal: 11 (SEGV) si_code: SEGV_ACCERR
```
### Additional context

- Any systemd unit that calls `nvidia-smi` (e.g. one running `nvidia-smi -pm 1` at boot) now fails on every boot and every `nixos-rebuild switch`.
- Upstream patchelf bug: https://github.com/NixOS/patchelf/issues/674 (another NixOS user confirms it with driver 595.104.02 on an RTX 3080).
- Possible fix in nixpkgs until patchelf is fixed: split the call in `builder.sh` into `patchelf --set-rpath ...` followed by a separate `patchelf --interpreter ...`.

AI disclosure (per the Nixpkgs automation/AI policy): the investigation and this write-up were done with Claude Code (Claude Opus 5.5). I ran the reproducer from "Steps to reproduce" on my machine and reviewed the report before submitting.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.2.11-zen1, NixOS, 26.11 (Zokor), 26.11.20261017.09063bd`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.9`
- nixpkgs: nixos-unstable at `09063bd1f2b36fd9fd793c36dfade7bd40a93dfc`
- NVIDIA driver: 615.78.08 (proprietary, `hardware.nvidia.open = false`)
- patchelf: 0.19.2 (previously 0.15.2)

### Notify maintainers

@Kiskae
@edwtjo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576412
