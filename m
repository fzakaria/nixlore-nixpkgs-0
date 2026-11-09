From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gersemi: add sqlite
Date: Mon, 09 Nov 2026 12:58:36 +0000
Message-ID: <585437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585437
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix: https://hydra.nixos.org/build/352582869

ZHF: https://github.com/NixOS/nixpkgs/issues/584347
```
error: linking with `/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc" "-Wl,--version-script=/build/source/gersemi/rust-backend/target/x86_64-unknown-linux-gnu/release/deps/rustc76pFgZ/list" "-Wl,--no-undefined-version" "-m64" "/build/source/gersemi/rust-backend/target/x86_64-unknown-linux-gnu/release/deps/rustc76pFgZ/symbols.o" "<17 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/gersemi/rust-backend/target/x86_64-unknown-linux-gnu/release/deps/{libdirs-ef0eeda884e562fa,libdirs_sys-f4d9ee367d9745ea,liboption_ext-3b833efbec637198,libignore-977501f2ad129120,libwalkdir-a7290b5a44f56f83,libsame_file-b8037f173add0c5d,libglobset-ba3b7eaea87e7c67,liblog-a16f93f731758297,libbstr-7792476d38185694,librust_yaml-61033740105c3011,libbase64-c9b083a9dfb5d139,libindexmap-2581e9ed629ecb54,libequivalent-3eec6fd304393144,libserde_core-7644f8f7a6bb37b1,libregex-9d3879db18e15bfa,libregex_automata-fc139c1b51c4585f,libaho_corasick-ef576d5368b4367c,libmemchr-5a55bcb4936bc72e,libregex_syntax-9b0db55d0899a987,libsimilar-3c65078fe22f712e,libcolored-7c7c1d9b9aeebd18,libxxhash_rust-70a0caac3a7d5162,librusqlite-67f035700e2d1caf,libbitflags-95d83d400f6eb75e,libsmallvec-49b1f94ca9a80d89,libhashlink-276d2d285aea2e92,libhashbrown-3c2dbc90ff8743f1,libfoldhash-53a8e673dc0b5cc3,liblibsqlite3_sys-ceaf75d243783fa1,libfallible_streaming_iterator-95db71c26d38893d,libfallible_iterator-8c7df0101c591be7,librayon-e2971e27c6872351,librayon_core-500a665ee43d9c19,libcrossbeam_deque-c2f5e26ab03e61c5,libcrossbeam_epoch-5c1436c934bb73bf,libcrossbeam_utils-5e696c9f9d580c6d,libeither-f455b7de211310f4,libpyo3-71c89179e2ad6090,libonce_cell-711558f434b2b9da,libpyo3_ffi-a0690f14f116cb8e,liblibc-89a711a125b0cfee}.rlib" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lsqlite3" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/source/gersemi/rust-backend/target/x86_64-unknown-linux-gnu/release/deps/rustc76pFgZ/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/source/gersemi/rust-backend/target/x86_64-unknown-linux-gnu/release/deps/libgersemi_rust_backend.so" "-Wl,--gc-sections" "-shared" "-Wl,-z,relro,-z,now" "-Wl,-O1" "-Wl,--strip-debug" "-nodefaultlibs"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: /nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
          collect2: error: ld returned 1 exit status
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585437
base-commit: 391ec1e37551bb2f626238c199037c67cda125b4
