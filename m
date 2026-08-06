From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rPackages.ps, rPackages.processx, rPackages.data_table (compiler reference check regression)
Date: Thu, 06 Aug 2026 15:22:03 +0000
Message-ID: <549906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549906
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Nixpkgs version

- Unstable (26.11)

## Steps to reproduce

1. Use nixpkgs-unstable at or after commit 21020ff8377e (`rPackages: strip dynamic libraries`, #542871), e.g. `26.11pre1048607.b7c2ada94fe9`
2. Run `nix-build '<nixpkgs>' -A rPackages.ps` (same for `rPackages.processx` and `rPackages.data_table`)
3. The build completes, but the new `outputChecks.out.disallowedReferences = [ stdenv.cc stdenv.cc.cc ]` check fails

Cause: #542871 strips debug info only from `library/${pname}/libs`, but:

- `ps` and `processx` install additional compiled executables under `library/${pname}/bin` (`px`, `supervisor`). These are never stripped, so their DWARF debug info retains paths into `gcc`'s internal include directories.
- `data.table` installs a development helper file `library/data.table/cc` that records the literal compiler command used at build time (`CC=/nix/store/...-gcc-wrapper-15.3.0/bin/cc`).

Any package depending on these fails too (`callr`, `pkgload`, `languageserver`, `reprex`, `dtplyr`, `tidyverse`, `vscode-extensions.reditorsupport.r`, ...).

Verified fixes (tested locally, all three packages and their dependents build):

- `ps`/`processx`: extend `stripDebugList` with `library/${pname}/bin` — or change the default in `generic-builder.nix` to `library/${attrs.pname}` so all ELF files are covered
- `data_table`: neutralize the recorded compiler path, e.g. `sed -i 's|^CC=.*|CC=cc|' $out/library/data.table/cc` in `postFixup`

## Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

## Link to Hydra build job

https://hydra.nixos.org/job/nixpkgs/trunk/rPackages.ps.x86_64-linux (no successful build since the change; output absent from cache.nixos.org)

## Relevant log output
```
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/bia0c3vkasj2czyqcpw77340xaxb36l3-r-ps-1.9.3
shrinking /nix/store/bia0c3vkasj2czyqcpw77340xaxb36l3-r-ps-1.9.3/library/ps/bin/px
shrinking /nix/store/bia0c3vkasj2czyqcpw77340xaxb36l3-r-ps-1.9.3/library/ps/libs/ps.so
checking for references to /build/ in /nix/store/bia0c3vkasj2czyqcpw77340xaxb36l3-r-ps-1.9.3...
patching script interpreter paths in /nix/store/bia0c3vkasj2czyqcpw77340xaxb36l3-r-ps-1.9.3
stripping (with command strip and flags -S -p) in  /nix/store/bia0c3vkasj2czyqcpw77340xaxb36l3-r-ps-1.9.3/library/ps/libs
error: output '/nix/store/bia0c3vkasj2czyqcpw77340xaxb36l3-r-ps-1.9.3' is not allowed to refer to the following paths:
         /nix/store/qrn789mrv652j7f5bcjp367npzpcyvdi-gcc-15.3.0
```
data.table variant:
```
error: output '/nix/store/7mylv00fsdgs463crgw80zwhz78y2cw0-r-data.table-1.18.4' is not allowed to refer to the following paths:
         /nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0
```
The retained reference locations:
```
$ grep -rl qrn789mrv652j7f5bcjp367npzpcyvdi /nix/store/...-r-ps-1.9.3/
/nix/store/...-r-ps-1.9.3/library/ps/bin/px          # unstripped debug info

$ cat /nix/store/...-r-data.table-1.18.4/library/data.table/cc
CC=/nix/store/l5qkpzsr4gxvksh45b3nhxbkyr5cviar-gcc-wrapper-15.3.0/bin/cc
CFLAGS=-g -O2
```
## Additional context

Introduced by #542871. `stripDebugList = [ "library/${attrs.pname}/libs" ]` assumes all compiled artifacts live in `libs/`, which does not hold for packages installing executables in `bin/`, and stripping cannot help with `data.table`'s plain-text `cc` file.

## System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.42, NixOS, 26.11 (Zokor), 26.11pre1047536.e72e4f299401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/4f27k7am4lvgbqkrjylrmdkvhfhj8s03-nixos/nixos`
```
## Notify maintainers

@aduh95 @jbedo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549906
