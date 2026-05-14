From: "Thomas97460" <Thomas97460@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] quota-tracker: init at 0.1.35
Date: Thu, 14 May 2026 16:29:16 +0000
Message-ID: <520142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520142
X-GitHub-Login: Thomas97460
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add `quota-tracker` at `0.1.35`.

`quota-tracker` is a local CLI/API daemon for tracking token usage and quota information for Claude, Copilot, Codex, and Gemini.

Homepage: https://github.com/Thomas97460/quota-tracker

This PR adds:
- the `quota-tracker` package under `pkgs/by-name/qu/quota-tracker`
- a NixOS module exposing `services.quota-tracker`
- a NixOS VM test for the service
- a new maintainer entry

The package builds the React/Vite frontend with `buildNpmPackage`, bundles the generated frontend assets into the Python package, and installs the `quota-tracker` executable.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
    - `nix-build -A nixosTests.quota-tracker`
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - `nix-build -A quota-tracker`
  - `./result/bin/quota-tracker --version`
  - `./result/bin/quota-tracker --help`
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/520142
base-commit: 91b3d13e9646356150a654724306505c60216279
