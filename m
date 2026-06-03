From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/btrfs: add services.btrfs.autoReclaim option
Date: Wed, 03 Jun 2026 13:17:40 +0000
Message-ID: <527555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527555
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btrfs uses fixed-size chunks for storing data and metadata. On write-heavy and file-churn systems like NixOS (due to frequent `/nix/store` generation creation and garbage collection), metadata or data blocks can easily become stranded with small amounts of actual data, [eventually leading to `No space left on device` (ENOSPC) lockups](https://discourse.nixos.org/t/no-space-on-btrfs-although-there-is-plenty-of-free-disk-space/76669?u=yajo), even when the drive reports plenty of physical free space.

While scheduled btrfs balances (e.g., cron/systemd timers) provide a blind, periodic workaround, modern Linux Kernels (>= 5.19) introduce a native, reactive approach via the `bg_reclaim_threshold` sysfs interface. This feature automatically relocates mostly empty chunks in the background as soon as they fall below a specific usage threshold.

This PR introduces a native NixOS service module option to easily configure this kernel-level behavior via systemd-tmpfiles rules (applied at boot and re-applied on every system switch), ensuring an automated, non-blocking, and UUID-agnostic way to maintain Btrfs health. A `dynamicReclaim` boolean—enabled by default on kernels 6.11 and later—lets the kernel compute the threshold by itself from space pressure; otherwise the fixed thresholds apply (10% data / 50% metadata, kernel >= 5.19).

Assisted-by: Goose + GLM 5.3 Flash

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/527555
base-commit: a09d049f6987f8bb8980e17d8733db2dbbb66257
