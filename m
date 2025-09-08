From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "haskell/broken.yaml: remove left-overs"
Date: Mon, 08 Sep 2025 11:14:24 +0000
Message-ID: <441179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441179
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 88b014f3ae8247c42b18820c9eda31cc3c0ad161.

While these packages are not accessible via hackage's UI or API, they still appear in the snapshot and now cause failed builds. They need to be fully removed (excluded) once that's possible with hackage2nix.

While working on removing packages entirely, I came across these with the script querying the hackage API for "last updated" dates. I wrongly assumed these were somehow left-.over and pushed that commit to haskell-updates yesterday. These packages now show up when I run a nixpkgs-review of #441171, which clearly is wrong. Thus reverting that part. Did that via PR for visibility.

The original commit also removed `aeson_1_5_6_0` from transitive-broken. I kept that change, because it's correct. It was a left-over of one of the GHC drops.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/441179
base-commit: 50c56f4a6eb8af22aba5b981dc99de0136b76d1f
