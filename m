From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.yt6801: build with kernelModuleMakeFlags
Date: Thu, 22 Oct 2026 17:00:27 +0000
Message-ID: <577453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577453
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without `kernelModuleMakeFlags`, the package's own `modules_install` call neither signs the module nor skips depmod. The output then lacks `yt6801.ko.cer` and contains a module index of its own (`lib/modules/*/modules.*`), so a NixOS system with `boot.extraModulePackages = [ yt6801 ]` fails to build its module tree:
```
cat: kernel/drivers/net/ethernet/motorcomm/yt6801.ko.cer: No such file or directory
```
This fixes the yt6801 part of #575192 and #576406. nixos-hardware adds the module for the TUXEDO InfinityBook Pro 14 Gen9 and Gen10 and the Pro 15 Gen10, so those systems are definitely affected.

I tested the following on x86_64-linux:

- `linuxPackages.yt6801` (6.18.58) and `linuxPackages_latest.yt6801` (7.3) build, and each output contains `yt6801.ko.xz` and `yt6801.ko.cer` and no `modules.*` files. Before the change, the 7.3 output had no `.ko.cer` and 10 `modules.*` files.
- `config.system.modulesTree` of a minimal NixOS configuration with `linuxPackages_latest` and `yt6801` in `boot.extraModulePackages` builds, and its `modules.dep` lists the module.
- On a TUXEDO InfinityBook Pro AMD Gen10 running Linux 7.3, the same change (as an overlay on nixos-unstable, plus `DEPMOD=true`, which the `master` branch now includes in `kernelModuleMakeFlags`) loads the module, and `eno1` appears.

I used Claude Code (Claude Opus 5.5) to find the cause, make the change, run the tests and draft this PR description (which I ended up using largely as-is, with minor wording changes). I reviewed and tested the change myself. The commit carries the `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/577453
base-commit: 0a81e883ac988bb6ed70d3e676e6fbd6e07c6ea7
