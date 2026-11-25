From: "aksiksi" <aksiksi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sunshine: load uhid kernel module
Date: Wed, 25 Nov 2026 22:25:21 +0000
Message-ID: <593321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593321
X-GitHub-Login: aksiksi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `services.sunshine.enable = true`, Sunshine cannot emulate a PlayStation controller and silently falls back to an Xbox controller, so a DualSense Moonlight client loses its gyro/touchpad/adaptive-trigger buttons.

Root cause: nothing loads the `uhid` module by default. Until it loads, `/dev/uhid` is only the static node that kmod-static-nodes creates (`uhid c10:239`) with mode `root:root 0600`. Opening that node would normally autoload the module, but the permission check (EACCES) happens first, so it never loads. Sunshine's own udev rule (`60-sunshine.rules`) only matches `KERNEL=="uhid"` once the real device exists, so it never takes effect. The `uinput` rule in the same file carries `OPTIONS+="static_node=uinput"` and the module sets `hardware.uinput.enable = true`, so `uinput` works; `uhid` has neither.

Load `uhid` explicitly so its node becomes `root:input 0660` and Sunshine can create a PS5 controller. The moonshine module already does the same.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593321
base-commit: 6b70d204de0d00e673ecea4854453b7cffe8e0e4
