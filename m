From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `lib.packagesFromDirectory`: restore `recurseIntoDirectory` argument
Date: Tue, 26 Aug 2025 20:10:29 +0000
Message-ID: <437251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437251
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 05d528b.

The `recurseIntoDirectory` argument was removed from the `packagesFromDirectoryRecursive` interface in #392800. The PR description said "Update `packagesFromDirectoryRecursive` to create nested scopes ... when `newScope` is given". However, the actual implementation as merged fully removed the `recurseIntoDirectory` argument without a release note or deprecation period. This was not remarked on in review, so I believe this was accidental.

In some cases (package sets, like `pythonPackages` or `haskellPackages`), the recursive `newScope` behavior is desired: you want your Python packages to be able to recieve other Python packages as arguments.

However, attributes can also be simply grouped together for organizational purposes. For example, I'd like to have an attrset of checks, where `checks.clippy` makes sure my repository passes `cargo clippy` and `checks.rustfmt` makes sure my repository passes `cargo fmt`. However, the naive approach is impossible with the implementation of `packagesFromDirectoryRecursive` after #392800; supplying a `checks/clippy.nix` like this results in an infinite recursion error, as the result of `checks/clippy.nix` is passed in as the `clippy` argument instead of `pkgs.clippy`:
```nix
{
  stdenv,
  cargo,
  clippy,
}

stdenv.mkDerivation {
  # ...
  checkInputs = [ cargo clippy ];
  checkPhase = ''
    cargo clippy
  '';
  # ...
}
```
See: #392800

cc @katexochen @nicoonoclaste

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/437251
base-commit: ddf56acbeb53825b79b82c13a657806774bfd137
