From: "kowale" <kowale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hedgedoc: add soft breaks setting
Date: Fri, 29 Aug 2025 08:06:33 +0000
Message-ID: <438162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438162
X-GitHub-Login: kowale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HedgeDoc defaults to hard breaks for its Markdown flavor (newline in source causes newline in presentation), with an option to add `breaks: false` in YAML header in each document. There is no global option. Upstream discussed this topic in a [GitHub issue][1] and a [Discourse discussion][2], and concluded no changes should be made. This PR adds an `enableSoftBreaks` override to `pkgs.hedgedoc` in Nixpkgs to apply a simple patch to change default `breaks` value from `true` to `false`.
```nix
{ pkgs, ... }:
{
  services.hedgedoc = {
    enable = true;
    package = pkgs.hedgedoc.override { enableSoftBreaks = true; }
  };
}
```
Soft breaks are popular and enabled by default in e.g. in [CommonMark][1], HTML and LaTeX. Soft breaks allow to decouple newline formatting (e.g. automated column wrap or manual [semantic breaks][2]) in source content from newline formatting in output HTML, improving interop when pasting content between HedgeDoc and e.g. Markdown in a GitHub repo rendered to HTML with an SSG.

[1]: https://spec.commonmark.org/0.31.2/#soft-line-breaks
[2]: https://sembr.org/
[3]: https://github.com/hedgedoc/hedgedoc/issues/59
[4]: https://community.hedgedoc.org/t/should-we-change-the-hedgedoc-default-for-breaks-from-true-to-false/298

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/438162
base-commit: 704f4c37b77fa448a42c20b5c7c8f169cc9dacdd
