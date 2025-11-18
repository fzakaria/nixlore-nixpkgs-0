From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] greetd: only define legacy passthrus on `allowAliases`
Date: Tue, 18 Nov 2025 05:50:56 +0000
Message-ID: <462786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462786
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just realised i forgot to do it in #427540 🙈

~~> [!CAUTION]~~
~~> not at my PC, can't test rn~~
just tested, works perfectly:
```console
> (import ./. {config.allowAliases = true;}).greetd.passthru
{
evaluation warning: `greetd.greetd` was renamed to `greetd`
«derivation /nix/store/rqh6bwdi6mbx6imdjaxva1kkvr68pcax-greetd-0.10.3.drv»;
evaluation warning: `greetd.gtkgreet` was renamed to `gtkgreet`
«derivation /nix/store/n33wpj95h9farrkqdk60qcyhy2hkwyxx-gtkgreet-0.8.drv»;
evaluation warning: `greetd.qtgreet` was renamed to `qtgreet`
«derivation /nix/store/dsbvp5xwzr347wa3av6carygqbqr25m0-qtgreet-2.0.4.drv»;
evaluation warning: `greetd.regreet` was renamed to `regreet`
«derivation /nix/store/a2yzis7pfy5sw1n4mlg3kmr9jgnm35l7-regreet-0.2.0.drv»;
evaluation warning: `greetd.tuigreet` was renamed to `tuigreet`
«derivation /nix/store/nkn4h7x7nh0q7pvib6sjx3qnvbzdk1s0-tuigreet-0.9.1.drv»;
  updateScript = [ ... ];
evaluation warning: `greetd.wlgreet` was renamed to `wlgreet`
«derivation /nix/store/h5m2c5bdj3ch213dmw5l3a17lvy3ql67-wlgreet-0.5.0.drv»;
}

> (import ./. {config.allowAliases = false;}).greetd.passthru
{
  updateScript = [ ... ];
}
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/462786
base-commit: 12c060e8c2f75ebf4048ba9908c4d78fcd13b36a
