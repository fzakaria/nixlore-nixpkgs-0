From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: replibyte
Date: Mon, 31 Aug 2026 07:47:56 +0000
Message-ID: <558280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558280
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. `nix build github:nixos/nixpkgs/master#replibyte`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/343644292/step/4/log

### Relevant log output
```console
error: linking with `/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/cc" "-Wl,-exported_symbols_list" "-Wl,/nix/var/nix/builds/nix-53256-3981511929/source/target/aarch64-apple-darwin/release/deps/rustcFEc97n/list" "/nix/var/nix/builds/nix-53256-3981511929/source/target/aarch64-apple-darwin/release/deps/rustcFEc97n/symbols.o" "<17 object files omitted>" "/nix/var/nix/builds/nix-53256-3981511929/source/target/aarch64-apple-darwin/release/deps/{libconsole_error_panic_hook-0cafbae5b89dddee,libwee_alloc-42838a12fa636d1e,libmemory_units-7afcf239168887c2,libcfg_if-e186d5cbc94501e6,libweb_sys-0a991f7a838aff0d,libjs_sys-8e39ee43fc90120c,libwasm_bindgen-2e2243f1aa950758,libbson-7a0728ea9b88a100,libuuid-e7f5dc7b39188b4a,libbase64-1babde34d289d77e,liblazy_static-42e4a5cd014041b5,librand-0abdbaf89056eee6,librand_chacha-7269d71168fa97b5,libppv_lite86-88fe1f4f9d0d647f,librand_core-7335d686277afbbb,libhex-2a15098801843362,libserde_bytes-d556c54e0d5206a0,libserde_json-79b5cc26b48f9c31,libryu-b70b29f49cd68343,libitoa-463c13fa3bbf3ed1,libchrono-5d37f48ce8121aaf,libnum_integer-b04f130c1b8e3576,libnum_traits-dee5c61d2ce307c4,libtime-11fa57485044855e,libfailure-699f694d7f30f24c,libbacktrace-59a84b783a50b662,libobject-ecad1195bf6aabfe,libindexmap-fb4bd7a94d9a8e66,libhashbrown-283c196ea0f86ea7,libahash-74704767c0693f26,libgetrandom-48b8c0d8e83b93c5,libonce_cell-38e056c8e6f51d56,libcrc32fast-acc2fbe01bbc573b,libmemchr-d64d4bc22b019e3b,liblibc-6de4b588af67acaf,libaddr2line-ceeda8773f82237a,libgimli-8532d50d88a85b14,libcfg_if-284415d2c7e1c49c,librustc_demangle-84c4ee5f03de5aa3,libserde-62e69d71630ca701}.rlib" "<sysroot>/lib/rustlib/aarch64-apple-darwin/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-liconv" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-o" "/nix/var/nix/builds/nix-53256-3981511929/source/target/aarch64-apple-darwin/release/deps/libmongodb_schema_parser-10413424159a2861.dylib" "-Wl,-dead_strip" "-dynamiclib" "-nodefaultlibs" "-Wl,--defsym,__rust_probestack=0"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: ld: unknown option: --defsym
          clang: error: linker command failed with exit code 1 (use -v to see invocation)
          

error: could not compile `mongodb-schema-parser` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
```
### Additional context

only on `aarch64-darwin`

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/p9br0y2kmil5j5k85jczva3kdqy6hmnj-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/558280
