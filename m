From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust/hooks: Fix linking for thumb targets
Date: Thu, 02 Oct 2025 06:23:59 +0000
Message-ID: <447911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447911
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason rustc expect lld linker instead of cc (https://github.com/rust-lang/rust/blob/4da69dfff1929cc79872b3d05ab7112d84753dba/compiler/rustc_target/src/spec/base/thumb.rs#L35) for thumbv* targets unlike other targets. Therefore cross compilation for these targets are broken: gcc do not understand linker args without -Wl prefix:

    $ nix build
    ...
           > error: linking with `/nix/store/bp791a3wh7b4zqrf4h3vampxpydak7qa-armv7m-unknown-none-eabihf-gcc-wrapper-14.3.0/bin/armv7m-unknown-none-eabihf-cc` failed: exit status: 1
           >   |
           ...
           >   = note: armv7m-unknown-none-eabihf-gcc: error: unrecognized command-line option '-flavor'
           >           armv7m-unknown-none-eabihf-gcc: error: unrecognized command-line option '--as-needed'
           >           armv7m-unknown-none-eabihf-gcc: error: unrecognized command-line option '--eh-frame-hdr'
           >           armv7m-unknown-none-eabihf-gcc: error: unrecognized command-line option '--gc-sections'; did you mean '--data-sections'?

This can be fixed by giving rustc hint that the linker binary is in fact gcc using linker-flavor codegen CLI argument.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/447911
base-commit: b1d8b59f605c1e839eec9d85c4f99b792bdade8e
