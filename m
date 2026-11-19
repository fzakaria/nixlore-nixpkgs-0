From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] amazon-ec2-utils: name EBS volumes with nvme-cli
Date: Thu, 19 Nov 2026 10:12:42 +0000
Message-ID: <590319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590319
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes the commits of #590246, #590219, #590244, #590320 and #590611, which should be merged first. The last 3 commits are new.

The udev rule that names EBS NVMe volumes `/dev/xvda`, `/dev/sdf` and so on now uses nvme-cli instead of the Python `ebsnvme-id`, so the rules no longer pull in Python.

- The rule runs `ebsnvme-bdev`, a bash helper around `nvme amzn id-ctrl`. It names disks and partitions as `ebsnvme-id -u` does, and only devices with Amazon's vendor ID. It calls its tools by store path because udev runs it without PATH, gives up after 60 seconds like `ebsnvme-id`, and logs what it read under the `ebsnvme-bdev` tag.
- `ebsnvme` and `ebsnvme-id` move to a new `tools` output, and `out` keeps the rules and their helpers. `meta.outputsToInstall` includes `tools`, so installing the package still puts them on PATH.
- `services.udev.packages` uses `lib.getBin`, which picks `out` here, so `services.udev.packages = [ pkgs.amazon-ec2-utils ]` keeps working.

`out`'s closure drops from 277.7 MiB to 138.5 MiB and has no Python. On the read-only erofs image without Nix from #590219, growpart is the only other Python user, and #590320 replaces it. With both PRs on top of #590219, that image goes from 1022.8 MiB to 887.7 MiB without Python. Master's default image keeps Python for nixos-rebuild-ng and others, and grows by 3.5 MiB for nvme-cli.

Tests:

- The install check runs shellcheck on the helper and runs it with an empty environment, as udev does. Against a fake `nvme`, it names `/dev/xvda` and `sdf`, refuses another vendor ID or an empty name, and gives up when `nvme` hangs.
- The new `nixosTests.ec2-image-nvme` boots from an EBS-model NVMe disk with a second one attached. The journal shows that udevd ran the helper on both disks and the root disk's first partition, and that nvme-cli read each controller. QEMU can't set Amazon's vendor ID or the device name field, so the install check covers the naming.
- `nixosTests.ec2-image` and `nixosTests.ec2-nixops` pass.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590319
base-commit: f9049db6bf22140acbba6eb6cff398f8c4a941b0
