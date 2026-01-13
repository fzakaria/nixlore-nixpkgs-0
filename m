From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.sembr: init at 0.2.3-unstable-2025-08-03
Date: Tue, 13 Jan 2026 10:24:10 +0000
Message-ID: <479632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479632
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds [SemBr](https://github.com/admk/sembr), "a command-line tool powered by [Transformer](https://huggingface.co/learn/nlp-course/chapter1/4) [models](https://lilianweng.github.io/posts/2020-04-07-the-transformer-family/) that performs [semantic linebreaks](https://github.com/admk/sembr#what-are-semantic-line-breaks) to breaks lines in a text file at semantic boundaries. It supports multiple file types including LaTeX, Markdown, and plain text, with automatic file type detection."

> [!NOTE]
> There is no tagged release upstream yet. This package tracks the `main` branch.

> [!TIP]
> CPU smoke test:
> ```bash
> nix-shell --pure \
> --include nixpkgs=https://github.com/daniel-fahey/nixpkgs/archive/init/python3Packages.sembr.tar.gz \
> --packages python313Packages.sembr curl \
> --run "curl -s https://raw.githubusercontent.com/mlschmitt/classic-books-markdown/refs/heads/main/\
> James%20Joyce/Dubliners.md | sembr"
> ```
> CUDA smoke test:
> ```bash
> nix-shell --pure \
> --arg config '{ allowUnfree = true; cudaSupport = true; }' \
> --include nixpkgs=https://github.com/daniel-fahey/nixpkgs/archive/init/python3Packages.sembr.tar.gz \
> --packages python313Packages.sembr curl \
> --run "curl -s https://raw.githubusercontent.com/mlschmitt/classic-books-markdown/refs/heads/main/\
> James%20Joyce/Dubliners.md | sembr"
> ```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/479632
base-commit: 5b8c9b50feae34c1b7e0121f7cdeeaa83d9c0f09
