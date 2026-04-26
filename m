From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Sun, 26 Apr 2026 16:41:27 +0000
Message-ID: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Changes

## linux only

disabled PFM on unsloth same way llvm does.

there is no PFM on mac.

## no cuda support

`unsloth -> triton` cudaSupport used in gpuCheck.

used cudaSupport for conditional eval as in other places in triton.

assuming gpuCheck also should respect cudaSupport flag.

## More clear version limit for `unsloth`

unsloth <3.15 in their repo -> unsloth-zoo -> torchao <3.14 as per torchao package,

so unsloth disabled since including 3.14 for a while and made it clear

## xformers

test fail with using linux detailed debug output helper

## triton

for some reason they send bad parameters to apple linker, even so parameters are gated by apple/darwin by them

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin - builds affected packages. i did not checked any model workload and checking exact model not in this PR, just enabled researchers to try how it on mac. said that, i am trying to e2e nix (from binaries of model) to run code completion on dzmitry-lahoda/nix-mac repo.
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

# notes

## triton

https://github.com/triton-lang/triton

says

> Get the full path to the compile_commands.json file produced by the build: find ./build -name compile_commands.json | xargs readlink -f. You might get a full path similar to /Users/{username}/triton/build/cmake.macosx-11.1-arm64-cpython-3.12/compile_commands.json.
> In VSCode, install the [C/C++ extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode.cpptools), then open the command palette (Shift + Command + P on Mac, or Shift + Ctrl + P on Windows/Linux) and open C/C++: Edit Configurations (UI).

also has apple and darwin keywords in build system

which indicates triton avail on mac arch

## llm ai

assisted, 100% read, understood, checked, verified by dzmitry-lahoda

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513735
base-commit: 173d0ad7a974f8543a9ab01d2271b2e290341b33
