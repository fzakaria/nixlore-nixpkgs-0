From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/qt: link share/color-schemes into profiles
Date: Tue, 20 Oct 2026 07:28:28 +0000
Message-ID: <576269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576269
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Resolves #576268

Qt applications using the KDE platform theme resolve the color scheme named
in `kdeglobals` via `QStandardPaths::locate(GenericDataLocation,
"color-schemes/<name>.colors")`. The default `environment.pathsToLink` does
not include `/share/color-schemes`, so the `*.colors` files shipped by e.g.
`kdePackages.breeze` are never linked into the per-user or system profiles
that `QStandardPaths` searches. As a result `plasma-integration` falls back to
BreezeLight with a warning (`Could not find color scheme "BreezeDark" falling
back to BreezeLight`) and applications receive a light palette instead of the
configured one. `KColorSchemeModel` (the scheme picker in KDE Frameworks
applications) uses the same lookup and finds no schemes at all.

This adds `/share/color-schemes` to `environment.pathsToLink` in the `qt`
module (guarded by `qt.enable`), which links the directory into the profiles
whenever Qt platform integration is enabled. The module already pulls in
`plasma-integration` (via `platformPackages.kde`) and `breeze` (via
`stylePackages.breeze`), the consumer and the supplier of these files.

Verified on NixOS unstable (x86_64): with `qt.enable = true` and
`qt.platformTheme = "kde"`, the warning disappears and the configured
BreezeDark palette is applied, after adding this to a system configuration.
Details and the pre-fix verification are in the linked issue.

The alternative of adding the entry to the global `pathsToLink` defaults in
`nixos/modules/config/system-path.nix` was considered, but scoping it to
`qt.enable` avoids linking the directory on every installation including
headless servers.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. The commit carries an
      `Assisted-by:` trailer; this analysis and change were produced with
      significant help from an LLM-based coding assistant, reviewed and
      verified by the submitter (see the linked issue for the verification).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] `nixos-rebuild dry-build` on a system configuration with
        `qt.enable = true` and `qt.platformTheme = "kde"` succeeds; after
        applying the change to that system configuration, the warning is gone
        and the configured palette is used (verified manually).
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576269
base-commit: c748c722674bfd3ef3afd2163c2fb809556fff8b
