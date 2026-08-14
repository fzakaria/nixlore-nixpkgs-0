From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/qemu-vm: 9p -> virtiofs
Date: Fri, 14 Aug 2026 20:41:53 +0000
Message-ID: <552774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552774
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using virtiofs instead of 9P can give us massive performance boosts (especially for more complex tests). In the best case that I have benchmarked the test is almost 50% faster. Please see the benchmark section for more details.

I successfully ran all `systemd.nixosTests`, all `qemu-vm-*` tests and `nixos/release-small` tests (~120 tests).

## Benchmarks

All benchmarks
`nixosTests.simple-vm`

| Branch | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `master` | 18.172 ± 0.908 | 16.971 | 20.023 | 1.00 ± 0.07 |
| `virtiofs` | 18.106 ± 0.894 | 16.184 | 19.271 | 1.00 |

`nixosTests.systemd`

| Branch | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `master` | 81.203 ± 1.495 | 79.448 | 84.075 | 1.10 ± 0.04 |
| `virtiofs` | 73.871 ± 2.443 | 69.596 | 77.700 | 1.00 |

`nixosTests.switchTest`

| Branch | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `master` | 272.757 ± 2.953 | 268.665 | 279.877 | 1.44 ± 0.02 |
| `virtiofs` | 189.598 ± 0.804 | 188.175 | 191.007 | 1.00 |

`nixosTests.systemd-network`

| Command | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `master` | 27.423 ± 2.516 | 25.605 | 34.382 | 1.08 ± 0.10 |
| `virtiofs` | 25.407 ± 0.605 | 24.185 | 26.238 | 1.00 |

`nixosTests.postgresql.postgresql.postgresql_18.postgresql-backup-all`

| Command | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `master` | 46.737 ± 1.545 | 45.031 | 50.475 | 1.14 ± 0.05 |
| `virtiofs` | 41.164 ± 0.960 | 40.013 | 43.197 | 1.00 |

`nixosTests.garage_2.with-3node-replication`

| Command | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `master` | 32.814 ± 2.803 | 30.891 | 40.080 | 1.11 ± 0.10 |
| `virtiofs` | 29.595 ± 0.556 | 28.777 | 30.448 | 1.00 |

`nixosTests.nginx`

| Command | Mean [s] | Min [s] | Max [s] | Relative |
|:---|---:|---:|---:|---:|
| `master` | 26.674 ± 0.804 | 25.402 | 27.740 | 1.15 ± 0.06 |
| `virtiofs` | 23.255 ± 1.016 | 21.767 | 24.928 | 1.00 |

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552774
base-commit: fb5f53910bf8d72dd60059b6c5f328758eb67f09
