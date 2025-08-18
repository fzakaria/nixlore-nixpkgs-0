From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildEnv: use structured attributes and support `<pkg>.overrideAttrs`
Date: Mon, 18 Aug 2025 20:19:58 +0000
Message-ID: <434815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434815
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!Note]
> I'm a Perl novice. Please check the builder.pl changes carefully.

This PR enables `buildEnv` to construct `__structuredAttrs = true` packages while keeping `<pkg>.overrideAttrs` unchanged and avoiding the need to pass all arguments via `env`, by refactoring the Perl builder to get everything from `$NIX_ATTRS_JSON_FILE`.

Since such interface implemented in `$NIX_ATTRS_JSON_FILE` avoids the need to JSON-serialize the `paths`-`priority` pairs, this PR enforces `__structuredAttrs = true` for every constructed package.

Since the `<pkg>.overrideAttrs` interface is made usable in #432957 and stablized in this PR, let's start deprecating the custom overrider `<env-pkg>.override` in favour of the unified `<pkg>.overrideAttrs`. This PR preserves the custom overrider for compatibility purposes.

Due to the lack of documentation of `buildEnv` in the Nixpkgs Reference Manual, this PR provides `buildenv.section.md` containing the relevant usage of `buildEnv`, including the three types of `paths` elements, `derivationArgs` attribute, and `<pkg>.overrideAttrs` overriding.

This PR depends on:
- #432957

I'll rebase the feature branch as soon as the depending PRs are merged.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/434815
base-commit: e881e15c004f6716b8464a0a56566ca3a5ce37a8
