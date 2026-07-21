From: "vitto4" <vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Tue, 21 Jul 2026 09:29:36 +0000
Message-ID: <544112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there !
My first time here, I hope I did everything correctly ^-^

This PR introduces both a package and a module for [Scholarsome](https://github.com/hwgilbert16/scholarsome), a web-app to create and study with flashcards.

With the main instance (`scholarsome.com`) having recently sunset (June 22nd 2026), one now has to self-host scholarsome themselves.
I personally find it very useful, and there are not many self-hosted alternatives that I am aware of. So I thought I might as well make it into a package+module !

I tried to add comments wherever possible, but a few things worth noting are :
- A few patches were needed to get the package to build properly on NixOS ; and the `package-lock.json` needed fixing as well. I explained everything in the code.
- The app needs prisma `v4.15.0`, which isn't available on nixpkgs, so I added some code to build it as part of scholarsome, based on the old [`prisma-engines`](https://github.com/NixOS/nixpkgs/blob/29bcead8405cfe4c00085843eb372cc43837bb9d/pkgs/development/tools/database/prisma-engines/default.nix) package. Hopefully this is ok for nixpkgs.
- The version is `1.2.0-unstable-2024-07-24` (pinned to https://github.com/hwgilbert16/scholarsome/commit/d7fbe9b43c49685b37f3b1fb7d24bf30ff4be2a1) because redis needs the fix from https://github.com/hwgilbert16/scholarsome/commit/fb1b80e727d9b546638b0305b7140e1839ff7500 to work properly, and it hasn't been included in `v1.2.0`.
- Scholarsome development has been paused (announced in May 2026).
  But the software is in a relatively stable state, and the main instance had been operating fine on `v1.2.0` for the past two years, so I would say it is stable enough to be a good candidate for a package ?

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `662563213a91368ec4f22e8513b4dc7a724c8172`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- scholarsome

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544112
base-commit: 8e246c66fe7112839781b2200b017f0a587d25d3
