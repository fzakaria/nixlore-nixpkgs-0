From: "lz37" <lz37@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kexec-tools
Date: Fri, 10 Oct 2025 12:47:28 +0000
Message-ID: <450670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450670
X-GitHub-Login: lz37
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
sudo nixos-rebuild boot --install-bootloader
[sudo] zerozawa 的密码：
warning: Git tree '/etc/nixos' is dirty
warning: error: unable to download 'https://github.com/nixos/nixpkgs/archive/674c2b09c59a220204350ced584cadaacee30038.tar.gz': SSL connect error (35) TLS connect error: error:0A000126:SSL routines::unexpected eof while reading; retrying in 260 ms
warning: error: unable to download 'https://github.com/nixos/nixpkgs/archive/674c2b09c59a220204350ced584cadaacee30038.tar.gz': SSL connect error (35) TLS connect error: error:0A000126:SSL routines::unexpected eof while reading; retrying in 564 ms
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error: Cannot build '/nix/store/2r9xv6fq8z79wfcg181avf10iacq0rld-kexec-tools-x86_64-unknown-linux-gnu-2.0.31.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/7d27iqwaj7zc6dxlb5dnm249iwwgnggx-kexec-tools-x86_64-unknown-linux-gnu-2.0.31
       Last 25 log lines:
       > x86_64-unknown-linux-gnu-clang  -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/entry32-16.o purgatory/arch/i386/entry32-16.S
       > x86_64-unknown-linux-gnu-clang  -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/entry32-16-debug.o purgatory/arch/i386/entry32-16-debug.S
       > x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/crashdump_backup.o purgatory/arch/i386/crashdump_backup.c
       > x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/console-x86.o purgatory/arch/i386/console-x86.c
       > x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/vga.o purgatory/arch/i386/vga.c
       > x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/pic.o purgatory/arch/i386/pic.c
       > mkdir -p purgatory
       > x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -O2  -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -o purgatory/sha256.o util_lib/sha256.c
       > x86_64-unknown-linux-gnu-clang   -O2 -Wall -o bin/bin-to-hex util/bin-to-hex.c
       > x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include -I./util_lib/include  -c -MD -o util_lib/compute_ip_checksum.o util_lib/compute_ip_checksum.c
       > x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include -I./util_lib/include  -c -MD -o util_lib/elf_info.o util_lib/elf_info.c
       > x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include -I./util_lib/include  -c -MD -o util_lib/sha256.o util_lib/sha256.c
       > x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/   -c -MD -o vmcore-dmesg/vmcore-dmesg.o vmcore-dmesg/vmcore-dmesg.c
       > x86_64-unknown-linux-gnu-clang -m32 -I./include -I./util_lib/include -Iinclude/  -DRELOC=0x10000  -c -MD -o kexec_test/kexec_test16.o kexec_test/kexec_test16.S
       > x86_64-unknown-linux-gnu-clang -m32 -I./include -I./util_lib/include -Iinclude/  -DRELOC=0x10000  -c -MD -o kexec_test/kexec_test.o kexec_test/kexec_test.S
       > mkdir -p     build/man/man8
       > cp kexec/kexec.8 build/man/man8/kexec.8
       > cp vmcore-dmesg/vmcore-dmesg.8 build/man/man8/vmcore-dmesg.8
       > mkdir -p build/lib/kexec-tools
       > x86_64-unknown-linux-gnu-ld -melf_i386 -e _start -Ttext 0x10000 -o build/lib/kexec-tools/kexec_test kexec_test/kexec_test16.o kexec_test/kexec_test.o
       > x86_64-unknown-linux-gnu-ld: error: section '.text' address (0x10000) is smaller than image base (0x400000); specify --image-base
       > x86_64-unknown-linux-gnu-ld: error: section '.interp' address (0x11e3d) is smaller than image base (0x400000); specify --image-base
       > x86_64-unknown-linux-gnu-ld: error: section '.bss' address (0x13000) is smaller than image base (0x400000); specify --image-base
       > make: *** [kexec_test/Makefile:38: build/lib/kexec-tools/kexec_test] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run:
         nix log /nix/store/2r9xv6fq8z79wfcg181avf10iacq0rld-kexec-tools-x86_64-unknown-linux-gnu-2.0.31.drv
