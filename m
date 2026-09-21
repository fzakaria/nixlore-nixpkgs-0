From: "birneee" <birneee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gom: fix cross compilation
Date: Mon, 21 Sep 2026 23:29:08 +0000
Message-ID: <565676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565676
X-GitHub-Login: birneee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gom` fails to cross-compile (x86_64-linux -> aarch64-linux):

    bindings/python/meson.build:1:27: ERROR: python3 not found

`bindings/python/meson.build` calls `find_program('python3')`, which needs a build-platform interpreter.
Python was only in `buildInputs`.
Adding it to `nativeBuildInputs` provides it for the build-platform.

## Things done

- Built on platform:
  - [x] x86_64-linux -> aarch64-linux cross-compile
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
- [ ] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565676
base-commit: 9c611d610d29e4e76352b12db15ad786f31a02df
