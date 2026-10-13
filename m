From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] openlogi: 0.6.25 -> 0.8.14
Date: Tue, 13 Oct 2026 19:34:43 +0000
Message-ID: <573733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573733
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AprilNEA/OpenLogi/compare/v0.6.25...v0.8.14
Changelog: https://github.com/AprilNEA/OpenLogi/releases/tag/v0.8.14

Supersedes #554233 (0.6.25 -> 0.7.1).

## What changes

The package follows upstream's own Linux package and macOS bundler:

- the GUI is `openlogi-desktop` (was `openlogi-gui`) and the Actions Ring helper `openlogi-overlay` is new; the four production binaries are built by name, skipping the dev-only mock
- gpui-component's themes come from AprilNEA/gpui-kit; the vendored assets symlink is gone
- Linux: indexed hicolor icon sizes; the overlay is wrapped like the desktop app; only GL, Vulkan and Wayland on the wrapper path; `openssl` dropped (TLS is rustls)
- macOS: the agent and the overlay are login-item helpers inside the app, the agent is registered through a bundled launch-agent plist, and the CLI ships inside the app. This bundles the darwin agent, as asked in #554233. Upstream stamps the minimum macOS version, the `openlogi://` URL type and the camera usage description into `Info.plist` after bundling; the package merges the same keys from a file with `PlistBuddy`, and sets `CFBundleVersion` to the version instead of cargo-bundle's build timestamp.
- tests: upstream's Linux selection. On darwin, 14 tests are skipped because they need a desktop session (WindowServer, HIServices, powerd) the sandbox lacks, and one of them hangs; upstream runs them on GUI runners.

This also fixes the aarch64-darwin build on master, broken since cargo-bundle 0.12 (f497d94574fb) rejects the flat `osx_*` keys ([Hydra](https://hydra.nixos.org/build/349220059)); 0.8.14 no longer has them.

On the arrayref supply-chain concern raised in #554233 ([RUSTSEC-2026-0260](https://rustsec.org/advisories/RUSTSEC-2026-0260.html)): `Cargo.lock` pins arrayref 0.3.9, which the advisory lists as unaffected; the compromised 0.3.10 was removed from crates.io.

## Commits

1. `openlogi: fix darwin build with cargo-bundle 0.12`: fixes 0.6.25 on its own
1. `openlogi: 0.6.25 -> 0.8.13`
1. `openlogi: move the darwin plists into files`: review feedback, no change to the bundle's keys
1. `openlogi: 0.8.13 -> 0.8.14`: drops the cargo-bundle fix, which upstream made unnecessary (AprilNEA/OpenLogi@b98fa46)

## Testing

- `nixpkgs-review` on 0.8.14: built on x86_64-linux, aarch64-linux and aarch64-darwin ([result](https://github.com/NixOS/nixpkgs/pull/573733#issuecomment-6222355100)); x86_64-darwin has no rebuilds.
- x86_64-linux: all tests pass, all four binaries are installed, `openlogi --version` reports 0.8.14; running on NixOS, the agent sees the Unifying receiver's devices and a Bluetooth headset.
- aarch64-darwin: built and tested on the review runner.
  - [x] By hand on the review runner, 0.8.14: the app's `Info.plist` carries `LSMinimumSystemVersion` 13.0, the `openlogi` URL scheme and the camera usage description; the helper plists are stamped with the version; the agent, started from the app, launches the overlay helper.

The code was understood and tested by myself, assisted by Claude Opus 5.5.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. Result: https://github.com/NixOS/nixpkgs/pull/573733#issuecomment-6222355100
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573733
base-commit: e4e358b4b11dc70283f5e0e600c16e4b116c461e
