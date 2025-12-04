From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scx.full: 1.0.18 -> 1.0.19
Date: Thu, 04 Dec 2025 02:10:32 +0000
Message-ID: <467692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467692
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch is needed to fix a failing test:
```
running 3 tests
test rust/scx_cargo/src/bpf_builder.rs - bpf_builder::BpfBuilder (line 114) ... ignored
test rust/scx_cargo/src/bpf_builder.rs - bpf_builder::BpfBuilder (line 127) ... ignored
test rust/scx_cargo/src/bpf_builder.rs - bpf_builder::BpfBuilder (line 98) ... FAILED

failures:

---- rust/scx_cargo/src/bpf_builder.rs - bpf_builder::BpfBuilder (line 98) stdout ----
error[E0433]: failed to resolve: use of unresolved module or unlinked crate `scx_utils`
 --> rust/scx_cargo/src/bpf_builder.rs:100:5
  |
3 |     scx_utils::BpfBuilder::new()
  |     ^^^^^^^^^ use of unresolved module or unlinked crate `scx_utils`
  |
  = help: if you wanted to use a crate named `scx_utils`, use `cargo add scx_utils` to add it to your `Cargo.toml`
help: consider importing this struct
  |
2 + use scx_cargo::BpfBuilder;
  |
help: if you import `BpfBuilder`, refer to it directly
  |
3 -     scx_utils::BpfBuilder::new()
3 +     BpfBuilder::new()
  |

error: aborting due to 1 previous error

For more information about this error, try `rustc --explain E0433`.
Couldn't compile the test.

failures:
    rust/scx_cargo/src/bpf_builder.rs - bpf_builder::BpfBuilder (line 98)

test result: FAILED. 0 passed; 1 failed; 2 ignored; 0 measured; 0 filtered out; finished in 0.05s

error: doctest failed, to rerun pass `-p scx_cargo --doc`
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/467692
base-commit: 5857d1120ee0137f9e3eaa63a86fb917a867e850
