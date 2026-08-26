From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "rust: 1.97.1 -> 1.98.0"
Date: Wed, 26 Aug 2026 11:40:54 +0000
Message-ID: <556706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556706
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ece38ea5b4095f9161940e39d93bc850d9e1a86f (#554749).

The update to rust 1.98.0 seems to cause issues with the bootstrap binaries on aarch64-darwin, such that they are no longer able to build rustc itself. The exact cause is yet unknown, and until this is diagnosed and the root cause is found, we revert this change to minimize impacts. We can remake this change once someone has diagnosed the cause and is able to provide a fix; there's ≈no cost to doing it later, while people are being affected on staging right now.

the failing build logs
```
structuredAttrs is enabled
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/w2xd5pbnnkhwsz35jsziwd64c3capf7x-rustc-1.98.0-src.tar.gz
source root is rustc-1.98.0-src
setting SOURCE_DATE_EPOCH to timestamp 1787083138 of file "rustc-1.98.0-src/yarn.lock"
unpackPhase completed in 46 seconds
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
patching script interpreter paths in src/etc
src/etc/htmldocck.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/bin/python"
src/etc/dec2flt_table.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/bin/python3"
src/etc/generate-keyword-tests.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/bin/python"
src/etc/pre-push.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/bash"
src/etc/rust-gdbgui: interpreter directive changed from "#!/bin/sh" to "/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/sh"
src/etc/cat-and-grep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/sh"
src/etc/rust-lldb: interpreter directive changed from "#!/bin/sh" to "/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/sh"
src/etc/indenter: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/k07j8cq0iyvna81qlhwxz8xq6pkz02z8-python3-3.14.7/bin/python"
src/etc/cpu-usage-over-time-plot.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/bash"
src/etc/installer/pkg/postinstall: interpreter directive changed from "#!/bin/sh" to "/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/sh"
src/etc/rust-gdb: interpreter directive changed from "#!/bin/sh" to "/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/sh"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/sh"
configure flags: --prefix=/nix/store/riy4bfh3pbpx4wf85xqhdayamxya5l59-rustc-1.98.0 --sysconfdir=/nix/store/riy4bfh3pbpx4wf85xqhdayamxya5l59-rustc-1.98.0/etc --release-channel=stable --set=build.rustc=/nix/store/l550zx6sqgny9w0y5mx7pvrp7sdzb8dn-rustc-bootstrap-wrapper-1.98.0/bin/rustc --set=build.cargo=/nix/store/hgcnfqa94psrbl36lqd8xryb4ncnyczn-cargo-bootstrap-1.98.0/bin/cargo --tools=rustc\,rustdoc\,rust-analyzer-proc-macro-srv --enable-rpath --enable-vendor --disable-lld --build=aarch64-apple-darwin --host=aarch64-apple-darwin --target=wasm32-unknown-unknown\,wasm32v1-none\,bpfel-unknown-none\,bpfeb-unknown-none\,aarch64-apple-darwin --set=target.\"aarch64-apple-darwin\".cc=/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang --set=target.\"aarch64-apple-darwin\".cc=/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang --set=target.\"aarch64-apple-darwin\".cc=/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang --set=target.\"aarch64-apple-darwin\".linker=/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang --set=target.\"aarch64-apple-darwin\".linker=/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang --set=target.\"aarch64-apple-darwin\".linker=/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang --set=target.\"aarch64-apple-darwin\".cxx=/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang++ --set=target.\"aarch64-apple-darwin\".cxx=/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang++ --set=target.\"aarch64-apple-darwin\".cxx=/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang++ --set=target.\"aarch64-apple-darwin\".crt-static=false --set=target.\"aarch64-apple-darwin\".crt-static=false --set=target.\"aarch64-apple-darwin\".crt-static=false --enable-llvm-link-shared --set=target.\"aarch64-apple-darwin\".llvm-config=/nix/store/8ndg11bfgn831sh0ibhv41awhax3b1cc-llvm-21.1.8-dev/bin/llvm-config --set=target.\"aarch64-apple-darwin\".llvm-config=/nix/store/8ndg11bfgn831sh0ibhv41awhax3b1cc-llvm-21.1.8-dev/bin/llvm-config --set=target.\"aarch64-apple-darwin\".llvm-config=/nix/store/8ndg11bfgn831sh0ibhv41awhax3b1cc-llvm-21.1.8-dev/bin/llvm-config --set=target.wasm32-unknown-unknown.optimized-compiler-builtins=false --set=target.wasm32v1-none.optimized-compiler-builtins=false --enable-profiler --set=target.wasm32-unknown-unknown.profiler=false --set=target.wasm32v1-none.profiler=false --set=target.bpfel-unknown-none.profiler=false --set=target.bpfeb-unknown-none.profiler=false --set=rust.frame-pointers
configure: processing command line
configure: 
configure: build.configure-args := ['--prefix=/nix/store/riy4bfh3pbpx4wf85xqhdaya ...
configure: install.prefix       := /nix/store/riy4bfh3pbpx4wf85xqhdayamxya5l59-ru ...
configure: install.sysconfdir   := /nix/store/riy4bfh3pbpx4wf85xqhdayamxya5l59-ru ...
configure: rust.channel         := stable
configure: build.rustc          := /nix/store/l550zx6sqgny9w0y5mx7pvrp7sdzb8dn-ru ...
configure: build.cargo          := /nix/store/hgcnfqa94psrbl36lqd8xryb4ncnyczn-ca ...
configure: target."aarch64-apple-darwin".cc := /nix/store/zb4dn54dd83q4vch99hy18k ...
configure: target."aarch64-apple-darwin".cc := /nix/store/zb4dn54dd83q4vch99hy18k ...
configure: target."aarch64-apple-darwin".cc := /nix/store/zb4dn54dd83q4vch99hy18k ...
configure: target."aarch64-apple-darwin".linker := /nix/store/zb4dn54dd83q4vch99h ...
configure: target."aarch64-apple-darwin".linker := /nix/store/zb4dn54dd83q4vch99h ...
configure: target."aarch64-apple-darwin".linker := /nix/store/zb4dn54dd83q4vch99h ...
configure: target."aarch64-apple-darwin".cxx := /nix/store/zb4dn54dd83q4vch99hy18 ...
configure: target."aarch64-apple-darwin".cxx := /nix/store/zb4dn54dd83q4vch99hy18 ...
configure: target."aarch64-apple-darwin".cxx := /nix/store/zb4dn54dd83q4vch99hy18 ...
configure: target."aarch64-apple-darwin".crt-static := False
configure: target."aarch64-apple-darwin".crt-static := False
configure: target."aarch64-apple-darwin".crt-static := False
configure: target."aarch64-apple-darwin".llvm-config := /nix/store/8ndg11bfgn831s ...
configure: target."aarch64-apple-darwin".llvm-config := /nix/store/8ndg11bfgn831s ...
configure: target."aarch64-apple-darwin".llvm-config := /nix/store/8ndg11bfgn831s ...
configure: target.wasm32-unknown-unknown.optimized-compiler-builtins := False
configure: target.wasm32v1-none.optimized-compiler-builtins := False
configure: target.wasm32-unknown-unknown.profiler := False
configure: target.wasm32v1-none.profiler := False
configure: target.bpfel-unknown-none.profiler := False
configure: target.bpfeb-unknown-none.profiler := False
configure: rust.frame-pointers  := True
configure: build.tools          := ['rustc', 'rustdoc', 'rust-analyzer-proc-macro ...
configure: rust.rpath           := True
configure: build.vendor         := True
configure: rust.lld             := False
configure: build.build          := aarch64-apple-darwin
configure: build.host           := ['aarch64-apple-darwin']
configure: build.target         := ['wasm32-unknown-unknown', 'wasm32v1-none', 'b ...
configure: llvm.link-shared     := True
configure: build.profiler       := True
configure: profile              := dist
configure: 
configure: writing `bootstrap.toml` in current directory
configure: 
configure: run `python3 /nix/var/nix/builds/nix-6068-1967939055/rustc-1.98.0-src/x.py --help`
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
build flags: -j2 SHELL=/nix/store/yqk6qhawnigv832m2zhcbs25nb37r73i-bash-5.3p15/bin/bash
Building bootstrap
warning: a `-j` argument was passed to Cargo but Cargo is also configured with an external jobserver in its environment, ignoring the `-j` parameter
   Compiling libc v0.2.186
   Compiling proc-macro2 v1.0.89
   Compiling typenum v1.17.0
   Compiling memchr v2.7.6
   Compiling version_check v0.9.5
   Compiling unicode-ident v1.0.13
   Compiling generic-array v0.14.7
   Compiling shlex v1.3.0
   Compiling cc v1.2.28
   Compiling quote v1.0.37
   Compiling cfg-if v1.0.0
   Compiling crossbeam-utils v0.8.20
   Compiling syn v2.0.87
   Compiling pkg-config v0.3.31
   Compiling serde v1.0.215
   Compiling lzma-sys v0.1.20
   Compiling aho-corasick v1.1.3
   Compiling rustix v1.1.4
   Compiling regex-syntax v0.8.5
   Compiling getrandom v0.3.2
   Compiling clap_lex v0.7.2
   Compiling heck v0.5.0
   Compiling anstyle v1.0.10
   Compiling clap_derive v4.5.18
   Compiling clap_builder v4.5.20
   Compiling regex-automata v0.4.9
   Compiling crossbeam-epoch v0.9.18
   Compiling block-buffer v0.10.4
   Compiling crypto-common v0.1.6
   Compiling bstr v1.10.0
   Compiling errno v0.3.14
   Compiling bitflags v2.6.0
   Compiling log v0.4.22
   Compiling semver v1.0.23
   Compiling serde_json v1.0.132
   Compiling same-file v1.0.6
   Compiling object v0.37.3
   Compiling walkdir v2.5.0
   Compiling globset v0.4.15
   Compiling digest v0.10.7
   Compiling crossbeam-deque v0.8.5
   Compiling clap v4.5.20
   Compiling filetime v0.2.27
   Compiling cpufeatures v0.2.15
   Compiling once_cell v1.20.2
   Compiling itoa v1.0.11
   Compiling fastrand v2.3.0
   Compiling bootstrap v0.0.0 (/nix/var/nix/builds/nix-6068-1967939055/rustc-1.98.0-src/src/bootstrap)
   Compiling ryu v1.0.18
   Compiling tempfile v3.27.0
   Compiling sha2 v0.10.8
   Compiling clap_complete v4.5.37
   Compiling tar v0.4.45
   Compiling ignore v0.4.23
   Compiling xz2 v0.1.7
   Compiling toml v0.5.11
   Compiling serde_derive v1.0.215
   Compiling cmake v0.1.54
   Compiling termcolor v1.4.1
   Compiling build_helper v0.1.0 (/nix/var/nix/builds/nix-6068-1967939055/rustc-1.98.0-src/src/build_helper)
   Compiling opener v0.8.4
   Compiling home v0.5.12
    Finished `dev` profile [unoptimized] target(s) in 19.39s
WARNING: The `change-id` is missing in the `bootstrap.toml`. This means that you will not be able to track the major changes made to the bootstrap configurations.
NOTE: to silence this warning, add `change-id = 158169` or `change-id = "ignore"` at the top of `bootstrap.toml`
Building stage1 compiler artifacts (stage0 -> stage1, aarch64-apple-darwin)
warning: a `-j` argument was passed to Cargo but Cargo is also configured with an external jobserver in its environment, ignoring the `-j` parameter
   Compiling proc-macro2 v1.0.106
   Compiling unicode-ident v1.0.24
   Compiling quote v1.0.45
error: linking with `/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang` failed: exit status: 134
  |
  = note:  "/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang" "/nix/var/nix/builds/nix-6068-1967939055/rustc-1.98.0-src/build/aarch64-apple-darwin/stage1-rustc/release/build/proc-macro2/413786e66d1ec588/out/rustc3Ga5ig/symbols.o" "<2 object files omitted>" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-o" "/nix/var/nix/builds/nix-6068-1967939055/rustc-1.98.0-src/build/aarch64-apple-darwin/stage1-rustc/release/build/proc-macro2/413786e66d1ec588/out/build_script_build" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: dyld[7443]: Symbol not found: _LLVMInitializeLanaiAsmParser
            Referenced from: <1A2F26C0-A976-3E9E-89A0-E147F01E0989> /nix/store/6fgrwdc1iwn27zqi1gvkgvzjginbr9k6-clang-21.1.8/bin/clang-21
            Expected in:     <13E0A81C-A9D5-36EE-96BF-3BBF78BF808D> /nix/store/p7y3bzjzg8qdld5qfswgpwzgwmwxisdz-rustc-bootstrap-1.98.0/lib/libLLVM.dylib
          /nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang: line 287:  7443 Abort trap: 6              /nix/store/6fgrwdc1iwn27zqi1gvkgvzjginbr9k6-clang-21.1.8/bin/clang "@$responseFile"
          

error: could not compile `proc-macro2` (build script) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: linking with `/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang` failed: exit status: 134
  |
  = note:  "/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang" "/nix/var/nix/builds/nix-6068-1967939055/rustc-1.98.0-src/build/aarch64-apple-darwin/stage1-rustc/release/build/quote/710b02f8fa5d5659/out/rustcejMRFc/symbols.o" "<2 object files omitted>" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-o" "/nix/var/nix/builds/nix-6068-1967939055/rustc-1.98.0-src/build/aarch64-apple-darwin/stage1-rustc/release/build/quote/710b02f8fa5d5659/out/build_script_build" "-Wl,-dead_strip" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: dyld[7451]: Symbol not found: _LLVMInitializeLanaiAsmParser
            Referenced from: <1A2F26C0-A976-3E9E-89A0-E147F01E0989> /nix/store/6fgrwdc1iwn27zqi1gvkgvzjginbr9k6-clang-21.1.8/bin/clang-21
            Expected in:     <13E0A81C-A9D5-36EE-96BF-3BBF78BF808D> /nix/store/p7y3bzjzg8qdld5qfswgpwzgwmwxisdz-rustc-bootstrap-1.98.0/lib/libLLVM.dylib
          /nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang: line 287:  7451 Abort trap: 6              /nix/store/6fgrwdc1iwn27zqi1gvkgvzjginbr9k6-clang-21.1.8/bin/clang "@$responseFile"
          

error: could not compile `quote` (build script) due to 1 previous error
Build completed unsuccessfully in 0:00:24
make: *** [Makefile:19: all] Error 1
```
In the future, we (as a collective overall) should be more careful about getting multiplatform testing *before* we merge these.

cc @reckenrode

## Things done

- Built on platform:
  - [x] x86_64-linux: this is "built" in the sense that this is on top of the previous pr, which is on a staging/staging-next merge base, so it ends up just pulling the artifacts from hydra. the dep closure on latest staging is too big for me to build right now.
  - [x] aarch64-linux: as above.
  - [x] aarch64-darwin: as above.
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556706
base-commit: 971e80e94fc2959009f609fb8ccded6421cc9630
