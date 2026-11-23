From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/system76: sandbox the power daemon
Date: Mon, 23 Nov 2026 20:05:07 +0000
Message-ID: <592239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592239
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`system76-power.service` had no sandbox and scored 9.6 UNSAFE in `systemd-analyze security`. COSMIC enables it by default.

Add only the options that leave the daemon's hardware access alone. It still needs `root`, `/etc`, `/proc/sys`, `/sys`, `/dev` and module loading. The score drops to 5.2 MEDIUM.

Part of #377827

Assisted-By: Claude Opus 5.5

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ systemd-analyze security --offline=true $(nix-build system76-power-sandbox.nix -A unit --arg nixpkgs 'fetchTarball "https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz"' --no-out-link)/system76-power.service | tail -1
→ Overall exposure level for system76-power.service: 9.4 UNSAFE 😨

$ systemd-analyze security --offline=true $(nix-build system76-power-sandbox.nix -A unit --no-out-link)/system76-power.service | tail -1
→ Overall exposure level for system76-power.service: 5.2 MEDIUM 😐
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ nix-build system76-power-sandbox.nix -A test --no-out-link
/nix/store/dvrryls30p8lajglddzjfahlnnd17qy0-vm-test-run-system76-power-sandbox
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 592239 --no-shell --print-result

================================================================================
PR #592239: nixos/system76: sandbox the power daemon
================================================================================
Author: 81reap
Branch: 81reap:system76-power-sandbox -> NixOS:master
State: open
Status: Draft

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/592239
--------- Report for 'x86_64-linux' ---------
2 packages blacklisted:
nixos-install-tools tests.nixos-functions.nixos-test

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-592239-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 592239`
Commit: `64ad65a8ac77be2480ecf0ab318fb71cdfb9a05f`

---
### `x86_64-linux`
<details>
  <summary>⏩ 2 packages blacklisted:</summary>
  <ul>
    <li>nixos-install-tools</li>
    <li>tests.nixos-functions.nixos-test</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-592239-1/nixpkgs
```
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
```bash
$ nix-build -A nixosTests.cosmic --no-out-link
/nix/store/n09c07axn2vbir1bj2wbpny0d1aymnv6-vm-test-run-cosmic
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/592239
base-commit: a452dc2f5f4e02e92161c972d87844ea660a32bb
