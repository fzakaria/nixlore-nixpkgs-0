From: "tallesCoelho" <tallesCoelho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vial: restrict hidraw access to Vial devices
Date: Wed, 23 Sep 2026 00:09:58 +0000
Message-ID: <566044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566044
X-GitHub-Login: tallesCoelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `udev` rule currently matches all `hidraw` devices with `MODE="0666"`, which grants read/write access to any HID device, not just Vial keyboards. Vial firmwares expose a specific serial that lets the rule target only the intended device, as documented [here](https://get.vial.today/manual/linux-udev.html#universal-vial-udev-rule).

Users who need broader access (e.g. running VIA firmware alongside Vial) can use the more permissive rule from the [VIA package](https://github.com/NixOS/nixpkgs/blob/ed604be0c59afab23442bfca6347c427b09bb758/pkgs/by-name/vi/via/package.nix#L33) instead.

Note: this can be a breaking change for existing VIA users, so I don't plan to backport it. Let me know if I need to mention this change anywhere (e.g. release notes).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566044
base-commit: b8aecab92645629200965a5b50f91dcb2ef84bc0
