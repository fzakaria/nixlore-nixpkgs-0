From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opensplat: drop dependencies vendored upstream since 1.2.0
Date: Mon, 07 Dec 2026 23:55:26 +0000
Message-ID: <599017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599017
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenSplat 1.2.0 copies nlohmann_json, nanoflann, cxxopts, glm, zlib and zstd into its vendor directory. Remove these unused inputs and the FETCHCONTENT flag that CMake now reports as unused.

See https://github.com/WebODM/OpenSplat/pull/244

Assisted-By: Claude Code Opus 5.5

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-build -A opensplat --arg config '{ allowUnfree = true; cudaSupport = true; }'
/nix/store/s4hr9hsaq8d2jhjinas05vma6qcxfyai-opensplat-1.2.2

$ nix-build -A opensplat
/nix/store/y7pa5a23vh5zpj3fpw8s3007dcmarvbl-opensplat-1.2.2
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
# banana sample dataset from the upstream README, read as a zip (vendored miniz/zstd since 1.2.0)
$ curl -sL -o banana.zip 'https://drive.usercontent.google.com/download?id=1mUUZFDo2swd6CE5vwPPkjN63Hyf4XyEv&export=download&confirm=t'

# CUDA build on an RTX 4000 SFF Ada
$ ./result/bin/opensplat --version
1.2.2

$ ./result/bin/opensplat banana.zip -n 100 -o banana.ply
Using CUDA
Extracting [...]/banana.zip to [...]/opensplat-f690ca21
Reading 14241 points
Preprocessing images 14/14
Step 10: 0.202607 [10%]
[...]
Step 100: 0.117238 [100%]
Wrote banana.ply

# CPU build
$ ./result/bin/opensplat banana.zip -n 10 -o banana.ply
Using CPU
Extracting [...]/banana.zip to [...]/opensplat-f690ca21
Reading 14241 points
Preprocessing images 14/14
Step 1: 0.236334 [10%]
[...]
Step 10: 0.221246 [100%]
Wrote banana.ply
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 599017 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }' --no-shell --print-result

================================================================================
PR #599017: opensplat: drop dependencies vendored upstream since 1.2.0
================================================================================
Author: 81reap
Branch: 81reap:opensplat-drop-vendored-deps -> NixOS:master
State: open
Status: Draft

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/599017
--------- Report for 'x86_64-linux' ---------
1 package marked as broken and skipped:
opensplatWithRocm

1 package built:
opensplat

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-599017-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599017 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `f5d1dbde80c468e9aa6e032efba959419aa90f4c`

---
### `x86_64-linux`
<details>
  <summary>⏩ 1 package marked as broken and skipped:</summary>
  <ul>
    <li>opensplatWithRocm</li>
  </ul>
</details>
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>opensplat (opensplatWithCuda)</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-599017-1/nixpkgs
```
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/599017
base-commit: 024a52c96036b87a1ef64cf7fa13f9afc187cb33
