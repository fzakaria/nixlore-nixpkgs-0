From: "fabianhm-cicada" <fabianhm-cicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3: remap Darwin libpython debug paths to reduce closure size
Date: Wed, 09 Dec 2026 15:36:11 +0000
Message-ID: <599884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599884
X-GitHub-Login: fabianhm-cicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209153611.Y2Q-REjoFVek7RDTUkns7pGzQ6S2m5GLc5pQk6qWXms@z>

CPython 3.14.10 validation (aarch64-darwin, Nix archive sizes)

- Runtime closure 1,366.48 MiB → 139.84 MiB
- Closure reduction 1,226.63 MiB (89.77%)
- Store paths 51 → 16
- Runtime paths removed for Apple SDK, Clang, LLVM, cctools, and ld64

Additionally:

- Standard-library smoke tests passed
- Static C embedding program linked against libpython3.14.a and ran
- LLVM verification passed for all 189 archive members
- SDK and compiler-wrapper hashes absent from the archive
- LLVM debug paths mapped to /usr/src/apple-sdk and /usr/src/clang-wrapper

https://github.com/NixOS/nixpkgs/pull/569465 rewrites store hashes in
the installed static libpython archive. This commit uses Clang's
-fdebug-prefix-map to map the Apple SDK and compiler-wrapper paths
when emitting debug metadata.

Assisted-by: GPT 6.2 Sol

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/599884
base-commit: 276d243301233d9c407137eae7bb9630826f9cbe
