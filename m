From: "CarsonF" <CarsonF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] klipper-flash: match flashUsbSupportedBoards by prefix, not exact value
Date: Fri, 21 Aug 2026 03:52:32 +0000
Message-ID: <554915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554915
X-GitHub-Login: CarsonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: `stm32g0b1` check now corrected to match `stm32g0b1xx`

#524434 added support for AVR boards, and started checking board names to determine if `flash_usb.py` should be used.
`flashUsbSupportedBoards` only lists the bare family prefixes,
but Kconfig defines `CONFIG_MCU` with extra suffix characters beyond the board family name (e.g. "stm32g0b1xx", "rp2040", "lpc1768").

So I swapped `elem`'s exact match with `lib.hasPrefix` to fix.
This follows the same logic that `flash_usb.py` uses ([`mcutype.startswith(prefix)`](https://github.com/Klipper3d/klipper/blob/master/scripts/flash_usb.py#L377-L378)).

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/554915
base-commit: 48ff2bf32338a58056cca6ae6780db4aeed58900
