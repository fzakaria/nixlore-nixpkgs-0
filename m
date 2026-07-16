From: "ad-si" <ad-si@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] woxi: init at 0.3.0
Date: Thu, 16 Jul 2026 20:27:30 +0000
Message-ID: <542702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542702
X-GitHub-Login: ad-si
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds [Woxi](https://github.com/ad-si/Woxi), an interpreter for a subset of the Wolfram Language written in Rust. It provides a `woxi` CLI that evaluates Wolfram Language expressions (a symbolic computer-algebra system).

Built from the crates.io release with `fetchCrate` + `buildRustPackage`. The upstream test suite is disabled (`doCheck = false`) because it diff-tests output against the proprietary `wolframscript` engine, which is unavailable in the sandbox; a `versionCheckHook` install check exercises the built binary instead.

Also adds `ad-si` (the upstream author) to the maintainer list, as the package maintainer.

## Things done

- Built the package locally (`nix-build -A woxi`) on `aarch64-darwin`; the `versionCheckHook` install check passes (`woxi --version` → `woxi 0.3.0`) and `woxi eval 'Integrate[x^2, x]'` returns `x^3/3`.
- Formatted with `nixfmt` (RFC style); the expression evaluates with `nix-instantiate -A woxi`.
- Built on platform(s):
  - [x] aarch64-darwin
  - [ ] x86_64-darwin
  - [ ] x86_64-linux
  - [ ] aarch64-linux
- [x] `meta.description` is set and follows [the requirements](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description).
- [x] `meta.license` fits the upstream license (`AGPL-3.0-or-later` → `lib.licenses.agpl3Plus`).
- [x] `meta.maintainers` is set.
- [x] Package uses the `pkgs/by-name` structure.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542702
base-commit: f6bd1aef3ae26f32aafc284797977b94b0f48d7c
