From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] framework-settings: init at 1.0.0
Date: Sun, 01 Nov 2026 06:04:13 +0000
Message-ID: <581660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581660
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds [framework-settings](https://github.com/flamingspaz/framework-settings) as a new package. This package provides a KCM (for KDE Plasma) and standalone app to configure a number of hardware settings for various [Framework](https://frame.work/) laptops not otherwise exposed (or at least not easily accessible). Both the KCM and standalone app are built by the same CMake project, so I have them both built (by default) in the same package, and have arguments that allow for explicitly enabling or disabling either.

Editing the hardware settings requires root permissions, so this project includes a dbus daemon to allow the app / KCM to run with normal user permissions. Since the daemon is written in rust, while the KCM and app are written in C++, it's best to make the daemon its own derivation (using `buildRustPackage`). [There was some discussion of splitting the daemon into a separate repository](https://github.com/flamingspaz/framework-settings/pull/9#issuecomment-6013776084), in which case it could be a good idea to give the daemon its own root-level attribute. In the meantime, however, since there aren't any other projects using the daemon and the daemon shares a source repository with the KCM and app, it's easier to define it as a `passthru` attribute, as I've done here.

Since setting up the daemon on NixOS requires setting up the dbus and systemd services, I also added a NixOS module to simplify the process. This allows for installing the KCM, app, and daemon by simply adding `programs.framework-settings.enable = true` to your system config.

The package definitions and nixos module here are very closely based on [the project's flake definitions](https://github.com/flamingspaz/framework-settings/tree/main/packaging/nix), which were primarily written by me and @halfcyan. (The git history also shows @flamingspaz with Claude making changes, but other than adding `kirigami` as a standalone app dependency, the changes are limited to bumping the version number each release.) @halfcyan If you wouldn't mind, please review this PR, and if you're ok with it, give your approval for this (especially since the project repo's license differs from this repo's license).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581660
base-commit: c5de6cfd75481e8ede5102859d076d989704e9af
