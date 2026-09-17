From: "pkpbynum" <pkpbynum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rustPlatform: fix `cargo metadata` when dependency has cargo config
Date: Thu, 17 Sep 2026 17:54:25 +0000
Message-ID: <564301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564301
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for a [known cargo behavior](https://github.com/rust-lang/cargo/issues/10098): `cargo` looks for its [config file](https://doc.rust-lang.org/cargo/reference/config.html#hierarchical-structure) starting from the current working directory (`./.cargo/config.toml`). In `import-cargo-lock` and `fetch-cargo-vendor-util`, `cargo metadata` is called with a `--manifest-path` that is not the CWD. This breaks when `cargo metadata` depends on some cargo configuration--such as when it specifies an alternate registry.

The first two commits are tests which demonstrate the error. They both demonstrate the error using the "bindeps" unstable feature--which is used by the [bootloader crate](https://github.com/rust-osdev/bootloader). The tests were written with AI assistance. The last commit fixes both tests, and did not use AI.
```
% nix build .#tests.importCargoLock.gitDependencyCargoConfig
...
error: Cannot build '/nix/store/jnyf7k18gc77wnhsma4kz1niharxmjq7-bootloader-0.11.17.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/r7q3cwm1wqssqwv7v1k05lhihag5d810-bootloader-0.11.17
       Last 4 log lines:
       > error: failed to parse manifest at `/nix/store/0azcjx5pic4bhaxmgb0hs5ya5x51cxa7-bootloader-3d7f72e/Cargo.toml`
       >
       > Caused by:
       >   `artifact = …` requires `-Z bindeps` (test_kernel_config_file)
       For full logs, run:
         nix log /nix/store/jnyf7k18gc77wnhsma4kz1niharxmjq7-bootloader-0.11.17.drv
```
```
% nix build .#tests.fetchCargoVendor.gitDependencyCargoConfig
...
error: Cannot build '/nix/store/5kvv6ckn3bl1wmifg1vwxxzl9y8slchv-git-dependency-cargo-config-vendor.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/jrl1nav7xcv04p15rz501f05apfsq55d-git-dependency-cargo-config-vendor
       Last 25 log lines:
       >
       > Caused by:
       >   failed to parse manifest at `/nix/store/vjigcyid5c7bjapqmcr18v7q8d1kg749-git-dependency-cargo-config-vendor-staging/git/3d7f72e36d4101ecf78b70cef2475d700bb01721/Cargo.toml`
       >
       > Caused by:
       >   `artifact = …` requires `-Z bindeps` (test_kernel_config_file)
       > Warning: cargo metadata failed for /nix/store/vjigcyid5c7bjapqmcr18v7q8d1kg749-git-dependency-cargo-config-vendor-staging/git/3d7f72e36d4101ecf78b70cef2475d700bb01721/tests/test_kernels/write_usable_memory/Cargo.toml, skipping
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/564301
base-commit: 95437efd1d158ad64dbe157cbe3f888204296302
