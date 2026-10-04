From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flightdeck: fix schema search paths on NixOS
Date: Sun, 04 Oct 2026 19:35:52 +0000
Message-ID: <570251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570251
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FlightDeck searches for its schema files (`caelestia_variables.json`, `options.json`, `hyprland_options.json`, and plugin definitions) in `/usr/share/flightdeck` and `appDir + "/../data/schema"`.

On NixOS:
- CMake installs the schemas into `${out}/share/flightdeck/schema`.
- `/usr/share/flightdeck` does not exist.
- `appDir + "/../data/schema"` does not exist (installed in `share/`, not `data/`).

Because no schemas were located at runtime:
1. `CaelestiaVars` loaded zero variable schema definitions, causing `formatLua()` to iterate through an empty sections list and wipe `~/.config/caelestia/hypr-vars.lua` with an empty table (`return {}`) upon closing or saving settings.
2. `HyprlandSchema` loaded zero options, preventing FlightDeck from parsing existing values or applying setting modifications correctly.

This fix:
- Patches the schema search path in `caelestiavars.cpp` and `hyprlandschema.cpp` to point to `$out/share/flightdeck` via `postPatch`.
- Symlinks `$out/share/flightdeck` to `$out/data` in `postInstall` to satisfy relative fallback paths.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570251
base-commit: 63a225d7ad2dcaf63d7bced653a7d698cf66f72c
