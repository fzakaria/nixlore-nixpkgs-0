From: "TimaFrolov" <TimaFrolov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hyprland: set default TZDIR
Date: Thu, 08 Oct 2026 09:55:19 +0000
Message-ID: <571665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571665
X-GitHub-Login: TimaFrolov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper added in #507419 strips TZDIR, so apps launched by Hyprland on NixOS might crash if they require zoneinfo. This sets TZDIR to tzdata's zoneinfo dir via --set-default so the user's TZDIR takes precedence in case they are not using security wrapper.

Resolves #526193

This might introduce breaking changes for those not on NixOS using `/usr/share/zoneinfo` with custom zoneinfo not present in Nix's tzdir. I would assume that use case is quite rare, but that might be a concern.
The upstream master has https://github.com/hyprwm/Hyprland/pull/15465 merged, which means on next release security wrapper will probably get removed, but I think this might be a nice fix while waiting for that.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571665
base-commit: 5e5ee5ee1ec300348a9c5ea92a80a08d4080ce13
