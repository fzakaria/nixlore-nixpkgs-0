From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ucc: gate building NCCL on unsupported systems
Date: Fri, 16 Oct 2026 01:09:11 +0000
Message-ID: <574662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574662
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVIDIA does not support NCCL on pre-Thor Jetson devices (ie :: Jetson Orin and Jetson Xavier), so `cudaPackages.nccl` fails to evaluate and also fails downstream comusmers like `ucc` and `openmpi`.

Now we have an `enableNccl` flag that gates if NCCL is available, simmilar to how onnxruntime does. It is accessible via `--with-nccl`/`--without-nccl`.

Builds wihtout CUDA are unaffected.

Assisted-By: Claude-Code

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-build . -A ucc.dev --arg config '{ allowUnfree = true; cudaSupport = true; }' -o result-x86-cuda
/nix/store/glf2hf9ggsv73z8zc3nvs149mgzhk4by-ucc-1.9.0-dev
$ nix-build . -A ucc.dev -o result-plain
/nix/store/np0256f77b6skp2i5dhnwhraafr3xkjg-ucc-1.9.0-dev
```
  - [x] aarch64-linux (via qemu)
```bash
$ nix-build . -A ucc.dev --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }' -o result-orin
/nix/store/ggla511f9qijhgs1v307v7jf5ddyvpk4-ucc-1.9.0-dev
$ nix-build . -A openmpi --argstr system aarch64-linux --arg config '{ allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.7" ]; }' -o result-orin-openmpi
/nix/store/8fhvzcz93aipv90cpwxlqm2sia7xglv8-openmpi-5.0.11
```
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ ./result-x86-cuda-dev/bin/ucc_info -b | grep HAVE_NCCL_H
#define HAVE_NCCL_H               1
$ ./result-x86-cuda-dev/bin/ucc_info -c | grep -c UCC_TL_NCCL
7
$ ./result-orin-dev/bin/ucc_info -v | grep -o -- --without-nccl
--without-nccl
$ ./result-orin-dev/bin/ucc_info -c | grep -c UCC_TL_NCCL
0
$ ./result-plain-dev/bin/ucc_info -v | head -1
# UCC version=1.9.0 revision
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 574662 --eval local --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' -p ucc -p openmpi --no-shell --print-result

================================================================================
PR #574662: ucc: gate building NCCL on unsupported systems
================================================================================
Author: 81reap
Branch: 81reap:ucc-optional-nccl -> NixOS:master
State: open
Status: Draft

[...]

--------- Report for 'x86_64-linux' ---------
2 packages built:
openmpi ucc

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-574662-3/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574662 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --package openmpi --package ucc`
Commit: `e5d60b297ed77b55c35171a950033bcacfc5faeb`

---
### `x86_64-linux`
<details>
  <summary>✅ 2 packages built:</summary>
  <ul>
    <li>openmpi</li>
    <li>ucc</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-574662-3/nixpkgs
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574662
base-commit: 4d0d78acea8ae33ee1d6f7ff7272e4a4ccf9846f
