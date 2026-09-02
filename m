From: "koyfm" <koyfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hyper-headset: init at 1.10.1
Date: Wed, 02 Sep 2026 17:16:13 +0000
Message-ID: <559213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559213
X-GitHub-Login: koyfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[HyperHeadset](https://github.com/LennardKittner/HyperHeadset) is a CLI and tray application for monitoring and managing HyperX headsets.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

The app uses mode 0666 for udev rules however the derivation rewrites the rules to use uaccess tag so that only the logged in user gets access via systemd-logind.
The rules file prefix is changed to 60- because the uaccess tag is used by systemd's 73-seat-late.rules.
[HYPERHEADSET_NO_AUTO_UDEV=1](https://github.com/LennardKittner/HyperHeadset/pull/61) is set to disable the app from trying to write the udev rules on its own (thanks @ch4og).
I verified the x86_64-linux build works on my HyperX Cloud III S Wireless (03f0:06be).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559213
base-commit: d6c1449bf05eeae0c455c3c6e3e9f0ab4285d8b1
