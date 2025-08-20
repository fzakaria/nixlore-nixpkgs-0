From: "223740" <223740@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Removed discrepancy in the Objective C in gcc support between Darwin and Linux
Date: Wed, 20 Aug 2025 09:05:25 +0000
Message-ID: <435206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435206
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GCC package currently only has Objective C/++ support enabled on Darwin. If a package uses GCC, it has to discern whether it is on Linux or on Darwin, and is currently forced to use Clang on Linux, because that is the only Objective C/++ compiler available there, which can lead to some pretty ugly situations in packages (e.g., mixed environments between Clang and GCC).

In my opinion, there are two possible solutions:

1. Remove Objective C/++ support altogether from GCC, even on Darwin. This may lead to some breaking changes downstream.
2. Enable it on Linux. This adds some negligible compile time but solves the discrepancy nicely. I think this would be the most intuitive thing to do, because that would be what the average user would expect the situation to be like.

It would, of course, also be possible to separate the Objective C/++ support into its own package (like gobjc and gobjc++ on Debian). On the pro side, this would follow suit with other GCC packages that are already shipped like that (gnat, gfortran). On the con side, this would mean added maintenance burden and could break everything downstream (we would have to do so even on Darwin, othersise there would still be a discrepancy). Plus, I think it's counterintuitive because Objective C/++ clearly belongs to the C language family and should be included there.

But this is just my opinion; I am open to discussion. In my point of view, the downside to this approach can be limited to some compile time, which should not be that much (and is incurred anyway if Objective C support is added). On the plus side, it is more intuitive for the user, does not break anything (every other approach would do that), and has a very limited maintenance burden (code changes are just two lines).

@Synthetica9 @vcunat @Ericson2314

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
GitHub: https://github.com/NixOS/nixpkgs/pull/435206
base-commit: 457855fc080b83e26dd8ff11c12818f4eb6abc3c
