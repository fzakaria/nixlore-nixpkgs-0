From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python313Packages.nvidia-dali: add clang stub generator
Date: Mon, 16 Nov 2026 00:55:26 +0000
Message-ID: <588831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588831
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [DALI build runs its stub generator with a bare `python`](https://github.com/NVIDIA/DALI/blob/01a648c9386b61a02d68b32399eefb0787e4a5e0/dali/core/CMakeLists.txt#L55-L63).

The Python package now adds the bindings for its own Python.

Assisted-By: Claude Opus 5.5

Found while working on #587421

also adds @81reap as a maintainer

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -A python313Packages.nvidia-dali -A python314Packages.nvidia-dali
/nix/store/rsm6qz4rc9vpwl3jxn5qdkfajqrx6381-python3.13-nvidia-dali-2.4.0
/nix/store/gap57n5cx2cckgp5amlmf0pqrf7m59ag-python3.14-nvidia-dali-2.4.0
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ for v in 313 314; do tester=$(NIXPKGS_ALLOW_UNFREE=1 nix-build --no-out-link -E "with import ./. { }; builtins.head python${v}Packages.nvidia-dali.gpuCheck.nativeBuildInputs") && head -1 "$tester"/bin/tester-nvidia-dali-gpu-check && "$tester"/bin/tester-nvidia-dali-gpu-check || break; done
#!/nix/store/n2ylhn8syy2rymvdlihm2l7qk1hghbcy-python3-3.13.18-env/bin/python3.13
decoded, resized and blurred 4 images
inflated 17 LZ4 chunks
#!/nix/store/zckp2hlfzlmwbgzxq0n5mqx8j7ksa0zq-python3-3.14.10-env/bin/python3.14
decoded, resized and blurred 4 images
inflated 17 LZ4 chunks
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 588831 --no-shell --print-result

================================================================================
PR #588831: python313Packages.nvidia-dali: add clang stub generator
================================================================================
Author: 81reap
Branch: 81reap:python3Packages-nvidia-dali-fix-python313 -> NixOS:master
State: open
Status: Draft

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/588831
--------- Report for 'x86_64-linux' ---------
2 packages built:
python314Packages.nvidia-dali python313Packages.nvidia-dali

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-588831/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588831`
Commit: `1c67344d89d88864a3ee69ee52a1744ed86b1033`

---
### `x86_64-linux`
<details>
  <summary>✅ 2 packages built:</summary>
  <ul>
    <li>python314Packages.nvidia-dali</li>
    <li>python313Packages.nvidia-dali</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-588831/nixpkgs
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
GitHub: https://github.com/NixOS/nixpkgs/pull/588831
base-commit: 275a32daf50e052f98f5cf96b3b7087e52558d14
