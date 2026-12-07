From: "r1w1s1" <r1w1s1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hyprgraphics: 0.6.0 -> 0.8.0
Date: Mon, 07 Dec 2026 20:33:31 +0000
Message-ID: <598915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598915
X-GitHub-Login: r1w1s1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

- Update hyprgraphics from 0.6.0 to 0.8.0.
- Add the new `giflib` dependency.
- Configure Fontconfig for the text rendering tests.
- Backport hyprwm/hyprlock@5a8cc099d6aa for compatibility with hyprgraphics 0.8.0, excluding the unrelated `flake.lock` changes.

Changelog: https://github.com/hyprwm/hyprgraphics/compare/v0.6.0...v0.8.0

## Testing

- All five hyprgraphics upstream tests passed.
- Patched hyprlock builds successfully against both hyprgraphics 0.6.0 and 0.8.0.
- `nixpkgs-review wip` on x86_64-linux: 28 packages built, 4 failed.

The following build failures were reproduced on the unmodified baseline (`07553f318423`):

- `hyprgrass`: wf-touch API incompatibility.
- `hyprsplit`: Meson source discovery issue.
- `hyprtasking`: Hyprland API incompatibility.
- `imgborders`: Hyprland rendering API incompatibility.

No known build regressions remain after applying the hyprlock backport.

Runtime testing has not been performed.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598915
base-commit: 16f0489681e0ee8d0fed4ba71b03d3e27120168a
