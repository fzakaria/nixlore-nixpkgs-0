From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-mit: 5.14.4 -> 6.0.11
Date: Thu, 20 Nov 2025 12:08:49 +0000
Message-ID: <463455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463455
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PurpleBooth/git-mit/compare/v5.14.4...v6.0.11

We no longer need the libgit2 patch since [5.14.5](https://github.com/PurpleBooth/git-mit/commit/c58011eeb70fbdc06b0b64793b4c4eba4819a4c0).

Updated major version because 6.0.0 added a [commit](https://github.com/PurpleBooth/git-mit/commit/93c68ad445bda1d5b2b35ba755b9288042f88921) fixes the nixpkgs build [issue](https://hydra.nixos.org/build/313149140).

ZHF: #457852
```console
> hydra-check git-mit
Build Status for nixpkgs.git-mit.x86_64-linux on jobset nixos/trunk-combined
https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.git-mit.x86_64-linux
✖ (Failed)  git-mit-5.14.4  2025-11-14  https://hydra.nixos.org/build/313149140
✔           git-mit-5.14.4  2025-10-21  https://hydra.nixos.org/build/310377969

> nix eval 'nixpkgs/9da7f1cf7f8a6e2a7cb3001b048546c92a8258b4#rustc.version'
"1.89.0"

> nix eval 'nixpkgs/c5ae371f1a6a7fd27823bc500d9390b38c05fa55#rustc.version'
"1.90.0"
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/463455
base-commit: 78e952e43a2d08fa35c72ffd3b687852e8567120
