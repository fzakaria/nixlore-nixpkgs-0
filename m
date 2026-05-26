From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] klipper-flash: support can bus flashing, support flashing avr mcus
Date: Tue, 26 May 2026 12:57:30 +0000
Message-ID: <524434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524434
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the `klipper-flash` utility script only supports using the `flash_usb.py` script, which intern only supports a [limited set of mcus](https://github.com/Klipper3d/klipper/blob/4bc56464f9596bbacd31ef38dd360497ce00baf9/scripts/flash_usb.py#L345-L354). Notably, common avr mcus like the ATmega2560 used by most RAMPS boards, are not currently supported. This adds support for those mcus.

Additionally, this also adds support for flashing klipper over CAN for mcus using the [katapult](https://github.com/Arksine/katapult) bootloader. The [`flash_can.py`](https://github.com/Klipper3d/klipper/blob/master/lib/katapult/flashtool.py) script (recently renamed to `flashtool.py`) required for this is already present in klippers `$src` and is added to the `$out/lib/scripts` during install.

Depends on #508693, as the `lib/canboot/flash_can.py` -> `lib/katapult/flashtool.py` update is not part of the current klipper version on master.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/524434
base-commit: 71eaeded152872b4d290394755aa7b5b793bfce5
