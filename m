From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/dms-shell: remove optional dependency options
Date: Mon, 14 Sep 2026 20:28:08 +0000
Message-ID: <563323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563323
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `programs.dms-shell` module currently exposes several options that primarily manage optional external dependencies:

* `enableVPN`
* `enableDynamicTheming`
* `enableAudioWavelength`
* `enableCalendarEvents`

These options mix dependency installation with DMS feature configuration. DMS handles feature and backend selection at runtime, while some dependencies are important parts of the default DMS experience.

This change replaces those feature-specific dependency toggles with a default package set. `matugen` and `cava` are included by default and can be excluded with `programs.dms-shell.excludePackages`. NetworkManager is no longer installed by the module, since networking backends are provided by the system and detected by DMS at runtime. Calendar backends are likewise selected in DMS rather than by the NixOS module.

The module also no longer enables `services.power-profiles-daemon` by default, leaving the choice of power profile provider to the system configuration.

As an example of the calendar changes, DMS now supports both Khal and DankCalendar as runtime-selectable backends, while [`dankcalendar` is being added to nixpkgs separately](https://github.com/NixOS/nixpkgs/pull/556440).

The removed options are kept as `mkRemovedOptionModule` entries with migration guidance.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563323
base-commit: 3ae588623b0b1fb4f4cf2e1b8f2bdec5cebde221
