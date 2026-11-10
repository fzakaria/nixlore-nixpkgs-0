From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_linux:_non=E2=80=90trivial_builder_clean?= =?utf-8?q?=E2=80=90ups?=
Date: Tue, 10 Nov 2026 22:00:40 +0000
Message-ID: <571142.c6780426810@nixpkgs.nixlore.dev>
In-Reply-To: <571142@nixpkgs.nixlore.dev>
References: <571142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571142#issuecomment-6780426810
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ↪ strings /nix/var/nix/b/13znmgr9hk3s2gbylin96zv2b3/b/tmp.x3KPXAgSPi/vmlinux.out | grep lib/modules/6.18.55/source | head -n5
> /nix/store/4fkgwzyj526q4a9hmvdg5c48x3d39bwr-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/purgatory/trampoline_64.S
> ```
This one seems to come from `purgatory.ro`, a binary that gets linked & embedded into the `.rodata` section.

https://github.com/torvalds/linux/blob/067c5c24cef23d913b67eaaf71ae67e7169a6620/arch/powerpc/purgatory/Makefile#L12
```
# AS      arch/powerpc/purgatory/trampoline_64.o
  /nix/store/r3lpagsqjj41m6sdrykvshcyp15p9p79-powerpc64-unknown-linux-gnuabielfv1-gcc-16.2.0/bin/powerpc64-unknown-linux-gnuabielfv1-gcc -Wp,-MMD,arch/powerpc/purgatory/.trampoline_64.o.d -nostdinc -I/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/include -I./arch/powerpc/include/generated -I/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/include -I./include -I/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/include/uapi -I./arch/powerpc/include/generated/uapi -I/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/include/uapi -I./include/generated/uapi -include /nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/include/linux/compiler-version.h -include /nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/include/linux/kconfig.h -D__KERNEL__ -mbig-endian -m64 -I /nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc -DHAVE_AS_ATHIGH=1 -fmacro-prefix-map=/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/= -D__ASSEMBLY__ -fno-PIE -m64 -mcpu=power4 -mabi=elfv2 -mbig-endian -g -Wa,--fatal-warnings -I/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/purgatory -Iarch/powerpc/purgatory    -DKBUILD_MODFILE='"arch/powerpc/purgatory/trampoline_64"' -DKBUILD_MODNAME='"trampoline_64"' -D__KBUILD_MODNAME=kmod_trampoline_64 -c -o arch/powerpc/purgatory/trampoline_64.o /nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/purgatory/trampoline_64.S 
# cmd_gen_symversions_S arch/powerpc/purgatory/trampoline_64.o
  if /nix/store/wzsyzdz8c331f5p385qrhwxl9iq96p4q-powerpc64-unknown-linux-gnuabielfv1-gcc-wrapper-16.2.0/bin/powerpc64-unknown-linux-gnuabielfv1-nm arch/powerpc/purgatory/trampoline_64.o 2>/dev/null | grep -q ' __export_symbol_'; then { echo "#include <linux/kernel.h>" ; echo "#include <linux/string.h>" ; echo "#include <asm/asm-prototypes.h>" ; /nix/store/wzsyzdz8c331f5p385qrhwxl9iq96p4q-powerpc64-unknown-linux-gnuabielfv1-gcc-wrapper-16.2.0/bin/powerpc64-unknown-linux-gnuabielfv1-nm arch/powerpc/purgatory/trampoline_64.o | sed -n 's/.* __export_symbol_\(.*\)/EXPORT_SYMBOL(\1);/p' ; } | /nix/store/r3lpagsqjj41m6sdrykvshcyp15p9p79-powerpc64-unknown-linux-gnuabielfv1-gcc-16.2.0/bin/powerpc64-unknown-linux-gnuabielfv1-gcc -E -D__GENKSYMS__ -Wp,-MMD,arch/powerpc/purgatory/.trampoline_64.o.d -nostdinc -I/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/include -I./arch/powerpc/include/generated -I/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/include -I./include -I/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/include/uapi -I./arch/powerpc/include/generated/uapi -I/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/include/uapi -I./include/generated/uapi -include /nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/include/linux/compiler-version.h -include /nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/include/linux/kconfig.h -include /nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/include/linux/compiler_types.h -D__KERNEL__ -mbig-endian -m64 -I /nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc -DHAVE_AS_ATHIGH=1 -fmacro-prefix-map=/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/= -std=gnu11 -fshort-wchar -funsigned-char -fno-common -fno-PIE -fno-strict-aliasing -msoft-float -mtraceback=no -mabi=elfv2 -mcmodel=medium -mno-pointers-to-nested-functions -mlong-double-128 -mcpu=power4 -mtune=power10 -mno-prefixed -mno-pcrel -mno-altivec -mno-vsx -mno-mma -fno-asynchronous-unwind-tables -mno-string -mbig-endian -fno-delete-null-pointer-checks -O2 -fno-allow-store-data-races -fstack-protector-strong -ftrivial-auto-var-init=zero -fzero-init-padding-bits=all -fno-stack-clash-protection -pg -fmin-function-alignment=4 -fstrict-flex-arrays=3 -fno-strict-overflow -fno-stack-check -fconserve-stack -fno-builtin-wcslen -Wall -Wextra -Wundef -Werror=implicit-function-declaration -Werror=implicit-int -Werror=return-type -Werror=strict-prototypes -Wno-format-security -Wno-trigraphs -Wno-frame-address -Wno-address-of-packed-member -Wmissing-declarations -Wmissing-prototypes -Wframe-larger-than=2048 -Wno-main -Wno-dangling-pointer -Wvla-larger-than=1 -Wno-pointer-sign -Wcast-function-type -Wno-unterminated-string-initialization -Wno-array-bounds -Wno-stringop-overflow -Wno-alloc-size-larger-than -Wimplicit-fallthrough=5 -Werror=date-time -Werror=incompatible-pointer-types -Werror=designated-init -Wenum-conversion -Wunused -Wno-unused-but-set-variable -Wno-unused-const-variable -Wno-packed-not-aligned -Wno-format-overflow -Wno-format-truncation -Wno-stringop-truncation -Wno-override-init -Wno-missing-field-initializers -Wno-type-limits -Wno-shift-negative-value -Wno-maybe-uninitialized -Wno-sign-compare -Wno-unused-parameter -g -DGCC_PLUGINS -mstack-protector-guard=tls -mstack-protector-guard-reg=r13 -mstack-protector-guard-offset=1144 -Werror -Wa,--fatal-warnings -I/nix/store/kdqiifrni8yqq7lkv1515cnn5sm6j8gw-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55-dev/lib/modules/6.18.55/source/arch/powerpc/purgatory -Iarch/powerpc/purgatory    -DKBUILD_MODFILE='"arch/powerpc/purgatory/trampoline_64"' -DKBUILD_BASENAME='"trampoline_64"' -DKBUILD_MODNAME='"trampoline_64"' -D__KBUILD_MODNAME=kmod_trampoline_64 -xc - | ./scripts/genksyms/genksyms    >> arch/powerpc/purgatory/.trampoline_64.o.cmd; fi
