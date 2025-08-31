From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxManualConfig
Date: Sun, 31 Aug 2025 13:20:48 +0000
Message-ID: <438900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438900
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

my configuration is like this:
```nix
let
  majorv = "6";
  minorv = "16";
  msha256 = "sha256-Gkvi/mtSRqpKyJh6ikrzTEKo3X0ItGq0hRa8wb77zYM=";
  pversion = "4";
  psha256 = "sha256-GexJrSxTXYPenO/buopSI+OLe/lXkEibZbO2sLcQLIk=";
  mversion = "${majorv}.${minorv}";
in linuxManualConfig {
  inherit lib;
  version = "${mversion}.${pversion}";
  configfile = kernelConfig;
  allowImportFromDerivation = true;
  src = fetchurl {
    url = "https://mirrors.tuna.tsinghua.edu.cn/kernel/v${majorv}.x/linux-${mversion}.tar.xz";
    sha256 = msha256;
  };
  stdenv = (overrideCC llvmPackages_latest.stdenv (ccacheWrapper.override { cc = llvmPackages_latest.clangUseLLVM; }));
  kernelPatches = [
    rec {
      name = "mainline";
      patch = fetchurl {
        name = "linux-${name}-${version}.patch";
        url = "https://cdn.kernel.org/pub/linux/kernel/v${majorv}.x/patch-${version}.xz";
        sha256 = psha256;
        postFetch = ''
          mv $out $out.xz
          xz -d $out.xz
        '';
      };
    }
  ];
  extraMakeFlags = [
    "LLVM=1"
    "LLVM_IAS=1"
  ];
}
```
and got some errors like this for some files:
```
clang: error: no such include directory: '/nix/store/p4j8fyr0z2bvhag381jk7vyiky6i5rqd-clang-20.1.8-lib/lib/clang/4/include' [-Werror,-Wmissing-include-dirs]
```
while not using ccache like this:
```
  stdenv = (overrideCC llvmPackages_latest.stdenv ( llvmPackages_latest.clangUseLLVM));
```
there's nothing wrong when building the kernel.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6fr8dalasgpy0bpykhjq2b9q65lb4j8y-linux-6.16.tar.xz
source root is linux-6.16
setting SOURCE_DATE_EPOCH to timestamp 1753651598 of file "linux-6.16/virt/lib/irqbypass.c"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/cdvi8g1j7k9bg9x3msgs6fwdn5s6c46i-linux-mainline-6.16.4.patch
patching file .gitignore
patching file Documentation/admin-guide/kernel-parameters.txt
patching file Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
patching file Documentation/devicetree/bindings/display/sprd/sprd,sharkl3-dpu.yaml
...
patching script interpreter paths in arch/arm64/boot/install.sh
arch/arm64/boot/install.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/sh"
patching script interpreter paths in arch/arm/boot/install.sh
arch/arm/boot/install.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
manual-config configurePhase buildRoot=/build/linux-6.16/build pwd=/build/linux-6.16
'/build/linux-6.16/build/.config' -> '/nix/store/f64vwp0gp77bm65qsk1wnbmy6mgcix14-kconfig'
make[1]: Entering directory '/build/linux-6.16/build'
  GEN     Makefile
  HOSTCC  scripts/basic/fixdep
  HOSTCC  scripts/kconfig/conf.o
  HOSTCC  scripts/kconfig/confdata.o
  HOSTCC  scripts/kconfig/expr.o
  LEX     scripts/kconfig/lexer.lex.c
  YACC    scripts/kconfig/parser.tab.[ch]
  HOSTCC  scripts/kconfig/lexer.lex.o
  HOSTCC  scripts/kconfig/menu.o
  HOSTCC  scripts/kconfig/parser.tab.o
  HOSTCC  scripts/kconfig/preprocess.o
  HOSTCC  scripts/kconfig/symbol.o
  HOSTCC  scripts/kconfig/util.o
  HOSTLD  scripts/kconfig/conf
