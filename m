From: "MarkusZoppelt" <MarkusZoppelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] anomaly-hex: init at 3.3.0
Date: Wed, 04 Nov 2026 08:35:38 +0000
Message-ID: <583099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583099
X-GitHub-Login: MarkusZoppelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Hex](https://anoma.ly/hex/) is a local-first voice dictation app by Anomaly ([source](https://github.com/anomalyco/hex), MIT). This PR packages it as `anomaly-hex`, because `hex` is already taken by the hexdump tool. The name follows upstream's app ID `anomaly.hex`. The binary is still `hex`.

The derivation is adapted from upstream's own [`nix/package.nix`](https://github.com/anomalyco/hex/blob/v3.3.0/nix/package.nix) at the same tag. It runs the upstream test suite (1455 passed, 20 `#[ignore]`d upstream). Hex's built-in updater detects a `/nix/store` install and never replaces itself, so no patching is needed.

Only `x86_64-linux` for now, matching the 3.3.0 upstream flake. aarch64-linux can follow with the next bump.

AI disclosure: I used OpenCode with Claude Opus 5.5 (`claude-opus-5-5`) to draft the derivation and this description. I reviewed both and tested the build myself. The commit carries an `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583099
base-commit: c9e1c5f1b197a28c6935b297a3b2772a9ff69c0b