# cmd_gen_order arch/powerpc/purgatory/modules.order
  {  :; } > arch/powerpc/purgatory/modules.order
# LD      arch/powerpc/purgatory/purgatory.ro
  /nix/store/q641f5lysgganlbs5ljqgf57zwgp8bxs-powerpc64-unknown-linux-gnuabielfv1-binutils-2.46/bin/powerpc64-unknown-linux-gnuabielfv1-ld -EB -m elf64ppc -z noexecstack --no-warn-rwx-segments  -e purgatory_start -r --no-undefined arch/powerpc/purgatory/trampoline_64.o -o arch/powerpc/purgatory/purgatory.ro
```
Extracting that from `vmlinux` and running it through `file` & `objdump` shows:
```
/dev/shm/vmlinux-purgatory.ro: ELF 64-bit MSB relocatable, 64-bit PowerPC or cisco 7500, Unspecified or Power ELF V1 ABI, version 1 (SYSV), with debug_info, not stripped
```
```
Contents of section .debug_str:
 0000 2f6e6978 2f73746f 72652f34 666b6777  /nix/store/4fkgw
 0010 7a796a35 32367134 6139686d 76646735  zyj526q4a9hmvdg5
 0020 63343878 33643339 6277722d 6c696e75  c48x3d39bwr-linu
 0030 782d706f 77657270 6336342d 756e6b6e  x-powerpc64-unkn
 0040 6f776e2d 6c696e75 782d676e 75616269  own-linux-gnuabi
 0050 656c6676 312d362e 31382e35 352d6465  elfv1-6.18.55-de
 0060 762f6c69 622f6d6f 64756c65 732f362e  v/lib/modules/6.
 0070 31382e35 352f736f 75726365 2f617263  18.55/source/arc
 0080 682f706f 77657270 632f7075 72676174  h/powerpc/purgat
 0090 6f72792f 7472616d 706f6c69 6e655f36  ory/trampoline_6
 00a0 342e5300 2f627569 6c642f62 75696c64  4.S./build/build
 00b0 00474e55 20415320 322e3436 00        .GNU AS 2.46.   
Contents of section .debug_line_str:
 0000 2f627569 6c642f62 75696c64 002f6e69  /build/build./ni
 0010 782f7374 6f72652f 34666b67 777a796a  x/store/4fkgwzyj
 0020 35323671 34613968 6d766467 35633438  526q4a9hmvdg5c48
 0030 78336433 39627772 2d6c696e 75782d70  x3d39bwr-linux-p
 0040 6f776572 70633634 2d756e6b 6e6f776e  owerpc64-unknown
 0050 2d6c696e 75782d67 6e756162 69656c66  -linux-gnuabielf
 0060 76312d36 2e31382e 35352d64 65762f6c  v1-6.18.55-dev/l
 0070 69622f6d 6f64756c 65732f36 2e31382e  ib/modules/6.18.
 0080 35352f73 6f757263 652f6172 63682f70  55/source/arch/p
 0090 6f776572 70632f70 75726761 746f7279  owerpc/purgatory
 00a0 00747261 6d706f6c 696e655f 36342e53  .trampoline_64.S
 00b0 00                                   .               
```
Same issue with the embedded 32-bit & 64-bit vDSO solibs:
```
/dev/shm/vmlinux-vdso32.so.1: ELF 32-bit MSB shared object, PowerPC or cisco 4500, version 1 (SYSV), dynamically linked, with debug_info, not stripped
/dev/shm/vmlinux-vdso64.so.1: ELF 64-bit MSB shared object, 64-bit PowerPC or cisco 7500, OpenPOWER ELF V2 ABI, version 1 (SYSV), dynamically linked, with debug_info, not stripped
```
And those also have a reference to `$out`:
```
Dynamic Section:
  SONAME               linux-vdso32.so.1
  RUNPATH              /nix/store/d6rgyr2332lzadx8phxvijvc3mdwkx7k-linux-powerpc64-unknown-linux-gnuabielfv1-6.18.55/lib
```
