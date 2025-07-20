From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] maintainers/scripts/remove-old-aliases.py: convert aliases to warnings before throwing or removing; aliases: cleanup
Date: Sun, 20 Jul 2025 21:08:23 +0000
Message-ID: <427017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427017
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a big one, but it's broken down into many smaller commits.

## Things done

* First, consistent with #196001, I modified maintainers/scripts/remove-old-aliases.py to support a three-stage deprecation process.
    * If this PR is merged, the life of an alias will be as follows:
        * First, an alias is created (e.g. `foobar = foo;`). (This was, and would still be, manually done, and the user would still need to write the date the alias was added.)
        * Then, when maintainers/scripts/remove-old-aliases.py is run, sufficiently old aliases are wrapped with warnings. (This is newly automated, and is currently often not done.)
        * Then (also when maintainers/scripts/remove-old-aliases.py is run) sufficiently old warnings are converted to throws. (Previously, this step and the previous step were combined: old aliases immediately became throws with no warning.)
        * Finally, when maintainers/scripts/remove-old-aliases.py is run one last time, sufficiently old throws are removed from aliases.nix. (Unchanged.)
    * I deprecated the script's `--only-throws` option in favor of `--only`, which lets users pass it multiple times to specify exactly which changes they want to make.
    * I added the keyword `MANUAL` (case-sensitive), which makes the script skip the line it is on.
* Next, I make some changes to aliases.nix to improve compatibility with the script. These fall into the categories of:
    * Avoiding use of the word `if` in lowercase in quotes. (The script skips those.)
    * Adding the word `MANUAL` where needed.
    * Finally, there were some aliases that meant to throw, but didn't -- they just assigned a string instead. I fixed these.

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/427017
base-commit: 00f147ebfbb2c853a0681c9ae85edf1a43254593