*
* Restart config...
*
*
* Binary Emulations
*
IA32 Emulation (IA32_EMULATION) [Y/n/?] y
  IA32 emulation disabled by default (IA32_EMULATION_DEFAULT_DISABLED) [N/y/?] n
x32 ABI for 64-bit mode (X86_X32_ABI) [N/y/?] (NEW) 
Error in reading or end of file.

#
# configuration written to .config
#
make[1]: Leaving directory '/build/linux-6.16/build'
make[1]: Entering directory '/build/linux-6.16/build'
  UPD     arch/x86/include/generated/asm/cpufeaturemasks.h
  GEN     arch/x86/include/generated/asm/orc_hash.h
  GEN     Makefile
  SYSHDR  arch/x86/include/generated/uapi/asm/unistd_32.h
  SYSHDR  arch/x86/include/generated/uapi/asm/unistd_64.h
  SYSHDR  arch/x86/include/generated/uapi/asm/unistd_x32.h
  SYSTBL  arch/x86/include/generated/asm/syscalls_32.h
  SYSHDR  arch/x86/include/generated/asm/unistd_32_ia32.h
  SYSHDR  arch/x86/include/generated/asm/unistd_64_x32.h
  SYSTBL  arch/x86/include/generated/asm/syscalls_64.h
  HOSTCC  arch/x86/tools/relocs_32.o
  HOSTCC  arch/x86/tools/relocs_64.o
  HOSTCC  arch/x86/tools/relocs_common.o
  HOSTLD  arch/x86/tools/relocs
  HOSTCC  scripts/kallsyms
  HOSTCC  scripts/sorttable
  HOSTCC  scripts/asn1_compiler
  UPD     include/config/kernel.release
  WRAP    arch/x86/include/generated/uapi/asm/bpf_perf_event.h
  WRAP    arch/x86/include/generated/uapi/asm/errno.h
  WRAP    arch/x86/include/generated/uapi/asm/fcntl.h
  WRAP    arch/x86/include/generated/uapi/asm/ioctl.h
  WRAP    arch/x86/include/generated/uapi/asm/ioctls.h
  WRAP    arch/x86/include/generated/uapi/asm/ipcbuf.h
  WRAP    arch/x86/include/generated/uapi/asm/param.h
  WRAP    arch/x86/include/generated/uapi/asm/poll.h
  WRAP    arch/x86/include/generated/uapi/asm/resource.h
  WRAP    arch/x86/include/generated/uapi/asm/socket.h
  WRAP    arch/x86/include/generated/uapi/asm/sockios.h
  WRAP    arch/x86/include/generated/uapi/asm/termbits.h
  WRAP    arch/x86/include/generated/uapi/asm/termios.h
  WRAP    arch/x86/include/generated/uapi/asm/types.h
  WRAP    arch/x86/include/generated/asm/early_ioremap.h
  WRAP    arch/x86/include/generated/asm/fprobe.h
  WRAP    arch/x86/include/generated/asm/mcs_spinlock.h
  WRAP    arch/x86/include/generated/asm/mmzone.h
  WRAP    arch/x86/include/generated/asm/irq_regs.h
  WRAP    arch/x86/include/generated/asm/kmap_size.h
  WRAP    arch/x86/include/generated/asm/local64.h
  WRAP    arch/x86/include/generated/asm/mmiowb.h
  WRAP    arch/x86/include/generated/asm/module.lds.h
  WRAP    arch/x86/include/generated/asm/rwonce.h
  UPD     include/generated/uapi/linux/version.h
  UPD     include/generated/utsrelease.h
  UPD     include/generated/compile.h
  CC      scripts/mod/empty.o
  HOSTCC  scripts/mod/mk_elfconfig
  MKELF   scripts/mod/elfconfig.h
  HOSTCC  scripts/mod/modpost.o
  CC      scripts/mod/devicetable-offsets.s
  UPD     scripts/mod/devicetable-offsets.h
  HOSTCC  scripts/mod/file2alias.o
  HOSTCC  scripts/mod/sumversion.o
  HOSTCC  scripts/mod/symsearch.o
  HOSTLD  scripts/mod/modpost
  UPD     include/generated/timeconst.h
  CC      kernel/bounds.s
  UPD     include/generated/bounds.h
  CC      arch/x86/kernel/asm-offsets.s
  UPD     include/generated/asm-offsets.h
  CALL    ../scripts/checksyscalls.sh
  CHKSHA1 ../include/linux/atomic/atomic-arch-fallback.h
  CHKSHA1 ../include/linux/atomic/atomic-instrumented.h
  CHKSHA1 ../include/linux/atomic/atomic-long.h
  DESCEND objtool
  CC      /build/linux-6.16/build/tools/objtool/libsubcmd/exec-cmd.o
  CC      /build/linux-6.16/build/tools/objtool/libsubcmd/help.o
  CC      /build/linux-6.16/build/tools/objtool/libsubcmd/pager.o
  CC      /build/linux-6.16/build/tools/objtool/libsubcmd/parse-options.o
  CC      /build/linux-6.16/build/tools/objtool/libsubcmd/run-command.o
  CC      /build/linux-6.16/build/tools/objtool/libsubcmd/sigchain.o
  CC      /build/linux-6.16/build/tools/objtool/libsubcmd/subcmd-config.o
  LD      /build/linux-6.16/build/tools/objtool/libsubcmd/libsubcmd-in.o
  AR      /build/linux-6.16/build/tools/objtool/libsubcmd/libsubcmd.a
  INSTALL /build/linux-6.16/build/tools/objtool/libsubcmd/include/subcmd/exec-cmd.h
  INSTALL /build/linux-6.16/build/tools/objtool/libsubcmd/include/subcmd/help.h
  INSTALL /build/linux-6.16/build/tools/objtool/libsubcmd/include/subcmd/pager.h
  INSTALL /build/linux-6.16/build/tools/objtool/libsubcmd/include/subcmd/parse-options.h
  INSTALL /build/linux-6.16/build/tools/objtool/libsubcmd/include/subcmd/run-command.h
  INSTALL libsubcmd_headers
  MKDIR   /build/linux-6.16/build/tools/objtool/arch/x86/
  CC      /build/linux-6.16/build/tools/objtool/arch/x86/special.o
  MKDIR   /build/linux-6.16/build/tools/objtool/arch/x86/lib/
  GEN     /build/linux-6.16/build/tools/objtool/arch/x86/lib/inat-tables.c
  CC      /build/linux-6.16/build/tools/objtool/arch/x86/decode.o
  CC      /build/linux-6.16/build/tools/objtool/arch/x86/orc.o
  LD      /build/linux-6.16/build/tools/objtool/arch/x86/objtool-in.o
  CC      /build/linux-6.16/build/tools/objtool/weak.o
  CC      /build/linux-6.16/build/tools/objtool/check.o
  CC      /build/linux-6.16/build/tools/objtool/special.o
  CC      /build/linux-6.16/build/tools/objtool/builtin-check.o
  CC      /build/linux-6.16/build/tools/objtool/elf.o
  CC      /build/linux-6.16/build/tools/objtool/objtool.o
  CC      /build/linux-6.16/build/tools/objtool/orc_gen.o
  CC      /build/linux-6.16/build/tools/objtool/orc_dump.o
  CC      /build/linux-6.16/build/tools/objtool/libstring.o
  CC      /build/linux-6.16/build/tools/objtool/libctype.o
  CC      /build/linux-6.16/build/tools/objtool/str_error_r.o
  CC      /build/linux-6.16/build/tools/objtool/librbtree.o
  LD      /build/linux-6.16/build/tools/objtool/objtool-in.o
  LINK    /build/linux-6.16/build/tools/objtool/objtool
  DESCEND bpf/resolve_btfids
  MKDIR     /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/
  GEN     /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/bpf_helper_defs.h
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/libbpf.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/bpf.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/nlattr.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/btf.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/libbpf_errno.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/str_error.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/netlink.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/bpf_prog_linfo.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/libbpf_probes.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/hashmap.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/btf_dump.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/ringbuf.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/strset.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/linker.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/gen_loader.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/relo_core.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/usdt.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/zip.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/elf.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/features.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/btf_iter.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/btf_relocate.o
  LD      /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/staticobjs/libbpf-in.o
  LINK    /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf/libbpf.a
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/bpf.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/libbpf.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/btf.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/libbpf_common.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/libbpf_legacy.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/bpf_helpers.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/bpf_tracing.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/bpf_endian.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/bpf_core_read.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/skel_internal.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/libbpf_version.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/usdt.bpf.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libbpf//include/bpf/bpf_helper_defs.h
  INSTALL libbpf_headers
  MKDIR     /build/linux-6.16/build/tools/bpf/resolve_btfids//libsubcmd
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd/exec-cmd.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd/help.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd/pager.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd/parse-options.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd/run-command.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd/sigchain.o
  CC      /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd/subcmd-config.o
  LD      /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd/libsubcmd-in.o
  AR      /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd/libsubcmd.a
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd//include/subcmd/exec-cmd.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd//include/subcmd/help.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd//include/subcmd/pager.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd//include/subcmd/parse-options.h
  INSTALL /build/linux-6.16/build/tools/bpf/resolve_btfids/libsubcmd//include/subcmd/run-command.h
  INSTALL libsubcmd_headers
  HOSTCC  /build/linux-6.16/build/tools/bpf/resolve_btfids/main.o
  HOSTCC  /build/linux-6.16/build/tools/bpf/resolve_btfids/rbtree.o
  HOSTCC  /build/linux-6.16/build/tools/bpf/resolve_btfids/zalloc.o
  HOSTCC  /build/linux-6.16/build/tools/bpf/resolve_btfids/string.o
  HOSTCC  /build/linux-6.16/build/tools/bpf/resolve_btfids/ctype.o
  HOSTCC  /build/linux-6.16/build/tools/bpf/resolve_btfids/str_error_r.o
  HOSTLD  /build/linux-6.16/build/tools/bpf/resolve_btfids/resolve_btfids-in.o
  LINK     resolve_btfids
