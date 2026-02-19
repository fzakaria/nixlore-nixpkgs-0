From: "niels" <niels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] bequiet-udev-rules: init at 0-unstable-2026-02-19; nixos/hardware: init bequiet (udev rules for bequiet peripherals [mice and keyboards])
Date: Thu, 19 Feb 2026 18:08:38 +0000
Message-ID: <492195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492195
X-GitHub-Login: niels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `bequiet-udev-rules` package introduced in this PR adds udev rules tagging bequiet devices with `uaccess`. This allows logged in users to administer their devices through the https://iocenter.bequiet.com/ web application.

The rules have been sourced from https://iocenter.bequiet.com/update-udev.sh. The only modification is the removal of the `plugdev` group, which doesn't exist on NixOS.

The user is instructed to add these rules when they open the aforementioned web application without first having added the rules:

https://github.com/user-attachments/assets/a754bddf-a52c-4ba0-b734-42582fca0b2c

The package has been modelled after the existing `wooting-udev-rules` package.

Additionally, the PR introduces a new `hardware.bequiet` module. For now, this module can only be enabled, which in turn installs the bequiet-udev-rules package. This module, too, has been modelled after the existing wooting module.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/492195
base-commit: e69fdcc12b65ac4594f920ae7c127a47753391c3