```



### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ar3rxz6p5s6yfxb9m4rxrcw1zp28q2n7-kexec-tools-2.0.31.tar.xz
source root is kexec-tools-2.0.31
setting SOURCE_DATE_EPOCH to timestamp 1745313115 of file "kexec-tools-2.0.31/kexec-tools.spec"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/ymnrb3akkcydn0d8xlf2534bxhjwgc5m-?id=daa29443819d3045338792b5ba950ed90e79d7a5
patching file kexec/zstd.c
applying patch /nix/store/7b0crvdsg22gdxpwvgaj5npwnr1n58h5-fix-purgatory-llvm-libunwind.patch
patching file purgatory/Makefile
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/sh"
configure flags: --prefix=/nix/store/7d27iqwaj7zc6dxlb5dnm249iwwgnggx-kexec-tools-x86_64-unknown-linux-gnu-2.0.31 BUILD_CC=cc --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-gnu
checking for x86_64-unknown-linux-gnu-gcc... x86_64-unknown-linux-gnu-clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether x86_64-unknown-linux-gnu-clang accepts -g... yes
checking for x86_64-unknown-linux-gnu-clang option to enable C11 features... none needed
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking target system type... x86_64-unknown-linux-gnu
checking how to run the C preprocessor... x86_64-unknown-linux-gnu-clang -E
checking for x86_64-unknown-linux-gnu-ld... x86_64-unknown-linux-gnu-ld
checking for x86_64-unknown-linux-gnu-as... no
checking for as... as
checking for x86_64-unknown-linux-gnu-objcopy... x86_64-unknown-linux-gnu-objcopy
checking for x86_64-unknown-linux-gnu-ar... x86_64-unknown-linux-gnu-ar
checking for x86_64-unknown-linux-gnu-strip... x86_64-unknown-linux-gnu-strip
checking whether x86_64-unknown-linux-gnu-clang accepts -fno-zero-initialized-in-bss... Yes
checking for a BSD-compatible install... /nix/store/00bc157nm93q5fjz551fwk60ihlbilvj-coreutils-9.7/bin/install -c
checking for chmod... chmod
checking for mkdir... mkdir
checking for rm... rm
checking for cp... cp
checking for ln... ln
checking for tar... tar
checking for rpmbuild... no
checking for sed... sed
checking for find... find
checking for xargs... xargs
checking for dirname... dirname
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for zlib.h... yes
checking for inflateInit_ in -lz... yes
checking for lzma.h... no
checking for zstd.h... yes
checking for ZSTD_decompress in -lzstd... yes
checking for xenctrl.h... no
checking for memfd_create... yes
configure: creating ./config.status
config.status: creating Makefile
config.status: creating include/config.h
config.status: include/config.h is unchanged
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/kexec.o kexec/kexec.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/ifdown.o kexec/ifdown.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/kexec-elf.o kexec/kexec-elf.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/kexec-elf-exec.o kexec/kexec-elf-exec.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/kexec-elf-core.o kexec/kexec-elf-core.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/kexec-elf-rel.o kexec/kexec-elf-rel.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/kexec-elf-boot.o kexec/kexec-elf-boot.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/kexec-pe-zboot.o kexec/kexec-pe-zboot.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/kexec-uki.o kexec/kexec-uki.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/kexec-iomem.o kexec/kexec-iomem.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/firmware_memmap.o kexec/firmware_memmap.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/crashdump.o kexec/crashdump.c
[1mkexec/kexec-pe-zboot.c:112:4: [0m[0;1;35mwarning: [0m[1mignoring return value of function declared with 'warn_unused_result' attribute [-Wunused-result][0m
  112 |                         ftruncate(fd, [0;32m0[0m);[0m
      | [0;1;32m                        ^~~~~~~~~ ~~~~~
[0mx86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/crashdump-xen.o kexec/crashdump-xen.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/phys_arch.o kexec/phys_arch.c
1 warning generated.
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/lzma.o kexec/lzma.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/zlib.o kexec/zlib.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/zstd.o kexec/zstd.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/kexec-xen.o kexec/kexec-xen.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/symbols.o kexec/symbols.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/proc_iomem.o kexec/proc_iomem.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/virt_to_phys.o kexec/virt_to_phys.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/phys_to_virt.o kexec/phys_to_virt.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/add_segment.o kexec/add_segment.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/add_buffer.o kexec/add_buffer.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch_reuse_initrd.o kexec/arch_reuse_initrd.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/i386/kexec-elf-x86.o kexec/arch/i386/kexec-elf-x86.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/i386/kexec-bzImage.o kexec/arch/i386/kexec-bzImage.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/i386/kexec-multiboot-x86.o kexec/arch/i386/kexec-multiboot-x86.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/i386/kexec-mb2-x86.o kexec/arch/i386/kexec-mb2-x86.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/i386/kexec-beoboot-x86.o kexec/arch/i386/kexec-beoboot-x86.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/i386/kexec-nbi.o kexec/arch/i386/kexec-nbi.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/i386/x86-linux-setup.o kexec/arch/i386/x86-linux-setup.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/i386/kexec-x86-common.o kexec/arch/i386/kexec-x86-common.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/i386/crashdump-x86.o kexec/arch/i386/crashdump-x86.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/x86_64/kexec-x86_64.o kexec/arch/x86_64/kexec-x86_64.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/x86_64/kexec-elf-x86_64.o kexec/arch/x86_64/kexec-elf-x86_64.c
[1mkexec/arch/i386/kexec-x86-common.c:320:3: [0m[0;1;35mwarning: [0m[1mignoring return value of function declared with 'warn_unused_result' attribute [-Wunused-result][0m
  320 |                 fgets( buf, [0;32m512[0m, fp );[0m
      | [0;1;32m                ^~~~~  ~~~~~~~~~~~~
[0mx86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/x86_64/kexec-elf-rel-x86_64.o kexec/arch/x86_64/kexec-elf-rel-x86_64.c
[1mkexec/arch/i386/x86-linux-setup.c:110:3: [0m[0;1;35mwarning: [0m[1mmisleading indentation; statement is not part of the previous 'if' [-Wmisleading-indentation][0m
  110 |                 real_mode->cl_magic = CL_MAGIC_VALUE;[0m
      | [0;1;32m                ^
[0m[1mkexec/arch/i386/x86-linux-setup.c:104:2: [0m[0;1;36mnote: [0mprevious statement is here[0m
  104 |         [0;34mif[0m (real_mode->protocol_version >= [0;32m0x020c[0m &&[0m
      | [0;1;32m        ^
[0m[1mkexec/arch/i386/x86-linux-setup.c:361:7: [0m[0;1;35mwarning: [0m[1mtaking address of packed member 'legacy_max_cylinder' of class or structure 'edd_info' may result in an unaligned pointer value [-Waddress-of-packed-member][0m
  361 |                                         &edd_info->legacy_max_cylinder) != [0;32m1[0m) {[0m
      | [0;1;32m                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1mkexec/arch/i386/kexec-mb2-x86.c:562:7: [0m[0;1;35mwarning: [0m[1mvariable 'i' set but not used [-Wunused-but-set-variable][0m
  562 |                 [0;34mint[0m i = [0;32m0[0m;[0m
      | [0;1;32m                    ^
[0m[1mkexec/arch/i386/x86-linux-setup.c:513:2: [0m[0;1;35mwarning: [0m[1mignoring return value of function declared with 'warn_unused_result' attribute [-Wunused-result][0m
  513 |         read(data_file, buf, size);[0m
      | [0;1;32m        ^~~~ ~~~~~~~~~~~~~~~~~~~~
[0m[1mkexec/arch/i386/crashdump-x86.c:728:7: [0m[0;1;35mwarning: [0m[1mvariable 'vaddr' is used uninitialized whenever 'if' condition is false [-Wsometimes-uninitialized][0m
  728 |                 [0;34mif[0m (fgets(line, [0;34msizeof[0m(line), fp) != [0;32m0[0m) {[0m
      | [0;1;32m                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1mkexec/arch/i386/crashdump-x86.c:735:19: [0m[0;1;36mnote: [0muninitialized use occurs here[0m
  735 |                 *addr = x86__pa(vaddr + (cpu * MAX_NOTE_BYTES));[0m
      | [0;1;32m                                ^~~~~
[0m[1mkexec/arch/i386/crashdump-x86.c:728:3: [0m[0;1;36mnote: [0mremove the 'if' if its condition is always true[0m
  728 |                 [0;34mif[0m (fgets(line, [0;34msizeof[0m(line), fp) != [0;32m0[0m) {[0m
      | [0;1;32m                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[1mkexec/arch/i386/crashdump-x86.c:723:21: [0m[0;1;36mnote: [0minitialize the variable 'vaddr' to silence this warning[0m
  723 |         [0;34munsigned[0m [0;34mlong[0m vaddr;[0m
      | [0;1;32m                           ^
[0m      | [0;32m                            = 0
[0m1 warning generated.
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include  -c -MD -o kexec/arch/x86_64/kexec-bzImage64.o kexec/arch/x86_64/kexec-bzImage64.c
x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/purgatory.o purgatory/purgatory.c
1 warning generated.
x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/printf.o purgatory/printf.c
x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/string.o purgatory/string.c
3 warnings generated.
x86_64-unknown-linux-gnu-clang  -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/x86_64/entry64-32.o purgatory/arch/x86_64/entry64-32.S
x86_64-unknown-linux-gnu-clang  -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/x86_64/entry64.o purgatory/arch/x86_64/entry64.S
x86_64-unknown-linux-gnu-clang  -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/x86_64/setup-x86_64.o purgatory/arch/x86_64/setup-x86_64.S
1 warning generated.
x86_64-unknown-linux-gnu-clang  -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/x86_64/stack.o purgatory/arch/x86_64/stack.S
x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/x86_64/purgatory-x86_64.o purgatory/arch/x86_64/purgatory-x86_64.c
x86_64-unknown-linux-gnu-clang  -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/entry32-16.o purgatory/arch/i386/entry32-16.S
x86_64-unknown-linux-gnu-clang  -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/entry32-16-debug.o purgatory/arch/i386/entry32-16-debug.S
x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/crashdump_backup.o purgatory/arch/i386/crashdump_backup.c
x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/console-x86.o purgatory/arch/i386/console-x86.c
x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/vga.o purgatory/arch/i386/vga.c
x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -MD -o purgatory/arch/i386/pic.o purgatory/arch/i386/pic.c
mkdir -p purgatory
x86_64-unknown-linux-gnu-clang -fno-zero-initialized-in-bss -mcmodel=large -Os -fno-builtin -ffreestanding -fno-zero-initialized-in-bss -fno-PIC -fno-PIE -fno-stack-protector -fno-tree-vectorize -O2  -mcmodel=large -I./purgatory/include -I./purgatory/arch/x86_64/include -I./util_lib/include -I./include -Iinclude -I/nix/store/7pvsh72xppk8wsvv4k9dpjl8nw6zz4jz-x86_64-unknown-linux-gnu-clang-wrapper-21.1.1/resource-root/include  -c -o purgatory/sha256.o util_lib/sha256.c
x86_64-unknown-linux-gnu-clang   -O2 -Wall -o bin/bin-to-hex util/bin-to-hex.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include -I./util_lib/include  -c -MD -o util_lib/compute_ip_checksum.o util_lib/compute_ip_checksum.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include -I./util_lib/include  -c -MD -o util_lib/elf_info.o util_lib/elf_info.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/  -I./kexec/arch/x86_64/include -I./util_lib/include  -c -MD -o util_lib/sha256.o util_lib/sha256.c
x86_64-unknown-linux-gnu-clang -g -O2 -fno-strict-aliasing -Wall -Wstrict-prototypes -I./include -I./util_lib/include -Iinclude/   -c -MD -o vmcore-dmesg/vmcore-dmesg.o vmcore-dmesg/vmcore-dmesg.c
x86_64-unknown-linux-gnu-clang -m32 -I./include -I./util_lib/include -Iinclude/  -DRELOC=0x10000  -c -MD -o kexec_test/kexec_test16.o kexec_test/kexec_test16.S
x86_64-unknown-linux-gnu-clang -m32 -I./include -I./util_lib/include -Iinclude/  -DRELOC=0x10000  -c -MD -o kexec_test/kexec_test.o kexec_test/kexec_test.S
mkdir -p     build/man/man8
cp kexec/kexec.8 build/man/man8/kexec.8
cp vmcore-dmesg/vmcore-dmesg.8 build/man/man8/vmcore-dmesg.8
mkdir -p build/lib/kexec-tools
x86_64-unknown-linux-gnu-ld -melf_i386 -e _start -Ttext 0x10000 -o build/lib/kexec-tools/kexec_test kexec_test/kexec_test16.o kexec_test/kexec_test.o
x86_64-unknown-linux-gnu-ld: [0;31merror: [0msection '.text' address (0x10000) is smaller than image base (0x400000); specify --image-base
x86_64-unknown-linux-gnu-ld: [0;31merror: [0msection '.interp' address (0x11e3d) is smaller than image base (0x400000); specify --image-base
x86_64-unknown-linux-gnu-ld: [0;31merror: [0msection '.bss' address (0x13000) is smaller than image base (0x400000); specify --image-base
make: *** [kexec_test/Makefile:38: build/lib/kexec-tools/kexec_test] Error 1
make: *** Waiting for unfinished jobs....
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-cachyos, NixOS, 25.11 (Xantusia), 25.11.20251006.8913c16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/pjb949sp1v88kps52d0bkvq00phmdzsz-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450670
