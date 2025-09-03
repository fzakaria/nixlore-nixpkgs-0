From: "DisguisedPigeon" <DisguisedPigeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] Swap: Ensure directory existence before creating swapfile with dd
Date: Wed, 03 Sep 2025 20:19:57 +0000
Message-ID: <439965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439965
X-GitHub-Login: DisguisedPigeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To ensure correct swap creation and avoid [the system being stuck on boot](https://discourse.nixos.org/t/swapfile-start-fails-on-reboot/35512), I added a simple "mkdir -p" before the device copy. I don't really understand why the documentation on line 227 asks for previous initialization if the swapfile/device gets created afterwards, but since it's a one-line change anyway I just opened the PR directly.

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

From what I've seen, the module doesn't have a meta.maintainers, so I'll ping the systemd team which IMO is the most adjacent to this PR from what I've seen.

Sorry for the ping if I'm wrong.

@flokli
@arianvp
@elvishjerricco
@aanderse
@grimmauld

---
GitHub: https://github.com/NixOS/nixpkgs/pull/439965
base-commit: eec8b792e6668a1f19b5316c02a8846e6d1d4782
