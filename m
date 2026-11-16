From: "chatziko" <chatziko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lib/qemu-common: disable the HPET on x86_64-linux guests
Date: Mon, 16 Nov 2026 21:01:19 +0000
Message-ID: <589172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589172
X-GitHub-Login: chatziko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default QEMU options (selected for extreme compatibility) have HPET enabled. However, QEMU's emulated HPET runs a 1 kHz legacy tick that the guest never uses (it's on kvm-clock), costing ~1000 main-loop wakeups/s per VM. How much CPU is wasted depends on the host, on a modern Ryzen the penalty is modest (but real), while on an older  i7-8559U  the penalty is pretty significant. Experiments are below, using an idle one-node `runNixOSTest` VM over 60 s, on nixpkgs 26.05 with qemu 10.2.2, comparing the default against `-machine hpet=off`:

| Host | vCPUs | qemu CPU, HPET on → off | qemu main-thread wakeups/s, on → off |
|---|---|---|---|
| Ryzen 9 7900X | 1 | 1.3–1.4% → 0.7–0.8% of a core | ~1030 → ~27 |
| i7-8559U | 1 | 14.0–15.2% → 3.4–3.7% | ~1024 → ~27 |

This tiny PR sets `hpet=off` by default, which saves a ton of wakeups for no real loss at all. Note that `hpet=off` is a widely used modern default, for instance both virt-manager ([virtinst/domain/clock.py](https://github.com/virt-manager/virt-manager/blob/bac5379d085219457a39c5e7c2a5855919d58ef8/virtinst/domain/clock.py#L55-L76)) and Proxmox ([Cfg2Cmd/Timer.pm](https://github.com/proxmox/qemu-server/blob/379d91064b4c24c3370a0f6f04d2505b2eb3128d/src/PVE/QemuServer/Cfg2Cmd/Timer.pm#L21-L26)) use it.

In the unlikely case that users do want HPET, they can still enable it with `virtualisation.qemu.options = [ "-machine" "hpet=on" ]`.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [X] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/589172
base-commit: dee89c3d8a11448cfe09287533d9443b36f003fb
