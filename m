From: "clakoclast" <clakoclast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oculante: Fix build failure due to transitive dependency `libaom-sys` build failure
Date: Sat, 03 Jan 2026 12:03:37 +0000
Message-ID: <476565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476565
X-GitHub-Login: clakoclast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oculante build was failing due to a transitive dependency failing to build. The problem is basically the same as described in [this issue](https://github.com/woelper/oculante/issues/743). In short, `nasm` updating to 3.0 broke the build for libaom-sys, a transitive dependency of Oculante.

This PR implements a minimal fix to get oculante to build, as described in a comment in the [above issue](https://github.com/woelper/oculante/issues/743#issuecomment-3531188402) (thanks to @0323pin and @0-wiz-0).

This implementation of the fix is somewhat hacky because Oculate is a Rust project using (mostly) Cargo for building, and libaom-sys is a CMake project; libaom-sys gets vendored by `buildRustPackage` and after some experimentation the cleanest way I found to get `buildRustPackage` to patch a vendored, non-Rust dependency is by overriding `patchFlags`.

This PR becomes obsolete at the resolution of <https://github.com/njaard/libavif-rs/issues/122>.

Resolves #475989.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/476565
base-commit: de19916e93bc6c5725f5a112521802b82fc79710