make[1]: Leaving directory '/build/linux-6.16/build'
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j8 SHELL=/nix/store/4bacfs7zrg714ffffbjp57nsvcz6zfkq-bash-5.3p3/bin/bash O=\$\(buildRoot\) --eval=undefine\ modules CC=/nix/store/5dykhk23z9qagcpmbd7g46qmagnmz5gp-ccache-links-4.11.3/bin/clang LD=/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld AR=/nix/store/i4fh4hy1r5824b078rwlbrivnplhnm3x-ccache-links-wrapper-4.11.3/bin/ar NM=/nix/store/i4fh4hy1r5824b078rwlbrivnplhnm3x-ccache-links-wrapper-4.11.3/bin/nm STRIP=/nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/strip OBJCOPY=/nix/store/i4fh4hy1r5824b078rwlbrivnplhnm3x-ccache-links-wrapper-4.11.3/bin/objcopy OBJDUMP=/nix/store/i4fh4hy1r5824b078rwlbrivnplhnm3x-ccache-links-wrapper-4.11.3/bin/objdump READELF=/nix/store/i4fh4hy1r5824b078rwlbrivnplhnm3x-ccache-links-wrapper-4.11.3/bin/readelf HOSTCC=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/cc HOSTCXX=/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/c++ HOSTAR=/nix/store/ky2x48xfid0nn5arablpwlnsngj70gws-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/ky2x48xfid0nn5arablpwlnsngj70gws-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= CFLAGS_MODULE=-I/nix/store/p4j8fyr0z2bvhag381jk7vyiky6i5rqd-clang-20.1.8-lib/lib/clang/4/include CFLAGS_KERNEL=-I/nix/store/p4j8fyr0z2bvhag381jk7vyiky6i5rqd-clang-20.1.8-lib/lib/clang/4/include LLVM=1 LLVM_IAS=1 KBUILD_BUILD_VERSION=1-NixOS bzImage vmlinux modules LLVM=1 LLVM_IAS=1 KBUILD_BUILD_TIMESTAMP=Sun\ Jul\ 27\ 21:26:38\ UTC\ 2025
  GEN     Makefile
  DESCEND bpf/resolve_btfids
  DESCEND objtool
  CALL    ../scripts/checksyscalls.sh
  INSTALL libsubcmd_headers
  INSTALL libsubcmd_headers
