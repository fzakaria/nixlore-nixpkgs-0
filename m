From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/test-driver: fix VM startup in large tests, port to `selectors`, improve logging
Date: Sat, 24 Oct 2026 22:07:30 +0000
Message-ID: <578536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578536
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on #577715, but fixes the issue of not all QEMU instances starting up in tests with many machines.

I suggest reviewing commit-by-commit.

Tested by running the nixos-test-driver suite, nginx, pkgs.systemd.tests, the `qemu-*` vm-tests and switchTest.

###### Benchmarks

Done via`nix-build --check` on VM tests.
`upstream/staging-nixos`:

| | `nixosTests.nginx` | `nixosTests.systemd` | `nixosTests.simple-vm` | `nixosTests.switchTest` | `nixosTests.systemd-networkd` | `nixosTests.openssh` |
| --- | --- | --- | --- | --- | --- | --- |
| Min | 26.365 | 83.461 | 18.306 | 104.762 | 21.85 | 87.201 |
| Max | 29.427 | 90.619 | 20.519 | 124.285 | 23.014 | 90.038 |
| Mean | 27.902 | 86.138 | 19.308 | 111.454 | 22.434 | 88.825 |

This branch:

| | `nixosTests.nginx` | `nixosTests.systemd` | `nixosTests.simple-vm` | `nixosTests.switchTest` | `nixosTests.systemd-networkd` | `nixosTests.openssh` |
| --- | --- | --- | --- | --- | --- | --- |
| Min | 26.629 | 85.869 | 18.809 | 101.936 | 22.99 | 89.352 |
| Max | 28.894 | 90.087 | 20.603 | 107.719 | 24.142 | 91.846 |
| Mean |  27.901 | 87.383 | 19.422 | 106.089 | 23.438 | 90.147 |

Short of the switchTest, there's a slight increase in execution time, that I still consider negligible though.

----

cc @mweinelt @k900
cc @NixOS/test-driver
cc @nikstur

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578536
base-commit: 3bb11726eb581e106e374f37e085ac7ef0f00eb2
