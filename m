From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bluetooth: add "auto" option to powerOnBoot for persisting power state
Date: Fri, 03 Apr 2026 00:12:47 +0000
Message-ID: <506168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506168
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current [powerOnBoot](https://mynixos.com/nixpkgs/option/hardware.bluetooth.powerOnBoot) option only accepts true/false, where `false` simply skips powering on the adapter but does not actively power it off if firmware already enabled it, which is arguably confusing.

This change adds an "auto" option that saves the bluetooth power state on shutdown and restores it on boot, using a lightweight systemd oneshot service.

Extending the accepted values follows the `types.either types.bool (types.enum [ "auto" ])` pattern already used in other NixOS modules (e.g. [suricata](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/suricata/settings.nix#L648)), which allows us to stay backward compatible.

Note that the [current default](https://mynixos.com/nixpkgs/option/hardware.bluetooth.powerOnBoot) is `true`. In the long run it may make sense to set it to "auto", which probably reflects user expectations more closely.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/506168
base-commit: 51b0746455ccc0baace46003e0f552f9b553ea7f
