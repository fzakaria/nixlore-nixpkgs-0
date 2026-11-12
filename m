From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nvidia: enable runtime PM on device add too
Date: Thu, 12 Nov 2026 08:47:06 +0000
Message-ID: <587067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587067
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fine-grained PRIME power management setup only sets `power/control=auto` for the dGPU from a udev rule matching `ACTION=="bind"`. If the NVIDIA driver is already bound by the time udev processes the device, that event is never seen, and coldplug only replays `ACTION=="add"`. The GPU then stays at `power/control=on`, never runtime-suspends, and keeps drawing power while idle.

Match `add` in the same rules so coldplug enables runtime PM as well.

Tested on an ASUS ROG Zephyrus GA402X (RTX 4090 Mobile) with the open kernel modules and `hardware.nvidia.prime.offload.enable = true`, `hardware.nvidia.powerManagement.finegrained = true`. Before the change the dGPU stayed `active` at `power/control=on`, idled at ~8 W / 61 °C and kept its fan at 3500 RPM after boot. With the change the rule also runs on coldplug add, the GPU suspends, and both fans stop.

This matches the symptom in #518773, where `power/control` stays `on` after boot even though the bind rule is present.

AI disclosure: the patch and this summary were prepared with OpenCode (DeepSeek V4.1 Flash) and reviewed and tested on the hardware above by the author. The commit carries an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/587067
base-commit: d0e5ebc6210884e4d98930cc7360b94bcfa90940
