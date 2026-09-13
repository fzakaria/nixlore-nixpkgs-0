From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ecapture
Date: Sun, 13 Sep 2026 22:17:03 +0000
Message-ID: <563019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563019
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A ecapture

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345086915

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/jyf87saym7i19ycjs7cwy3bsfczbi9xi-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./lib/libpcap/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./lib/libpcap/config.guess
Running phase: configurePhase
find: '/usr/src': No such file or directory
test -f kern/bpf/x86/vmlinux.h || bpftool btf dump file /sys/kernel/btf/vmlinux format c > kern/bpf/x86/vmlinux.h
Sat Sep 12 07:04:39 UTC 2026
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/boringssl_na_kern.c -o user/bytecode/boringssl_na_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/boringssl_a_13_kern.c -o user/bytecode/boringssl_a_13_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/boringssl_a_14_kern.c -o user/bytecode/boringssl_a_14_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/boringssl_a_15_kern.c -o user/bytecode/boringssl_a_15_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/boringssl_a_16_kern.c -o user/bytecode/boringssl_a_16_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_1_1_1a_kern.c -o user/bytecode/openssl_1_1_1a_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_1_1_1b_kern.c -o user/bytecode/openssl_1_1_1b_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_1_1_1d_kern.c -o user/bytecode/openssl_1_1_1d_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_1_1_1j_kern.c -o user/bytecode/openssl_1_1_1j_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_1_1_0a_kern.c -o user/bytecode/openssl_1_1_0a_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_1_0_2a_kern.c -o user/bytecode/openssl_1_0_2a_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_0_0_kern.c -o user/bytecode/openssl_3_0_0_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_0_12_kern.c -o user/bytecode/openssl_3_0_12_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_1_0_kern.c -o user/bytecode/openssl_3_1_0_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_2_0_kern.c -o user/bytecode/openssl_3_2_0_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_2_3_kern.c -o user/bytecode/openssl_3_2_3_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_2_4_kern.c -o user/bytecode/openssl_3_2_4_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_3_0_kern.c -o user/bytecode/openssl_3_3_0_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_3_2_kern.c -o user/bytecode/openssl_3_3_2_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_3_3_kern.c -o user/bytecode/openssl_3_3_3_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_4_0_kern.c -o user/bytecode/openssl_3_4_0_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_4_1_kern.c -o user/bytecode/openssl_3_4_1_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/openssl_3_5_0_kern.c -o user/bytecode/openssl_3_5_0_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/gotls_kern.c -o user/bytecode/gotls_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/bash_kern.c -o user/bytecode/bash_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/zsh_kern.c -o user/bytecode/zsh_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/gnutls_3_6_12_kern.c -o user/bytecode/gnutls_3_6_12_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/gnutls_3_6_13_kern.c -o user/bytecode/gnutls_3_6_13_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/gnutls_3_7_0_kern.c -o user/bytecode/gnutls_3_7_0_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/gnutls_3_7_3_kern.c -o user/bytecode/gnutls_3_7_3_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/gnutls_3_7_7_kern.c -o user/bytecode/gnutls_3_7_7_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/gnutls_3_8_4_kern.c -o user/bytecode/gnutls_3_8_4_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/gnutls_3_8_7_kern.c -o user/bytecode/gnutls_3_8_7_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/nspr_kern.c -o user/bytecode/nspr_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/mysqld_kern.c -o user/bytecode/mysqld_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
clang -D__TARGET_ARCH_x86 \
	-O2 -mcpu=v1  -nostdinc -Wno-pointer-sign \
	-I ./kern -I ./kern/bpf/x86 \
	-target bpfel -c kern/postgres_kern.c -o user/bytecode/postgres_kern_core.o \
	-fno-ident -fdebug-compilation-dir . -g -D__BPF_TARGET_MISSING="GCC error \"The eBPF is using target specific macros, please provide -target\"" \
	-MD -MP || exit 1
