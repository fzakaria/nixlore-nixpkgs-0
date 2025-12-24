From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: Mark most BE Linux targets unsupported
Date: Wed, 24 Dec 2025 21:41:39 +0000
Message-ID: <473938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473938
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #458983

...although not in a way that I like.

From https://github.com/nodejs/node/issues/58277:

> We do not support big-endian linux-ppc64, only Linux on ppc64le and AIX/IBMi on ppc64be are supported. For a full list of supported platforms, please refer to: https://github.com/nodejs/node/blob/main/BUILDING.md#platform-list

> Linux on ppc64be hasn't been supported on V8 for quite some time, and any functionality it had was more a matter of chance. Its support was formally removed in this CL http://crrev.com/c/5796844 . Currently, Linux on ppc64 is only supported in little-endian mode.

> No the above CL and it's followup (part 2) removed both ppc32 and ppc big-endian support (including 64 bit). We are unable to test your CL and will not support or evaluate any future changes on Linux ppc64be.

Node versions before the CL already segfault during the build for me, and I as a standalone person do not have the spoons to debug & maintain an entire JavaScript engine on ppc64 on my own.

Based on upstream's list of supported targets, s390x-linux is the only BE Linux target they support. Mark all BE Linux targets except s390x-linux unsupported.

CC @aduh95 (I assume CI won't ping automatically because this is 0 rebuilds on everything it checks on)

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/473938
base-commit: 4ea6a3aee0d9d447a84ca41b37c598334b21f070
