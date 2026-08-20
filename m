From: "iainlane" <iainlane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] eitype: init at 0.2.2
Date: Thu, 20 Aug 2026 12:12:43 +0000
Message-ID: <554678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554678
X-GitHub-Login: iainlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds eitype 0.2.2, a CLI and Rust library for typing text through the Emulated Input protocol on Wayland. The package builds from the upstream release tag and uses libxkbcommon for keyboard mapping.

This also adds me to the maintainer list.

The package includes two headless integration tests:

- `passthru.tests.socket` connects the installed executable directly to libei's demo server.
- `passthru.tests.portal` runs the real `xdg-desktop-portal` on a private D-Bus session with a test backend that grants keyboard access and provides an EI socket.

Both tests compare the complete received keyboard event sequence for `aA` and Return, including Shift and all key releases. Neither test requires a compositor, desktop session or VM. The portal test covers session negotiation and Unix file-descriptor transfer; it does not test a desktop's permission prompt or delivery into an application.

Verification completed at `a333594531f831253162dea9f70c54854de9ea33`:

- `nix-build -A eitype -A eitype.tests.socket -A eitype.tests.portal --argstr system x86_64-linux`
- `nix-build -A eitype -A eitype.tests.socket -A eitype.tests.portal --argstr system aarch64-linux`
- 42 unit tests, one doctest and the installed `eitype --version` check
- `nixpkgs-vet` against the rebase base, `6c59f451666172b2448b7f5ff2cf69dcc761acf5`
- `nixfmt --check`, `ruff check`, `ruff format --check` and `git diff --check`
- `nix-build lib/tests/maintainers.nix`

The upstream `wayland-integration-tests` feature requires an interactive Wayland session, portal approval and a focused application. It is not enabled in the package's Cargo test run.

Automation disclosure: Codex (GPT-5) assisted with the original package implementation, upstream research and verification. Codex (GPT-6) assisted with the headless tests, rebase, verification, commit message and this description.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` (headless EI protocol tests).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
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
GitHub: https://github.com/NixOS/nixpkgs/pull/554678
base-commit: 0d4ac61e2cdb335424309134648a67bd4ca7c391
