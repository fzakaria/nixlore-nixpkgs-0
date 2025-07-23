From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Wed, 23 Jul 2025 00:55:08 +0000
Message-ID: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCIDE AKA GNU version of the Collaborative International Dictionary of English is a locally host-able database compatible with `dictd` service.

This _should_ fix #248974 by yoinking, and translating, AUR's packaging of [`dict-gcide`](https://aur.archlinux.org/packages/dict-gcide) into something that conforms to NixOS expectations.

And may also address questions found on [discourse](https://discourse.nixos.org/t/dict-offline-version/33004)

:warning: `sed-scripts` are a source of future fragility, and I ain't happy about how `libmaa` dependency is currently being stolen into these proposed changes.

On a positive note; local tests such as `dict hello` return, almost instantly, results from the database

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Edit 2025-07-22 I see I'm failing the Lint checks, and will get 'round to trying to sort that _soon_ :facepalm:

Update 2025-07-22 the [`error: path './sed-scripts/' has a trailing slash`](https://github.com/NixOS/nixpkgs/actions/runs/16460696703/job/46527220793?pr=427615#step:5:209) is, uh, kinda strange and I'd appreciate a bit o' expert help on that one :pray:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427615
base-commit: 6fedf178447f46e84ad42e26768c79312b0d2831
