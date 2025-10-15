From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] uboot*: add unique description to each board
Date: Wed, 15 Oct 2025 19:20:47 +0000
Message-ID: <452348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452348
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you search for "uboot" on https://search.nixos.org, the description is "Boot loader for embedded systems" for all boards, which is not very helpful. it can be a bit difficult to tell from the Nixpkgs attribute name, which specific board a U-Boot variant is for. I painstakingly collected the correct (AFAICT) board name (including upper/lower case, hyphens, spaces, etc.) and manufacturer for every single of the 63 currently in Nixpkgs supported boards, to make the description much more useful.
I chose to follow the pattern `U-Boot (boot loader) for the <Board> from <Manufacturer>` for most boards.
Exeptions are:
- `ubootTools` since these are generic tools not related to any specific hardware
- `ubootQemu*` where the definite article is not appropriate. And since it's a piece of software, there is also no separate "manufacturer"
- Boards like the Raspberry Pi and Orange Pi, since the board name already includes the manufacturer name and mentioning it again seems a bit weird
- Some boards like the Nvidia Jetson TK1, where it seems common to write the manufacturer name in front of the board name
- Boards by Pine64, because Pine64 uses something like "<board name> by Pine64" on their website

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
GitHub: https://github.com/NixOS/nixpkgs/pull/452348
base-commit: 89b7ebb34ecf820ad21110e65417734b70f0aabb
