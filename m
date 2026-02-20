From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] sddm themes: avoid .dev outputs propagation
Date: Fri, 20 Feb 2026 02:20:37 +0000
Message-ID: <492336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492336
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multi-output Qt/KDE packages default to their `-dev` output when used in `propagatedBuildInputs` without an explicit output selector. This causes SDDM theme packages to drag `-dev` outputs (and their transitive build-time deps) into the system closure unnecessarily.

Fix by explicitly selecting `.out` on all Qt/KDE deps. Also switch themes using `propagatedUserEnvPkgs` or manual `nix-support/propagated-user-env-packages` to `propagatedBuildInputs` so deps correctly flow through the SDDM wrapper's `extraPackages → buildInputs → wrapQtAppsHook` path.

| Package | Change |
|---|---|
| **catppuccin-sddm** | `.out` on `propagatedBuildInputs`, removed redundant `postFixup` |
| **catppuccin-sddm-corners** | `propagatedUserEnvPkgs` → `propagatedBuildInputs` with `.out` |
| **where-is-my-sddm-theme** | `propagatedUserEnvPkgs` → `propagatedBuildInputs` with `.out` |
| **elegant-sddm** | Added `.out` to `propagatedBuildInputs` |
| **sddm-chili-theme** | Added `.out`, removed redundant `postFixup` |
| **sddm-sugar-dark** | `buildInputs` → `propagatedBuildInputs` with `.out` |
| **utterly-nord-plasma** | `propagatedUserEnvPkgs` → `propagatedBuildInputs` with `.out`, added `dontWrapQtApps`, trimmed deps to actual QML imports |
| **nordic** | `propagated-user-env-packages` → `propagated-build-inputs` with `.out` in `postFixup` |

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/492336
base-commit: d0eea37ff602cc56e929e809aeaa34e0e5e6eb91
