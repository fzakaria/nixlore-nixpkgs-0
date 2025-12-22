From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python314Packages.ray: fix the eval
Date: Mon, 22 Dec 2025 22:29:15 +0000
Message-ID: <473427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473427
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails in an obscure way by trying to evaluate set as a string:

    $ nix build -f. python314Packages.ray.src
    error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/development/python-modules/ray/default.nix:116:5:
          115|     in
          116|     fetchPypi {
             |     ^
          117|       inherit pname version format;

       … while evaluating a branch condition
         at lib/customisation.nix:199:7:
          198|       in
          199|       if isAttrs result then
             |       ^
          200|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a set to a string: { }

After the change the failure is reported via catchable `throw`:

    $ nix build -f. python314Packages.ray.src
    error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/development/python-modules/ray/default.nix:116:5:
          115|     in
          116|     fetchPypi {
             |     ^
          117|       inherit pname version format;

       … while evaluating a branch condition
         at lib/customisation.nix:199:7:
          198|       in
          199|       if isAttrs result then
             |       ^
          200|         result

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: No hash specified for 'x86_64-linux.cp314'

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/473427
base-commit: b1703f49e5e86c2da525d84d13a49b656121284c
