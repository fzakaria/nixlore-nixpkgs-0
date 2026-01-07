From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bitcoin: 30.1 -> 29.1
Date: Wed, 07 Jan 2026 01:48:26 +0000
Message-ID: <477611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477611
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://groups.google.com/g/bitcoindev/c/QsC_FWPNGr4/m/t6MSDT6pBQAJ

This undoes https://github.com/NixOS/nixpkgs/pull/476387 and https://github.com/NixOS/nixpkgs/pull/451606

Bitcoin 30.1 and 30.0 are affected by a rare bug in the wallet compound, which may result in a loss of funds. Rolling back to safety.

Note that code signer **willcl-ark** which we added in https://github.com/NixOS/nixpkgs/pull/476387 is still in the list. He has signed 29.1, so we should keep him.

I propose to use 29.1 and not update to 29.2, because Ava Chow mentioned in the mailing list, that version 30 will be fixed in 30.2 and we can update right to it.

Analyzing release notes for [30.0](https://github.com/bitcoin/bitcoin/blob/master/doc/release-notes/release-notes-30.0.md) and [30.1](https://github.com/bitcoin/bitcoin/blob/master/doc/release-notes/release-notes-30.1.md) I haven't found any downgrade risks. The only caveat is [coinstat index rebuilding](https://github.com/bitcoin/bitcoin/blob/master/doc/release-notes/release-notes-30.0.md#indexes), but they have accounted for it in the release notes.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/477611
base-commit: 2b732299379165f0a5655b20b4ad39c1d9ea309a
