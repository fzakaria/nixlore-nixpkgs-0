From: "ozwaldorf" <ozwaldorf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] espup: port rustup/0001-dynamically-patchelf-binaries.patch
Date: Tue, 06 Jan 2026 21:13:38 +0000
Message-ID: <477552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477552
X-GitHub-Login: ozwaldorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ports the rustup package's patch https://github.com/NixOS/nixpkgs/blob/e078bbb383dbd10828e3b49a7504c23e16a7553f/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch to espup, allowing downloaded binaries to work on nixos systems properly, avoiding the need to use nix-ld or setup a complicated FHS environment.

The patch differs from the rustup version in 3 ways:
1. Integration: Rustup patches files one-by-one during move_file(); espup walks the directory after archive.unpack() and patches all ELF files
2. LLD wrapper: Rustup wraps ld.lld with a shell script for nix's ld-wrapper; espup doesn't need this (no linkers installed)
3. Rpath: Rustup only adds rpath for rust-lld or interpreter-less binaries; espup adds rpath to all ELF binaries (pre-built toolchains need libstdc++)

Resolves #372653

Tested by doing the following:

1. Generating a project for an esp32-s3 using `esp-generate`
```
$ esp-generate
> Select your target chip: esp32s3
> Enter project name: photopainter
[2026-01-06T20:43:49Z WARN ] `rustc +nightly-2025-10-02-x86_64-unknown-linux-gnu --print target-list` exited with status Some(1)
[2026-01-06T20:43:50Z WARN ] `rustc +1.87.0-x86_64-unknown-linux-gnu --print target-list` exited with status Some(1)
Selected options: --chip esp32s3 -o unstable-hal -o alloc -o wifi -o embassy -o log -o esp-backtrace

Checking installed versions
🆗 Rust (esp): 1.90.0
🆗 espflash: 4.3.0
```
2. Adding a flake:
```nix
{
  inputs = {
    nixpkgs.url = "github:ozwaldorf/nixpkgs/espup/patchelf";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShell = pkgs.mkShell {
          buildInputs = with pkgs; [
            rustup
            espup
            espflash
          ];
        };
      }
    );
}
```
3. Enabling the dev shell with espup and rustup:
```bash
nix develop
```
4. Running `espup install`
```
$ espup install
[info]: Installing the Espressif Rust ecosystem
[info]: Checking Rust installation
...
[info]: Installation successfully completed!

	To get started, you need to set up some environment variables by running: '. /home/oz/export-esp.sh'
	This step must be done every time you open a new terminal.
	    See other methods for setting the environment in https://esp-rs.github.io/book/installation/riscv-and-xtensa.html#3-set-up-the-environment-variables
```
5. Sourcing the environment variables required by the toolchain:
```
. ~/export_esp.sh
```
6. Finally, successfully building the project boilerplate:
```
$ cargo build
...
   Compiling usb-device v0.3.2
   Compiling crypto-common v0.1.7
   Compiling digest v0.10.7
   Compiling embassy-embedded-hal v0.5.0
   Compiling embassy-usb-synopsys-otg v0.3.1
   Compiling embassy-net v0.7.1
    Finished `dev` profile [optimized + debuginfo] target(s) in 16.64s
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477552
base-commit: 4304afe138a984e0e7cf3f1b29b49cbbb26e90d3
