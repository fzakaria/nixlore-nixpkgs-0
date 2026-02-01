From: "victorluft" <victorluft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pam_u2f: fix usage with polkit 127
Date: Sun, 01 Feb 2026 21:36:30 +0000
Message-ID: <486044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486044
X-GitHub-Login: victorluft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

polkit 127 switched to socket activation and a systemd unit for running polkit-agent-helper instead of SUID binaries, which broke at least pam_u2f and possibly other less commonly used pam modules that interact with hardware.

this PR adds a systemd service override for the polkit-agent-helper@ unit when both security.pam.u2f and security.polkit are enabled.

It makes the following changes:
* `PrivateDevices` set to false, `DeviceAllow` includes `char-hidraw rw`: this allows access to the hidraw device for a yubikey or other fido token.
* `DeviceAllow` includes `/dev/urandom r`: this allows pam_u2f to generate the fido challenge
* `ProtectHome` set to `read-only`: this is necessary in the default config, when the file used for keys is at `$XDG_CONFIG_HOME/.config/Yubico/u2f_keys`. If preferred, I could probably come up with something where this is changed iff either settings.authfile is unset (resulting in this default) or is set to something that's a subdirectory of /home, though that last might be difficult to detect
* `StandardError` set to `journal`: the default is inherit; if pam_u2f outputs to stderr (or if pscslite which it calls does), this results in both polkit agents I tested (hyprpolkitagent & KDE's) interpreting the unexpected output as the PAM module failing, and then re-executing it repeatedly in a moderately tight loop, which breaks the authentication flow somewhat.

I'm not sure the level of "why is this here" inline documentation that's expected, but happy to add that if relevant. I'm also not sure the mkForce is the correct approach, so happy to change any of that to whatever's idiomatic.

I suspect that the `StandardError=journal` change is likely to result in other less commonly used pam modules breaking with polkit in a similar way, so it may be worthwhile to add that as an override in security.polkit instead? happy to do that in a separate commit if desired.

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
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

- [x] tested that these changes are only applied iff security.pam.u2f and security.polkit are enabled, and validated functionality in multiple polkit agents without further changes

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
GitHub: https://github.com/NixOS/nixpkgs/pull/486044
base-commit: d7922c9d62c9b1332e7a1d3f94450a6692a9c8db
