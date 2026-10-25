From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tuxedo-rs: 0.3.1 -> 0.3.2
Date: Sun, 25 Oct 2026 12:32:17 +0000
Message-ID: <578782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578782
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tailord 0.3.1 detects only one of the two fans on the TUXEDO InfinityBook Pro AMD Gen9 and Gen10 (model ID `26`), so the second fan stays idle. Since tuxedo-drivers 4.22.0, the driver writes a base speed of `1` to both fan tables when software takes over the fans, and with the second fan left at that speed, the embedded controller asserts `PROCHOT` under load and holds the CPU at its lowest clock.

Once #577948 updates tuxedo-drivers from 4.20.1 to 4.25.0, the `PROCHOT` issue will affect these laptops when they run tailord. Details can be found in https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers/-/work_items/405 and #576266.

Upstream fixed the fan detection in AaronErhardt/tuxedo-rs#184 and AaronErhardt/tuxedo-rs#185 and released it in tailor 0.3.2, so this PR updates tuxedo-rs to that release. The `tailor-v0.3.2` tag is main at `74bbabe` plus the release commit. Since 0.3.1 from April 2024, it also brings charging profiles in `tuxedo_sysfs`, a minimum fan speed in tailord that now starts at 75 °C and reaches 100% at 95 °C (previously 50 °C and 100 °C), a fix for profiles without an LED mode, and dependency updates.

I tested this on an InfinityBook Pro AMD Gen10 with Linux 7.3 and tuxedo-drivers 4.25.0, with main at `74bbabe` (the same code as this release) on nixos-unstable:

- `tailor_hwcaps` reports `Number of fans: 2` (1 with 0.3.1), and both fans run.
- A four-thread load holds about 4.5 GHz at 45 W and 90 °C, with no `PROCHOT`. With the unchanged 0.3.1, the same load drops every core to about 610 MHz within 15 seconds.

The 0.3.2 build reports `tailor 0.3.2`, and `versionCheckPhase` passes when enabled.

Note that tailor-gui shares the source, so its `cargoDeps` hash changes as well, and it builds without errors. Its `version` in nixpkgs is still 0.2.3, while the version in its `Cargo.toml` has been 0.2.5 since tuxedo-rs 0.3.1. So that mismatch predates this PR, and since tailor-gui currently has no maintainer and I do not use it, I did not change it.

I used Claude Code (Claude Opus 5.5) to find the cause, write the change, run the builds and tests, and draft this PR description (I ended up using it largely as-is, with some minor wording changes). I also reviewed and tested the change myself. The commit carries the `Assisted-by:` trailer.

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
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578782
base-commit: 93c04753d3b786442155a6bcb44342a93fc64aec
