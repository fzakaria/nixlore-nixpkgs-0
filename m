From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/eval: add extraNixpkgsConfig argument
Date: Fri, 31 Oct 2025 10:34:23 +0000
Message-ID: <457204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457204
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

### Motivation

As part as the [NixOS CUDA](https://nixos-cuda.org) effort, we would like to generate an hydra jobset that rebuilds all packages affected by `cudaSupport`.
Currently, the [`release-cuda.nix`](https://github.com/NixOS/nixpkgs/blob/cd5bfc082fe97f2aa078b9154e3eb030a44dc7d7/pkgs/top-level/release-cuda.nix) release-file is hard-coding a short-list of some relevant packages.

I would like to leverage the `ci/eval` code to _diff_ the package set with and without `cudaSupport` enabled.

### Implementation

I added a `extraNixpkgsConfig` parameter (attrs type) to `outpaths.nix` that merges into the `nixpkgsArg` attrs used to import `pkgs/top-level/release.nix`.
This parameter is propagated from `baseline`/`full` to `singleSystem` and then to `chunk.nix` which imports `outpaths.nix`.

I thought about simply adding a `cudaSupport` flag, but `extraNixpkgsConfig` seems to be more future proof and general.

### Testing

I was able to test and compute the list of affected packages with `cudaSupport = true;` (125 added packages, 7 removed and 2256 changed).
[`step-summary.md`](https://paste.glepage.com/raw/mole-toad-spider)

```
nix-build ci -A eval.baseline --arg evalSystems '[ "x86_64-linux" ]' --out-link without-cuda
nix-build ci -A eval.full --arg baseline ./without-cuda --arg evalSystems '[ "x86_64-linux" ]' --arg extraNixpkgsConfig '{ cudaSupport = true; allowUnfree = true; }' --out-link with-cuda
```

Please, feel free to suggest changes to this approach. Thanks!

cc @MattSturgeon @wolfgangwalther @SomeoneSerge @ConnorBaker @zimbatm

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/457204
base-commit: 303701b11d4224c76983585bfe8000b8f0f58ed7
