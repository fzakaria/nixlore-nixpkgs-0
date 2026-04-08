From: "quiode" <quiode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustup-toolchain-install-master: not fully patched
Date: Wed, 08 Apr 2026 13:16:07 +0000
Message-ID: <507949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507949
X-GitHub-Login: quiode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The package tries to patch some binaries, but it seems not all seem to be patched. When I try to build miri, which in turn compiles zerocopy, the build fails because of this reason: `Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld`.

### Steps to reproduce

Try to compile `zerocopy` with toolchain installed through `rustup-toolchain-install-master`.

### Expected behaviour

The build succeeds successfully.

### Screenshots

_No response_

### Relevant log output
```console
[quio@hades:~/Projects/miri]$ miri build
$ cargo +miri build -Zroot-dir=/home/quio/Projects/miri --manifest-path /home/quio/Projects/miri/./Cargo.toml --all-targets
   Compiling libc v0.2.182
   Compiling proc-macro2 v1.0.103
   Compiling quote v1.0.42
   Compiling serde_core v1.0.228
   Compiling serde v1.0.228
   Compiling getrandom v0.3.4
   Compiling cc v1.2.46
   Compiling typenum v1.19.0
   Compiling tracing-core v0.1.34
   Compiling crossbeam-utils v0.8.21
   Compiling owo-colors v4.2.3
   Compiling zerocopy v0.8.27
   Compiling generic-array v0.14.7
   Compiling sharded-slab v0.1.7
   Compiling num-traits v0.2.19
   Compiling thread_local v1.1.9
error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/generic-array-d4958737439a7ca1/rustcSivxTM/symbols.o" "<2 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/home/quio/Projects/miri/target/debug/deps/libversion_check-f3c95cd01a865e6f.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/generic-array-d4958737439a7ca1/rustcSivxTM/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/generic-array-d4958737439a7ca1/build_script_build-d4958737439a7ca1" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/num-traits-3ff5847d904d7cf2/rustc74oZb7/symbols.o" "<2 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/home/quio/Projects/miri/target/debug/deps/libautocfg-78bcc15231cadd8b.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/num-traits-3ff5847d904d7cf2/rustc74oZb7/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/num-traits-3ff5847d904d7cf2/build_script_build-3ff5847d904d7cf2" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: could not compile `generic-array` (build script) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: could not compile `num-traits` (build script) due to 1 previous error
error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/quote-5b437f8388636a39/rustciXyAUa/symbols.o" "<2 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/quote-5b437f8388636a39/rustciXyAUa/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/quote-5b437f8388636a39/build_script_build-5b437f8388636a39" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: could not compile `quote` (build script) due to 1 previous error
error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/serde_core-3c0c357c54fe7850/rustcAiQCfb/symbols.o" "<3 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/serde_core-3c0c357c54fe7850/rustcAiQCfb/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/serde_core-3c0c357c54fe7850/build_script_build-3c0c357c54fe7850" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/serde-63abaaf809532364/rustcuKoOCp/symbols.o" "<3 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/serde-63abaaf809532364/rustcuKoOCp/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/serde-63abaaf809532364/build_script_build-63abaaf809532364" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: could not compile `serde_core` (build script) due to 1 previous error
error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/proc-macro2-abd90f32c71c5e69/rustcyLRi6p/symbols.o" "<3 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/proc-macro2-abd90f32c71c5e69/rustcyLRi6p/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/proc-macro2-abd90f32c71c5e69/build_script_build-abd90f32c71c5e69" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: could not compile `serde` (build script) due to 1 previous error
error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/owo-colors-22cbae0cdd1304f2/rustc4zHEXo/symbols.o" "<4 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/owo-colors-22cbae0cdd1304f2/rustc4zHEXo/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/owo-colors-22cbae0cdd1304f2/build_script_build-22cbae0cdd1304f2" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: could not compile `proc-macro2` (build script) due to 1 previous error
error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/typenum-c5730f6e58ed336e/rustctTLATL/symbols.o" "<3 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/typenum-c5730f6e58ed336e/rustctTLATL/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/typenum-c5730f6e58ed336e/build_script_build-c5730f6e58ed336e" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/crossbeam-utils-189418ab3e7b8266/rustc6GUE0c/symbols.o" "<3 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/crossbeam-utils-189418ab3e7b8266/rustc6GUE0c/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/crossbeam-utils-189418ab3e7b8266/build_script_build-189418ab3e7b8266" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: could not compile `owo-colors` (build script) due to 1 previous error
error: could not compile `crossbeam-utils` (build script) due to 1 previous error
error: could not compile `typenum` (build script) due to 1 previous error
error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/getrandom-5dcb0cdd5842de3e/rustcl9lurA/symbols.o" "<4 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/getrandom-5dcb0cdd5842de3e/rustcl9lurA/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/getrandom-5dcb0cdd5842de3e/build_script_build-5dcb0cdd5842de3e" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/libc-2776d572268e240f/rustcXLj5is/symbols.o" "<5 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/libc-2776d572268e240f/rustcXLj5is/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/libc-2776d572268e240f/build_script_build-2776d572268e240f" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: could not compile `getrandom` (build script) due to 1 previous error
error: could not compile `libc` (build script) due to 1 previous error
error: linking with `cc` failed: exit status: 1
  |
  = note:  "cc" "-m64" "/home/quio/Projects/miri/target/debug/build/zerocopy-785f1ea1d3ce61c9/rustcnkF65X/symbols.o" "<6 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/home/quio/Projects/miri/target/debug/build/zerocopy-785f1ea1d3ce61c9/rustcnkF65X/raw-dylibs" "-B<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld" "-fuse-ld=lld" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/home/quio/Projects/miri/target/debug/build/zerocopy-785f1ea1d3ce61c9/build_script_build-785f1ea1d3ce61c9" "-Wl,--gc-sections" "-pie" "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,-rpath,<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: Could not start dynamically linked executable: /home/quio/Projects/miri/.nix/rustup/toolchains/miri/lib/rustlib/x86_64-unknown-linux-gnu/bin/gcc-ld/ld.lld
          NixOS cannot run dynamically linked executables intended for generic
          linux environments out of the box. For more information, see:
          https://nix.dev/permalink/stub-ld
          collect2: error: ld returned 127 exit status
          

error: could not compile `zerocopy` (build script) due to 1 previous error
Error: command exited with non-zero code `cargo +miri build -Zroot-dir=/home/quio/Projects/miri --manifest-path /home/quio/Projects/miri/./Cargo.toml --all-targets`: 101
```
### Additional context

The script only seems to patch the main binaries in `<toolchain>/bin` but not the ones in `<toolchain>/lib`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.78, NixOS, 25.11 (Xantusia), 25.11.20260401.bcd464c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/quio/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/quio/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/quio/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/quio/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/dh3ks9g3l0cy6h9iilncx2gnz21kwn9z-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf:/nix/store/dh3ks9g3l0cy6h9iilncx2gnz21kwn9z-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jfvhkv9gxvq1ihri0v4ywy94z2alhp2j-lix-2.93.3/share`
 - nixpkgs: `/nix/store/4fs75lk37ssknyq7m39hals581izzd3i-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507949
