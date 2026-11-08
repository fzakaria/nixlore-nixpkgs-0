From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dux-files: revert to upstream systemd unit
Date: Sun, 08 Nov 2026 22:33:34 +0000
Message-ID: <585153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585153
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to #576721

Even though we do not explicitly declare `systemd.packages = [ cfg.package ];`, enabling `programs.dux-files.portal` adds cfg.package to xdg.portal.extraPortals. The NixOS XDG portal module then propagates these packages to systemd.packages, exposing the packaged dfiles.service to the systemd user instance.

When the NixOS module also defines systemd.user.services.dfiles, NixOS creates a drop-in file for the existing packaged unit instead of replacing it. Because the module redefines ExecStart= without clearing the previous value first, both commands are included in the effective unit. Since systemd disallows multiple ExecStart= entries for a Type=simple service, the unit fails to start.

Furthermore, systemd dependency directives like After= and PartOf= cannot be reset in drop-ins—they are strictly additive. As a result, the module cannot override the upstream unit's declared dependencies, meaning the configurable target only affects WantedBy rather than providing full control over session dependencies.

Until a proper way is found, revert to the simpler upstream approach.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585153
base-commit: 0e57a5f98be92e599ebd212a39cc16be109ce52f