...
  LD [M]  sound/hda/snd-hda-core.o
  CC      net/ethtool/strset.o
  CC [M]  sound/soc/codecs/nau8821.o
  LD [M]  drivers/video/fbdev/core/fb.o
clang: [0;1;31merror: [0m[1mno such include directory: '/nix/store/p4j8fyr0z2bvhag381jk7vyiky6i5rqd-clang-20.1.8-lib/lib/clang/4/include' [-Werror,-Wmissing-include-dirs][0m
  CC      net/ethtool/linkinfo.o
  CC [M]  sound/soc/codecs/nau8825.o
make[4]: *** [../scripts/Makefile.build:287: fs/btrfs/super.o] Error 1
make[3]: *** [../scripts/Makefile.build:555: fs/btrfs] Error 2
make[3]: *** Waiting for unfinished jobs....
  AR      drivers/video/fbdev/omap/built-in.a
  CC      net/ethtool/linkmodes.o
  LD [M]  sound/hda/snd-intel-dspcfg.o
  CC [M]  sound/soc/codecs/hdmi-codec.o
  AR      drivers/video/fbdev/omap2/omapfb/dss/built-in.a
  LD [M]  sound/hda/snd-intel-sdw-acpi.o
...
  CC      net/mptcp/pm.o
clang: [0;1;31merror: [0m[1mno such include directory: '/nix/store/p4j8fyr0z2bvhag381jk7vyiky6i5rqd-clang-20.1.8-lib/lib/clang/4/include' [-Werror,-Wmissing-include-dirs][0m
make[6]: *** [../scripts/Makefile.build:287: drivers/gpu/drm/clients/drm_client_setup.o] Error 1
make[5]: *** [../scripts/Makefile.build:555: drivers/gpu/drm/clients] Error 2
make[4]: *** [../scripts/Makefile.build:555: drivers/gpu/drm] Error 2
make[3]: *** [../scripts/Makefile.build:555: drivers/gpu] Error 2
make[3]: *** Waiting for unfinished jobs....
  CC      arch/x86/pci/early.o
  CC      net/mptcp/diag.o
  CC      net/mptcp/mib.o
  CC      net/mptcp/pm_netlink.o
  CC      net/mptcp/sockopt.o
  CC [M]  net/tls/tls_main.o
  CC      net/mptcp/pm_userspace.o
...
  CC [M]  drivers/base/regmap/regmap-spi.o
  AR      drivers/base/regmap/built-in.a
  AR      drivers/base/power/built-in.a
  AR      drivers/base/built-in.a
make[2]: *** [../scripts/Makefile.build:555: drivers] Error 2
make[1]: *** [/build/linux-6.16/Makefile:2003: .] Error 2
make: *** [/build/linux-6.16/Makefile:248: __sub-make] Error 2
```

### Additional context

_No response_

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source`
```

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
GitHub: https://github.com/NixOS/nixpkgs/issues/438900
