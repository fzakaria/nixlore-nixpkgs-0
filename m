From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cuda-modules: avoid unnecessary re-evaluations
Date: Tue, 18 Nov 2025 02:49:58 +0000
Message-ID: <462761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462761
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

- moves `backendStdenv` to a top-level directory in `cuda-modules` rather than in `cuda-modules/packages` to reflect it is not a package and to avoid the need to clobber the definition provided by `packagesFromDirectoryRecursive`
- creates `backendStdenv` in a way that makes it safe to use in selection of `manifests` to be provided to `cuda-modules/default.nix` (like in `top-level/cuda-packages.nix`)
- avoids re-evaluation of `pkgs` when the current CUDA package set is the default CUDA package set
- avoids re-evaluation of the current CUDA package set in `pkgs'` by providing providing it explicitly

The last one was a real bear for eval times -- check the User time on my MacBook Air (before vs. after):

```console
Benchmark 1: nix eval --impure --no-eval-cache .#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.hwloc.drvPath
  Time (mean ± σ):      5.242 s ±  0.015 s    [User: 2.850 s, System: 1.853 s]
  Range (min … max):    5.232 s …  5.267 s    5 runs
```

```console
Benchmark 1: nix eval --impure --no-eval-cache .#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.hwloc.drvPath
  Time (mean ± σ):      3.354 s ±  0.010 s    [User: 0.975 s, System: 1.708 s]
  Range (min … max):    3.339 s …  3.366 s    5 runs
```

Both were run with this `~/.config/nixpkgs/config.nix`:

```nix
{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.9" ];
}
```

Cross is the worst case for this eval time increase though due to the additional instances of Nixpkgs.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/462761
base-commit: a169dcc13e538786a989819f28c6e546fdc5a365
