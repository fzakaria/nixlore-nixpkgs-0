From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flipperzero-tools: init at 0.15.0
Date: Wed, 28 Oct 2026 13:12:32 +0000
Message-ID: <580049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580049
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `flipperzero-tools` 0.15.0 from [flipperzero-rs]: host tools for Rust apps on the Flipper Zero. It ships `fap-lld` (linker for `.fap` apps), `flipperzero-storage` (serial file transfer to the SD card), `flipperzero-serial-cli`, `flipperzero-generate-bindings`, and `run-fap`. Binaries that would clash on `PATH` are prefixed.

Depends on the `maintainers: add hz2` commit, which is also in a separate draft PR. The first commit here is that one.

[flipperzero-rs]: https://github.com/flipperzero-rs/flipperzero

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/` (`flipperzero-storage --help` and `run-fap --help` exit cleanly; `fap-lld` links a real `.fap` in a separate project, and has no version flag).
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Disclosure

This package was drafted with the help of Claude Code (claude-opus-5-5). I reviewed the derivation myself and built it locally on x86_64-linux. The package is marked as draft until the remaining items are done.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580049
base-commit: 248039a143920ba093e9cbd070ea9b57e4e63512
