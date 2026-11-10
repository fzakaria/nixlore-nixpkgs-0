From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amethyst-mod-manager: cannot find -lsqlite3: No such file or directory
Date: Tue, 10 Nov 2026 13:32:56 +0000
Message-ID: <586089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586089
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Amethyst fails to build citing `-lsqlite3: No such file or directory`

### Steps to reproduce

1. Add amethyst to package's closure or otherwise attempt to build & run it
2. Encounter error

### Minimal reproducer
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.amethyst-mod-manager;
    };
}
```
### Expected behaviour

Program builds correctly.

### Screenshots

https://github.com/user-attachments/assets/cb0047ee-da43-4749-be34-4a79305c1649

### Relevant log output
```console
>    Compiling fallible-streaming-iterator v0.1.9
       >    Compiling once_cell v1.21.4
       >    Compiling unindent v0.2.4
       >    Compiling serde_derive v1.0.229
       >    Compiling thiserror-impl v2.0.20
       >    Compiling parking_lot v0.12.5
       >    Compiling rusqlite v0.38.0
       >    Compiling fs2 v0.4.3
       >    Compiling rmp-serde v1.3.1
       >    Compiling pyo3-macros v0.27.2
       > error: linking with `/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc` failed: exit status: 1
       >   |
       >   = note:  "/nix/store/ii6p6kc1brz3vycqg88q4zb4xd2dmqwp-gcc-wrapper-16.2.0/bin/cc" "-Wl,--version-script=/build/source/native/amethyst_filegraph/target/x86_64-unknown-linux-gnu/rele
ase/deps/rustchQeFHE/list" "-Wl,--no-undefined-version" "-m64" "/build/source/native/amethyst_filegraph/target/x86_64-unknown-linux-gnu/release/deps/rustchQeFHE/symbols.o" "<2 object files o
mitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/native/amethyst_filegraph/target/x86_64-unknown-linux-gnu/release/deps/{librmp_serde-8a2074d059d3790c,librmp-a66f84102ae45222,libnum_
traits-f9e51d87c6a5afb8,libim-308afb0c594cfabe,librand_xoshiro-df25dc4f1de6feae,librand_core-a524307d6c6825c8,libsized_chunks-7edb000528ef35fc,libbitmaps-a08dc20bc48298f6,libtypenum-4159611f
2c26036a,libthiserror-647a235604907a22,libpyo3-413a97f69a969e2f,libonce_cell-6cf38341d5bf4314,libpyo3_ffi-88948630bcff1696,libmemoffset-cb0d7d43a529dbcb,libunindent-bbb89286ce17ff6d,libserde
-2886fd086436f2b4,libserde_core-8644bac45799ff59,librusqlite-4d9a79d9c19b3303,libbitflags-817ac81f5ad32a2d,libhashlink-78e7d554fb069ee4,libhashbrown-5e73cfe10985328b,libfoldhash-d29b9b419e65
d370,liblibsqlite3_sys-fe4f873d4c6ca9ff,libfallible_streaming_iterator-0982c52cb4c29a2d,libfallible_iterator-89dda3463c64f2e7,libparking_lot-969094e9eb3a1c00,libparking_lot_core-ad1488291b17
0874,libcfg_if-3c422a5ca6d00889,libsmallvec-64a7a50551a83f4a,liblock_api-dd56580c3cfc4b7e,libscopeguard-63a62b77171f747e,libfs2-a9fd823194bceca3,liblibc-b35e3c1a6da1507a}.rlib" "<sysroot>/li
b/rustlib/x86_64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lsqlite3" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/source/native/amethyst_filegraph/target/x86_64-unknown-linux-gnu/release/deps/rustchQeFHE/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "<sysroot>/lib/rustlib/x86_64-unknown-linux-gnu/lib" "-o" "/build/source/native/amethyst_filegraph/target/x86_64-unknown-linux-gnu/release/deps/libamethyst_filegraph.so" "-Wl,--gc-sections" "-shared" "-Wl,-z,relro,-z,now" "-Wl,-O1" "-nodefaultlibs" "/build/source/native/amethyst_filegraph/target/x86_64-unknown-linux-gnu/release/deps/amethyst_filegraph_audit_data.o" "-Wl,-u,AUDITABLE_VERSION_INFO"
       >   = note: some arguments are omitted. use `--verbose` to show all linker arguments
       >   = note: /nix/store/45qppvrgigcmyjina7a6p82f2pf5kzmr-binutils-2.46/bin/ld.bfd: cannot find -lsqlite3: No such file or directory
       >           collect2: error: ld returned 1 exit status
       >
       >
       > error: could not compile `amethyst-filegraph` (lib) due to 1 previous error
       For full logs, run:
         nix log /nix/store/29xs4n1n3j5n9z6bzxx10hkmk9h2ld5x-amethyst-filegraph-0.1.0.drv
error: Cannot build '/nix/store/l85bqwzfsffyh91338dyhrv5jki2khhw-amethyst-mod-manager-2.6.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wsdcpha5hgrrv01kypkwqgbfcgw3nm3f-amethyst-mod-manager-2.6.1
error: Cannot build '/nix/store/2xm466fvw31abvhnq666l3nw6jwvl1pn-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x1z45ckmcvwflvqxb5qnsxbxb9k635c6-user-environment
warning: killing stray builder process 21107 (bash -e /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh)...
warning: killing stray builder process 21480 ()...
warning: killing stray builder process 28921 ()...
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20261105.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.3`
 - nixpkgs: `/nix/store/pqwd496bd945clzrkp8kmsmabzhs4sri-source`

### Notify maintainers

@RoGreat
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586089
