From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pianoteq: migrate to by-name, add missing hashes to stage variants, add pianoteq9 standard
Date: Thu, 23 Jul 2026 21:17:32 +0000
Message-ID: <545036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545036
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and improves the packaging for Pianoteq in Nixpkgs. The main changes involve moving the Pianoteq package to a new location, adding new variants, and improving package maintainability and consistency.

**Pianoteq package improvements:**

* Moved the Pianoteq package from `pkgs/applications/audio/pianoteq/default.nix` to `pkgs/by-name/pi/pianoteq/package.nix`, and updated the packaging logic to use a single `packages` attribute set for all variants.
* Added a new `standard_9` variant for Pianoteq 9, and included missing hashes for `stage_8`, `stage_7`, and `stage_6` variants to ensure all builds are reproducible.
* Exposed all Pianoteq variants as attributes of `trial_9`, allowing easy access to all variants via `passthru`.

**Nixpkgs organization:**

* Removed the old reference to Pianoteq from `pkgs/top-level/all-packages.nix` to reflect the package's new location and prevent duplicate definitions.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/545036
base-commit: 827022194a7cf7e3949ec3ba1f06df3dd2e5c00a