Warning: supplying the --target bpfel != x86_64-unknown-linux-gnu argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
clang: [0;1;35mwarning: [0m[1mignoring '-fstack-protector-strong' option as it is not currently supported for target 'bpfel' [-Woption-ignored][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-fstack-clash-protection' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '--gcc-toolchain=/nix/store/8sjgd7q3mdks1rb7rbcv0sallhvrhai5-gcc-15.3.0' [-Wunused-command-line-argument][0m
clang: [0;1;35mwarning: [0m[1margument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument][0m
Running phase: buildPhase
Building subPackage .
# github.com/gojue/ecapture
/nix/store/4l04h8656as4i291mpcg38wz9m4k8acp-go-1.26.7/share/go/pkg/tool/linux_amd64/link: running gcc failed: exit status 1
/nix/store/z4c6k0mrlkwl3s4w9ysxc8vq1wylm3ms-gcc-wrapper-15.3.0/bin/gcc -m64 -o $WORK/b001/exe/a.out -Wl,--export-dynamic-symbol=_cgo_panic -Wl,--export-dynamic-symbol=_cgo_topofstack -Wl,--export-dynamic-symbol=crosscall2 -Wl,--compress-debug-sections=zlib /build/go-link-2824269587/go.o /build/go-link-2824269587/000000.o /build/go-link-2824269587/000001.o /build/go-link-2824269587/000002.o /build/go-link-2824269587/000003.o /build/go-link-2824269587/000004.o /build/go-link-2824269587/000005.o /build/go-link-2824269587/000006.o /build/go-link-2824269587/000007.o /build/go-link-2824269587/000008.o /build/go-link-2824269587/000009.o /build/go-link-2824269587/000010.o /build/go-link-2824269587/000011.o /build/go-link-2824269587/000012.o /build/go-link-2824269587/000013.o /build/go-link-2824269587/000014.o /build/go-link-2824269587/000015.o /build/go-link-2824269587/000016.o /build/go-link-2824269587/000017.o /build/go-link-2824269587/000018.o /build/go-link-2824269587/000019.o /build/go-link-2824269587/000020.o /build/go-link-2824269587/000021.o /build/go-link-2824269587/000022.o /build/go-link-2824269587/000023.o -lpcap -lpthread -static -lresolv -lpcap -lpthread -static -L/usr/local/lib -lpcap -L/usr/local/lib -lpcap -static -lpcap -lpthread -static -lpthread -no-pie -static
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /build/go-link-2824269587/000004.o: in function `_cgo_77133bf98b3a_C2func_getaddrinfo':
/tmp/go-build/cgo-gcc-prolog:60:(.text+0x34): warning: Using 'getaddrinfo' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /nix/store/ikic8rlx82wbkj3mj2a511py1x3nd93c-libpcap-1.10.6-lib/lib/libpcap.a(nametoaddr.o): in function `pcap_nametoaddr':
(.text+0x25): warning: Using 'gethostbyname' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /nix/store/ikic8rlx82wbkj3mj2a511py1x3nd93c-libpcap-1.10.6-lib/lib/libpcap.a(nametoaddr.o): in function `pcap_nametonetaddr':
(.text+0x117): warning: Using 'getnetbyname_r' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /nix/store/ikic8rlx82wbkj3mj2a511py1x3nd93c-libpcap-1.10.6-lib/lib/libpcap.a(nametoaddr.o): in function `pcap_nametoproto':
(.text+0x4a3): warning: Using 'getprotobyname_r' in statically linked applications requires at runtime the shared libraries from the glibc version used for linking
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /nix/store/ikic8rlx82wbkj3mj2a511py1x3nd93c-libpcap-1.10.6-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_read':
(.text+0x248): undefined reference to `ibv_wc_status_str'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x2e5): undefined reference to `ibv_get_cq_event'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x2f8): undefined reference to `ibv_ack_cq_events'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /nix/store/ikic8rlx82wbkj3mj2a511py1x3nd93c-libpcap-1.10.6-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_activate':
(.text+0x390): undefined reference to `ibv_open_device'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x3a5): undefined reference to `ibv_alloc_pd'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x3bb): undefined reference to `ibv_create_comp_channel'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x3de): undefined reference to `ibv_create_cq'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x455): undefined reference to `ibv_create_qp'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x4be): undefined reference to `ibv_modify_qp'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x515): undefined reference to `ibv_modify_qp'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x5b5): undefined reference to `ibv_dereg_mr'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x5de): undefined reference to `ibv_destroy_qp'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x5ec): undefined reference to `ibv_destroy_cq'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x5fa): undefined reference to `ibv_destroy_comp_channel'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x608): undefined reference to `ibv_dealloc_pd'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x616): undefined reference to `ibv_close_device'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x6c7): undefined reference to `ibv_reg_mr'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0x772): undefined reference to `ibv_query_port'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /nix/store/ikic8rlx82wbkj3mj2a511py1x3nd93c-libpcap-1.10.6-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_cleanup':
(.text+0xa93): undefined reference to `ibv_dereg_mr'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0xaae): undefined reference to `ibv_destroy_qp'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0xab7): undefined reference to `ibv_destroy_cq'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0xac0): undefined reference to `ibv_dealloc_pd'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0xac9): undefined reference to `ibv_destroy_comp_channel'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0xad2): undefined reference to `ibv_close_device'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /nix/store/ikic8rlx82wbkj3mj2a511py1x3nd93c-libpcap-1.10.6-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_create':
(.text+0xb56): undefined reference to `ibv_get_device_list'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0xc67): undefined reference to `ibv_free_device_list'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0xca9): undefined reference to `ibv_free_device_list'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: /nix/store/ikic8rlx82wbkj3mj2a511py1x3nd93c-libpcap-1.10.6-lib/lib/libpcap.a(pcap-rdmasniff.o): in function `rdmasniff_findalldevs':
(.text+0xce7): undefined reference to `ibv_get_device_list'
/nix/store/31gnwsgag5qa14hfblqi5hyn71pyx7py-binutils-2.46/bin/ld.bfd: (.text+0xd33): undefined reference to `ibv_free_device_list'
collect2: error: ld returned 1 exit status
```

### Additional context

v2.6.0 is available https://github.com/gojue/ecapture/releases/tag/v2.6.0

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/jr0crp0if9q7yxisyzx7nzx53ay7p2bz-source`

### Notify maintainers


@Bot-wxt1221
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
GitHub: https://github.com/NixOS/nixpkgs/issues/563019
