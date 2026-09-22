From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rocmPackages.llvm.llvm (staging-next)
Date: Tue, 22 Sep 2026 01:45:25 +0000
Message-ID: <565696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565696
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

On `staging` run `nix-build . -A pkgs.pkgsRocm.rocmPackages.llvm.llvm`

### Can Hydra reproduce this build failure?

Yes: https://hydra.nixos.org/build/346731561

### Relevant log output
```console
applying patch /nix/store/ziwd6393qaw0pcn1w7izk900dbgv3hs9-backport-minimal-arm64e_x1-support.patch
patching file include/llvm/BinaryFormat/MachO.h
Hunk #1 succeeded at 1643 (offset -72 lines).
patching file include/llvm/TargetParser/Triple.h
Hunk #1 succeeded at 151 with fuzz 2 (offset -6 lines).
Hunk #2 succeeded at 1131 (offset -90 lines).
patching file include/llvm/TextAPI/Architecture.def
Hunk #1 succeeded at 37 (offset -2 lines).
patching file lib/BinaryFormat/MachO.cpp
Hunk #1 succeeded at 60 (offset -6 lines).
patching file lib/Object/MachOObjectFile.cpp
Hunk #1 succeeded at 2806 (offset -113 lines).
patching file lib/TargetParser/Triple.cpp
Hunk #1 FAILED at 191.
Hunk #2 FAILED at 612.
Hunk #3 succeeded at 823 (offset 84 lines).
2 out of 3 hunks FAILED -- saving rejects to file lib/TargetParser/Triple.cpp.rej
patching file test/tools/llvm-readobj/MachO/file-headers-arm64.test
patching file tools/llvm-objdump/MachODump.cpp
Hunk #1 succeeded at 2320 (offset -24 lines).
Hunk #2 succeeded at 8342 (offset -134 lines).
patching file tools/llvm-readobj/MachODumper.cpp
Hunk #1 succeeded at 170 with fuzz 2 (offset -20 lines).
patching file unittests/BinaryFormat/MachOTest.cpp
Hunk #2 succeeded at 108 with fuzz 2.
patching file test/MachO/arm64-x1.s
patching file test/tools/llvm-readobj/macho-arm64e_x1.test
error: build of '/nix/store/0d87rvl5fh5fl20p4fabd0nf439xazw8-llvm-22.0.0-rocm.drv' on 'ssh-ng://framework-builder' failed: Cannot build '/nix/store/0d87rvl5fh5fl20p4fabd0nf439xazw8-llvm-22.0.0-rocm.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9dybhl8a4qmm0r28cdmipry2qmhcmkaw-llvm-22.0.0-rocm-lib
         /nix/store/dr5l1v8sizkidfyikb5hxyi81gd05zl8-llvm-22.0.0-rocm-dev
         /nix/store/iiam6yf4kqfj6cq7415cnpcnd7y81v7r-llvm-22.0.0-rocm
         /nix/store/z2a2wbfarjlmyfjfsa84i0gq0nw8a5jy-llvm-22.0.0-rocm-python
       Last 25 log lines:
       > Hunk #1 succeeded at 1643 (offset -72 lines).
       > patching file include/llvm/TargetParser/Triple.h
       > Hunk #1 succeeded at 151 with fuzz 2 (offset -6 lines).
       > Hunk #2 succeeded at 1131 (offset -90 lines).
       > patching file include/llvm/TextAPI/Architecture.def
       > Hunk #1 succeeded at 37 (offset -2 lines).
       > patching file lib/BinaryFormat/MachO.cpp
       > Hunk #1 succeeded at 60 (offset -6 lines).
       > patching file lib/Object/MachOObjectFile.cpp
       > Hunk #1 succeeded at 2806 (offset -113 lines).
       > patching file lib/TargetParser/Triple.cpp
       > Hunk #1 FAILED at 191.
       > Hunk #2 FAILED at 612.
       > Hunk #3 succeeded at 823 (offset 84 lines).
       > 2 out of 3 hunks FAILED -- saving rejects to file lib/TargetParser/Triple.cpp.rej
       > patching file test/tools/llvm-readobj/MachO/file-headers-arm64.test
       > patching file tools/llvm-objdump/MachODump.cpp
       > Hunk #1 succeeded at 2320 (offset -24 lines).
       > Hunk #2 succeeded at 8342 (offset -134 lines).
       > patching file tools/llvm-readobj/MachODumper.cpp
       > Hunk #1 succeeded at 170 with fuzz 2 (offset -20 lines).
       > patching file unittests/BinaryFormat/MachOTest.cpp
       > Hunk #2 succeeded at 108 with fuzz 2.
       > patching file test/MachO/arm64-x1.s
       > patching file test/tools/llvm-readobj/macho-arm64e_x1.test
       For full logs, run:
         nix log /nix/store/0d87rvl5fh5fl20p4fabd0nf439xazw8-llvm-22.0.0-rocm.drv
error: Cannot build '/nix/store/0d87rvl5fh5fl20p4fabd0nf439xazw8-llvm-22.0.0-rocm.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9dybhl8a4qmm0r28cdmipry2qmhcmkaw-llvm-22.0.0-rocm-lib
         /nix/store/dr5l1v8sizkidfyikb5hxyi81gd05zl8-llvm-22.0.0-rocm-dev
         /nix/store/iiam6yf4kqfj6cq7415cnpcnd7y81v7r-llvm-22.0.0-rocm
         /nix/store/z2a2wbfarjlmyfjfsa84i0gq0nw8a5jy-llvm-22.0.0-rocm-python
```
### Additional context

Relevant PR introducing the failing patch https://github.com/NixOS/nixpkgs/pull/564039.
`llvm` does build but is 22.1.8 not 22.0.0 of the rocm fork
```
nix-build . -A pkgs.llvm_22
/nix/store/qj8brsjknmwfhiw1jqfjc112mkr77csw-llvm-22.1.8
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.5, NixOS, 26.11 (Zokor), 26.11.git.c7def046b9a8M`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(<user>): `"home-manager"`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/gk6xi32pyyyh79knk65jznnq4c4gskwx-nixos/nixos`

### Notify maintainers

@LunNova

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565696
