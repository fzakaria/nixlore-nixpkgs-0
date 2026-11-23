From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/system76-scheduler: sandbox the daemon
Date: Mon, 23 Nov 2026 20:43:19 +0000
Message-ID: <592250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592250
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`system76-scheduler.service` had no sandbox and scored 9.6 UNSAFE in `systemd-analyze security`. COSMIC enables it by default.

Add only the options that keep priority changes, the PipeWire watcher and bcc's execsnoop working. The score drops to 5.2 MEDIUM.

Part of #377827

Assisted-By: Claude Opus 5.5

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$  systemd-analyze security --offline=true $(nix-build system76-scheduler-sandbox.nix -A unit --arg nixpkgs 'fetchTarball "https://github.com/NixOS/nixpkgs/archive/9861f4a9fe3d.tar.gz"' --no-out-link)/system76-scheduler.service | tail -1
→ Overall exposure level for system76-scheduler.service: 9.4 UNSAFE 😨

$ systemd-analyze security --offline=true $(nix-build system76-scheduler-sandbox.nix -A unit --no-out-link)/system76-scheduler.service | tail -1
→ Overall exposure level for system76-scheduler.service: 5.2 MEDIUM 😐
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ nix-build system76-scheduler-sandbox.nix -A test --no-out-link
/nix/store/nk43zbk9gpd055lbhp5fbfa23wwqa9v6-vm-test-run-system76-scheduler-sandbox
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 592250 --no-shell --print-result -p system76-scheduler

================================================================================
PR #592250: nixos/system76-scheduler: sandbox the daemon
================================================================================
Author: 81reap
Branch: 81reap:system76-scheduler-sandbox -> NixOS:master
State: open

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/592250
--------- Report for 'x86_64-linux' ---------
1 package built:
system76-scheduler

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-592250-2/logs

error: build log of '/nix/store/cl8b1976d9l2m3n0h8d1fz4q0znqss4n-system76-scheduler-2.0.2-unstable-2026-07-22.drv^*' is not available
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
Command: `nixpkgs-review pr 592250 --package system76-scheduler`
Commit: `1c11911a7db602c7e1272b377245bfa2a0ccab31`

--
### `x86_64-linux`
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>system76-scheduler</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-592250-2/nixpkgs
```
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
```bash
$ nix-build -A nixosTests.cosmic --no-out-link
/nix/store/vg9bi224yqxb4hxhamkdhrsxy0pi3c9v-vm-test-run-cosmic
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
GitHub: https://github.com/NixOS/nixpkgs/pull/592250
base-commit: d3342c56d3a959bab63e21778d08d05b3ab7b88b
