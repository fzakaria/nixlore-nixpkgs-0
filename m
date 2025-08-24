From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.triton: always support ROCm
Date: Sun, 24 Aug 2025 15:08:28 +0000
Message-ID: <436500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436500
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCm packages are a runtime only dep for triton. triton-llvm always supports AMD GPU targets, so we can reduce how many different builds of triton are needed by teaching triton to better search for libamdhip64.so and ld.lld.

Applies upstream triton PR for improved HIP SDK search path: https://github.com/triton-lang/triton/pull/7959

---

It may be possible to apply a similar change to get rid of `triton-cuda`.
Failing that, if cuda doesn't provide a reliable way to get the required paths at runtime, `triton-cuda` might be able to become a small derivation that propagates `triton` and sets some of triton's env var knobs in a shell hook to the appropriate cuda paths. That would allow a package to depend on both `triton` and `triton-cuda` without a collision.

That would solve the `_tritonEffective` bodge needing to exist but fails to fix the root cause of this general type of issue like @SomeoneSerge wants to.

If we later ditch top level `-cuda`/`-rocm` and `WithCuda`/`WithRocm` package aliases existing I think we still benefit from applying this change to find ROCm at runtime, because we save on rebuilds if `nixpkgs#pkgsRocm.python3Packages.triton` and `nixpkgs#python3Packages.triton` are the same derivation.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/436500
base-commit: 0e209ec10915826c36bd0518251fd664967cbb9e
