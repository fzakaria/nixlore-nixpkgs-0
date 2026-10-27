From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] aws-ofi-nccl: 1.21.1 -> 1.22.0
Date: Tue, 27 Oct 2026 21:51:09 +0000
Message-ID: <579809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579809
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **aws-ofi-nccl: 1.21.1 -> 1.22.0**
  - Changelog: https://github.com/aws/aws-ofi-nccl/releases/tag/v1.22.0
- **aws-ofi-nccl: drop unused build inputs**
- **aws-ofi-nccl: run upstream unit tests**
  - 21 of 22 pass. gdrcopy skips because it needs a GPU.
- **aws-ofi-nccl: only update to stable releases**
- **aws-ofi-nccl: limit platforms to Linux**
  - The plugin needs CUDA and libfabric's rdma-core providers, which nixpkgs only has on Linux.
- **aws-ofi-nccl: add _81reap as maintainer**
  - aws-ofi-nccl is a network plugin for NCCL, and I am working on NCCL support in the CUDA package sets.

Assisted-by: Claude Opus 5.5

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-build -A aws-ofi-nccl --arg config '{ allowUnfree = true; }'
/nix/store/8m2x7p1bs202hgml63fj5da5fjx9yqys-aws-ofi-nccl-1.22.0
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ ls result/lib
libnccl-net.la  libnccl-net-ofi.la  libnccl-net-ofi.so  libnccl-net.so  libnccl-ofi-tuner.la  libnccl-ofi-tuner.so  libnccl-tuner-ofi.la  libnccl-tuner-ofi.so

$ nix log ./result | sed 's/\x1b\[[0-9;]*m//g' | grep -E '^(SKIP|FAIL|ERROR): |^# [A-Z]+:'
SKIP: gdrcopy
# TOTAL: 22
# PASS:  21
# SKIP:  1
# XFAIL: 0
# FAIL:  0
# XPASS: 0
# ERROR: 0
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 579809 --extra-nixpkgs-config '{ allowUnfree = true; }' --no-shell --print-result

================================================================================
PR #579809: aws-ofi-nccl: 1.21.1 -> 1.22.0
================================================================================
Author: 81reap
Branch: 81reap:aws-ofi-nccl-1.22.0 -> NixOS:master
State: open
Status: Draft

[...]

--------- Report for 'x86_64-linux' ---------
1 package built:
aws-ofi-nccl

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-579809-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579809 --extra-nixpkgs-config '{ allowUnfree = true; }'`
Commit: `4ed82e826bff143dfc1254fc5d917f780cf6d09b`

---
### `x86_64-linux`
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>aws-ofi-nccl</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-579809-1/nixpkgs
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579809
base-commit: 58e7fa6aa724ccebb4fa4c0dbf8574afb4c36bcb
