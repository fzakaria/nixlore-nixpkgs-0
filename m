From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] top-level/aliases: split into files by release
Date: Tue, 09 Sep 2025 15:44:53 +0000
Message-ID: <441492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441492
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a first step towards better aliases. With this split, it will be dead-simple to drop all aliases created in a certain release at once - no need for a fancy script anymore. The script is still kept, because it should also work on other, non-migrated, alias files, I assume.

The idea is to:
- Keep `lib.warnOnInstantiate` for max 1 cycle and convert to a throw afterwards.
- Keep throws for two full stable releases. That means a throw added today (in 25.11), will be kept for 26.05 and 26.11 and will be dropped in the 27.05 cycle.
- Always add new throws in the latest file.

Addresses a tiny bit of https://github.com/NixOS/nixpkgs/pull/441108#issuecomment-3267848433, aka only the "date vs release" thing.

This step should play nicely with both the current style of aliases as well as "structured aliases" described in the linked comment.

@emilazy WDYT?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/441492
base-commit: 4e866c22ff39d6f1a9fd3d7ff8c73ade90b2d9c5
