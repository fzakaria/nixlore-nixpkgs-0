From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: efitools
Date: Thu, 23 Apr 2026 21:48:28 +0000
Message-ID: <512925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512925
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
nix repl
nix-repl> :lf github:nixos/nixpkgs/695affe8533ccbddf1fdb671252107ef4914fa0e
nix-repl> :b outputs.legacyPackages.x86_64-linux.efitools
...
       > make[1]: Leaving directory '/build/source/lib'
       > gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -c HelloWorld.c -o HelloWorld.o
       > ld -nostdlib -shared -Bsymbolic /nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/lib//crt0-efi-x86_64.o -L /nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/lib/ -L /usr/lib -L /usr/lib64 -T elf_x86_64_efi.lds HelloWorld.o lib/lib-efi.a -o HelloWorld.so -lefi -lgnuefi /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/libgcc.a
       > # check we have no undefined symbols
       > nm -D HelloWorld.so | grep ' U ' && exit 1 || exit 0
       > objcopy -j .text -j .sdata -j .data -j .dynamic -j .dynsym \
       >            -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
       >      -j .reloc --target=efi-app-x86_64 HelloWorld.so HelloWorld.efi
       > objcopy: HelloWorld.so: file format not recognized
       > make: *** [Make.rules:55: HelloWorld.efi] Error 1
       > rm HelloWorld.o
       For full logs, run:
         nix log /nix/store/76j4hyqy0bmi5992wbxv7gyhblcqh46v-efitools-1.9.2.drv
[0 built (1 failed), 47.2 MiB DL]
nix-repl>
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326971536

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/19qizmg3xsr8x1gw7qsxh8gbbxvinh5z-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/w4vbi7zysl1gqfsk2fiml8677bkpxvf9-aarch64.patch
patching file Make.rules
applying patch /nix/store/n4wjycrr22fzjkz234sggrkvv4kpdga7-remove-redundant-bool.patch
patching file lib/asn1/typedefs.h
substituteStream() in derivation efitools-1.9.2: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'lib/console.c')
patching script interpreter paths in .
./xxdi.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/xc6nj52vhg4ndmyxw7c5q6iqm8jzrwdm-perl-5.42.0/bin/perl"
./mkusb.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/bash
make -C lib lib-efi.a
make[1]: Entering directory '/build/source/lib'
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -fno-toplevel-reorder -DBUILD_EFI -c simple_file.c -o simple_file.efi.o
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -fno-toplevel-reorder -DBUILD_EFI -c pecoff.c -o pecoff.efi.o
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -fno-toplevel-reorder -DBUILD_EFI -c guid.c -o guid.efi.o
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -fno-toplevel-reorder -DBUILD_EFI -c sha256.c -o sha256.efi.o
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -fno-toplevel-reorder -DBUILD_EFI -c console.c -o console.efi.o
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -fno-toplevel-reorder -DBUILD_EFI -c execute.c -o execute.efi.o
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -fno-toplevel-reorder -DBUILD_EFI -c configtable.c -o configtable.efi.o
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -fno-toplevel-reorder -DBUILD_EFI -c shell.c -o shell.efi.o
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -fno-toplevel-reorder -DBUILD_EFI -c security_policy.c -o security_policy.efi.o
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -fno-toplevel-reorder -DBUILD_EFI -c shim_protocol.c -o shim_protocol.efi.o
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -fno-toplevel-reorder -DBUILD_EFI -c pkcs7verify.c -o pkcs7verify.efi.o
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -c variables.c -o variables.o
ar rcv lib-efi.a simple_file.efi.o pecoff.efi.o guid.efi.o sha256.efi.o console.efi.o execute.efi.o configtable.efi.o shell.efi.o security_policy.efi.o shim_protocol.efi.o pkcs7verify.efi.o variables.o
a - simple_file.efi.o
a - pecoff.efi.o
a - guid.efi.o
a - sha256.efi.o
a - console.efi.o
a - execute.efi.o
a - configtable.efi.o
a - shell.efi.o
a - security_policy.efi.o
a - shim_protocol.efi.o
a - pkcs7verify.efi.o
a - variables.o
make[1]: Leaving directory '/build/source/lib'
gcc -I/build/source/include/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi/ -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//x86_64 -I/nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/include/efi//protocol -O2 -g  -fpic -Wall -fshort-wchar -fno-strict-aliasing -fno-merge-constants -fno-stack-protector -ffreestanding -fno-stack-check -DGNU_EFI_USE_MS_ABI -DEFI_FUNCTION_WRAPPER -mno-red-zone -DCONFIG_x86_64 -c HelloWorld.c -o HelloWorld.o
ld -nostdlib -shared -Bsymbolic /nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/lib//crt0-efi-x86_64.o -L /nix/store/11fhr4wrlx2qwh9b3q2a2x5inkannwkl-gnu-efi-4.0.2/lib/ -L /usr/lib -L /usr/lib64 -T elf_x86_64_efi.lds HelloWorld.o lib/lib-efi.a -o HelloWorld.so -lefi -lgnuefi /nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/libgcc.a
# check we have no undefined symbols
nm -D HelloWorld.so | grep ' U ' && exit 1 || exit 0
objcopy -j .text -j .sdata -j .data -j .dynamic -j .dynsym \
	   -j .rel -j .rela -j .rel.* -j .rela.* -j .rel* -j .rela* \
	   -j .reloc --target=efi-app-x86_64 HelloWorld.so HelloWorld.efi
objcopy: HelloWorld.so: file format not recognized
make: *** [Make.rules:55: HelloWorld.efi] Error 1
rm HelloWorld.o
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.22, NixOS, 26.05 (Yarara), 26.05.20260417.2d05ea5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/a3jxdd6bfr3il5zrj5y3zvcky23i273f-source`


### Notify maintainers

@grahamc 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512925
