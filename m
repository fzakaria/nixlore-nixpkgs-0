From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tests.eval: init
Date: Wed, 07 Jan 2026 14:54:54 +0000
Message-ID: <477760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces `pkgs/test/eval`, which allows making assertions against a nix evaluation that is run _within_ a test derivation's build script.

This is heavily inspired by [lib/tests/test-with-nix.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/tests/test-with-nix.nix) and Ci's eval comparison, which use the same technique of running nix within a derivation build script.

While this may be useful for any sufficiently complex pkgs tests, adding it is initially motivated by python's deprecated `stdenv` overriding. This needs test coverage but emits warnings, so cannot be directly included in the `pkgs.tests` evaluation. By using the eval within a build technique, we can not only retain test coverage, we can also make assertion about the emitted warning itself!

This is an alternative to the `handleMsgStdenvArg` workaround proposed in https://github.com/NixOS/nixpkgs/pull/477208 - cc @ShamrockLee

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/477760
base-commit: 08c4960324ee4b49fe4204d4bcde67ba4ff28865
