From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Wed, 24 Sep 2025 00:19:06 +0000
Message-ID: <445668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase of @RossComputerGuy's PR #436350 + ROCm scope usage & rebuild avoidance + darwin rebuild avoidance.

## Things done

- [x] Ensure no rebuilds
- [x] why is `.override` trying to disappear from darwin default llvmPackages?
  - Because override and overrideScope don't compose without [changes to makeOverridable](https://github.com/NixOS/nixpkgs/pull/445668#issuecomment-3328834974)
  - We need these to compose for cases like https://github.com/NixOS/nixpkgs/blob/2458def781a8a3e34d76b3561adc2f9bcef2a3b7/pkgs/build-support/build-mozilla-mach/default.nix#L207-L214
  - To get to zero rebuilds we need to propagate an incorrect `override` function that discards all of the stdenv overrides, because that's what happened in the past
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
GitHub: https://github.com/NixOS/nixpkgs/pull/445668
base-commit: b9308253cb07a3780bb500256d9487308c86c0e2
