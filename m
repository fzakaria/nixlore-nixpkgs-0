From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ant: build from source
Date: Sat, 16 May 2026 22:21:28 +0000
Message-ID: <521111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521111
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `ant` relies on pre-compiled binaries. This PR implements building `ant` entirely from source and updating its`sourceProvenance`.

Building:
1. `ant-bootstrap`: minimal build. It bypasses `build.xml` and compiles core classes directly with `javac` using the upstream `bootstrap.sh` script.
2. `ant`: builds with `ant-bootstrap` in `nativeBuildInputs`. Runs `ant dist`.

Notes:
- `-Djavadoc.notrequired=true` is passed during the main build to prevent failures caused by stricter `DocLint` rules in more modern JDKs and to save build time. Also the manuals were already deleted in the `installPhase`  anyway.
- I'm a Nix noobie still, and this is a naive attempt, more so made for the sake of learning. There are probably mistakes in this implementation.
- These commits change the resulting hash of `ant`, meaning a lot of packages will rebuild. I don't know how to avoid this.
- Also if this implementation truly sucks, I won't take it the wrong way if you close the PR. I don't want to add work to people.

This should close #353512.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/521111
base-commit: eed73a46eb81e2dcbe4e691905ee3fdcc5ecd5bf
