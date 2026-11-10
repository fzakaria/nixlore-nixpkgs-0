From: "TorosFanny" <TorosFanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Gnome extensions gnome51
Date: Tue, 10 Nov 2026 00:56:52 +0000
Message-ID: <585816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585816
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update three extensions whose packaged versions do not declare GNOME 51 support:

- `gnomeExtensions.argos`: `50` -> `50-unstable-2026-10-19`. Pin upstream commit `b479bdd5858655652897b91debaf927b56df8022`, which includes GNOME 51 support. Upstream has not published a GNOME 51 tag.
  - https://github.com/p-e-w/argos/compare/GNOME-50...b479bdd5858655652897b91debaf927b56df8022
- `gnomeExtensions.clipboard-indicator`: `71` -> `72`. Includes fixes for GNOME 51 API changes.
  - https://github.com/Tudmotu/gnome-shell-extension-clipboard-indicator/compare/v71...v72
- `gnomeExtensions.bing-wallpaper-changer`: `53` -> `54`.
  - https://github.com/neffo/bing-wallpaper-gnome-extension/releases/tag/v54

For the two automatically packaged extensions, use their releases from extensions.gnome.org, not GitHub source overrides. Their GNOME 49 and 50 entries are updated and GNOME 51 entries are added. No unrelated extensions are updated.

The two version maps, hashes and pinned metadata were generated with the existing `generate_extension_versions` and `serialize_extensions` functions in `update-extensions.py`, using the extension-info API for just these two UUIDs.

### Validation

Successfully built on x86_64-linux:

```console
nix-build . --no-out-link -A gnomeExtensions.argos -A gnomeExtensions.clipboard-indicator -A gnomeExtensions.bing-wallpaper-changer
python3 -m unittest pkgs/desktops/gnome/extensions/update-extensions.py
git diff --check
```

Additional Python assertions verified that only the two intended extension version maps changed, the pinned metadata matches each UUID/version/Shell version, and all three build outputs contain the extension entrypoint and declare GNOME 51 support. The two extensions with settings have compiled schemas.

On the contributor's GNOME Shell 51.0 desktop, the same upstream versions installed previously through local overrides are reported as ACTIVE. The exact newly built Nixpkgs outputs have not been installed for interactive testing, and the NixOS VM test and nixpkgs-review have not been run.

### AI assistance disclosure

Prepared with Copilot SDK in VS Code, using Copilot Fusion (model name reported by the contributor). AI assistance was used for research, the targeted update-script wrapper, the Argos package edit, validation assertions, commit messages and this PR description. The contributor reviewed and approved the changes before submission.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585816
base-commit: 81e16589d2f224cf53c907b66aa11487521e7405
