From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dive: remove obsolete libpod dependencies
Date: Sat, 03 Oct 2026 02:24:24 +0000
Message-ID: <569646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569646
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Dive expression gained `pkg-config`, `btrfs-progs`, `gpgme`, and
`lvm2` when the package was updated to 0.9.0 in
[2560d180](https://github.com/NixOS/nixpkgs/commit/2560d180e8cdba3cee48917f3c99d23198c81a78).

Upstream subsequently
[removed the embedded libpod integration](https://github.com/wagoodman/dive/commit/3fbc016826b4a1582acbb91c103ca094216a6cd7)
and switched to invoking the Podman executable. This shipped in
[v0.9.1](https://github.com/wagoodman/dive/releases/tag/v0.9.1), but the
[nixpkgs update to 0.9.1](https://github.com/NixOS/nixpkgs/commit/bbc144aa215ad56e1267da59cfef3ad544e419e7)
retained the old build inputs.

The current
[v0.13.1 go.mod](https://github.com/wagoodman/dive/blob/v0.13.1/go.mod)
contains no libpod, containers/storage, containers/image, or GPGME
dependency. Remove the obsolete inputs while preserving the existing CGO
configuration.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Additional validation:

- Native x86_64-linux build and Go test suite passed.
- x86_64-linux musl-static build and Go test suite passed.
- aarch64-linux musl-static cross-build passed; target tests were not run.
- `dive version` passed for native and musl-static x86_64 outputs.
- The musl outputs were verified as statically linked.
- The removed inputs are absent from the resulting derivation and runtime
  closure.

## AI disclosure

This change and pull request text were prepared with assistance from
TraeCode (GPT-5). The resulting diff, reasoning, and validation results
were reviewed by the submitter before submission.

[NixOS tests]: https://nixos.org/nixos/manual/index.html#sec-nixos-tests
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569646
base-commit: 74addb08a379c3b27c988deca539b31ca789f219
