From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] haskell.compiler.ghc963Binary: drop
Date: Fri, 19 Sep 2025 07:34:55 +0000
Message-ID: <444249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444249
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bootstraps mostly from ghc984Binary, at least for the major platforms. The bootstrap paths for darwin become (potentially much, with #440976 in mind) shorter. Unfortunately, the bootstrap paths for i686-linux become a bit longer, so it's a trade-off.

TLDR: I think this would be a major step towards consistent bootstrap paths from either GHC 9.4.8 or 9.8.4 for almost everything.

## Things done

First, I tried bootstrapping everything from GHC 9.8.4 bindist:

| 984Binary          | 9.8.4                    | 9.10.1 | 9.10.2             | 9.10.3             | 9.12.1          | 9.12.2          |
|--------------------|--------------------------|--------|--------------------|--------------------|-----------------|-----------------|
| aarch64-darwin     | :heavy_check_mark:       | :x:    | :heavy_check_mark: | :heavy_check_mark: | :grey_question: | :grey_question: |
| aarch64-linux      | :heavy_check_mark:       | :x:    | :heavy_check_mark: | :heavy_check_mark: | :x:             | :x:             |
| aarch64-linux-musl | :heavy_check_mark:       | :x:    | :heavy_check_mark: | :heavy_check_mark: | :grey_question: | :grey_question: |
| i686-linux         | :x:                      | :x:    | :x:                | :x:                | :grey_question: | :grey_question: |
| x86_64-darwin      | :heavy_check_mark: | :x:    | :heavy_check_mark: | :heavy_check_mark: | :grey_question: | :grey_question: |
| x86_64-linux       | :heavy_check_mark:       | :x:    | :heavy_check_mark: | :heavy_check_mark: | :grey_question: | :grey_question: |
| x86_64-linux-musl  | :heavy_check_mark:       | :x:    | :heavy_check_mark: | :heavy_check_mark: | :grey_question: | :grey_question: |

I only tested GHC 9.12 quickly for aarch64-linux, but that didn't look like it would go well, so backed out that change and kept its current bootstrap path. Since GHC HEAD *does* bootstrap with 9.8.4, we might look into this again eventually - it could be possible to patch this, so that we can consistently bootstrap from 9.8.4.

I decided to drop GHC 9.10.1, because I had that commit prepared already. Of course we have other options here, such as trying to patch it and/or change its bootstrap path. Personally, I'm not convinced that putting effort into this minor version is needed, though.

I also adjusted bootstrap paths for i686-linux:
- 9.8.4: :heavy_check_mark:
- 9.10.2: :heavy_check_mark:
- 9.10.3: :heavy_check_mark:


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
GitHub: https://github.com/NixOS/nixpkgs/pull/444249
base-commit: c0998dca6b2a6c75b2537788c1f38c8826f41f02
