From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python313Packages.magika: disable imports on aarch64
Date: Fri, 17 Oct 2025 16:54:31 +0000
Message-ID: <452980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452980
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very similar to the following PR: [NixOS/nixpkgs#351917](https://github.com/NixOS/nixpkgs/pull/351917) and [NixOS/nixpkgs#448801](https://github.com/NixOS/nixpkgs/pull/448801)

The python code from [magika](https://github.com/google/magika) is a simple wrapper that loads a model using ONNX Runtime ([see code](https://github.com/google/magika/blob/main/python/src/magika/magika.py#L31))

As mentioned in PR #351917 and #448801, loading ONNX Runtime models fails on aarch64 when running inside the Nix sandbox, because the runtime attempts to read information from `/sys`. However, the build succeeds if `/sys` is made available to the sandbox, so the command:
```
nix build .#python313Packages.magika --system aarch64-linux --option extra-sandbox-paths /sys
```
Succeeds!

Since this package only serves as a lightweight wrapper around a model, we can safely disable the import on aarch64.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/452980
base-commit: a981366e821ac5510e4ee118a45582af1fb83ac7
