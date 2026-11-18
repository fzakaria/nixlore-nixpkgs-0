From: "balasankarc" <balasankarc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ruby: make YJIT symbols independent of the build directory
Date: Wed, 18 Nov 2026 13:35:01 +0000
Message-ID: <589921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589921
X-GitHub-Login: balasankarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

YJIT builds with `-g -C lto=thin`. ThinLTO renames promoted local symbols to `<name>.llvm.<hash>`. The hash covers the absolute source paths in the debug info. stdenv strips only debug info from libruby, so these symbols stay in the output. Two builds in different directories give different libruby files.

The Linux sandbox always builds in `/build`, so Hydra does not see this. Builds with `sandbox = false` and Darwin builds use a random directory. Those builds are not reproducible.

This change remaps `$NIX_BUILD_TOP` to `/` in the rustc flags, as `buildRustCrate` does in [build-crate.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/build-rust-crate/build-crate.nix). It appends to `NIX_RUSTFLAGS`, so the `--target` flag for cross builds stays.

Targets `staging`. It changes every Ruby with YJIT. A recent `ruby_3_4` bump got `10.rebuild-linux: 5001+`.

Evidence. I ran unpack, patch, configure and build phases of `ruby_3_4` by hand in two build directories with different names, outside the sandbox. Results on x86_64-linux:

| | before | after |
|---|---|---|
| `.llvm.` symbols in libruby, per build | 898 | 898 |
| `.llvm.` symbols in only one of the two builds | 996 | 0 |
| build directory strings in `libyjit.a` | 16 | 0 |
| `libyjit.a` identical | no | yes |
| libruby identical after `strip -S` | no | yes |

LLM disclosure: I used Claude Code (Claude Opus 5.5) to draft the change, run the checks and draft this description. I reviewed all of it. The commit has an `Assisted-by:` trailer.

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

Notes on the checklist:

* I built `ruby` and `ruby_4_0` with the same change applied on `master`. A `staging` build needs a full stdenv rebuild. The file is identical on both branches.
* `ruby --yjit -e 'p RubyVM::YJIT.enabled?'` prints `true` for both.
* `pkgsCross.aarch64-multiplatform.ruby` evaluates. Its `NIX_RUSTFLAGS` is still `--target aarch64-unknown-linux-gnu`. I did not build it.
* I did not build on Darwin.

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589921
base-commit: dd95292ca843c46359dbacbf50fb487acc334ca1
