From: "HeroGamers" <HeroGamers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] binwalk2,python3Packages.binwalk-full: init at 2.4.3
Date: Thu, 11 Dec 2025 21:41:03 +0000
Message-ID: <469982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469982
X-GitHub-Login: HeroGamers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binwalk v2 was removed in #357991 in favor of the Rust rewrite (binwalk v3), this PR reverts the removal and re-introduces binwalk v2, with an added symlink of the binary to `binwalk2` so both v3 and v2 (theoretically) can be used at the same time.

Although the binwalk v2 fork by OSPG is already EOL, many (including myself) are still using binwalk v2 instead of the Rust rewrite (v3), mostly due to binwalk v2 being able to recognize files that binwalk v3 still fails to recognize (especially in CTFs).

Until binwalk v3 no longer has these issues, binwalk v2 is still useful in the cases where binwalk v3 fails.
There is an Issue open on ReFirmLabs' repository regarding the issue: https://github.com/ReFirmLabs/binwalk/issues/829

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/469982
base-commit: 8a17616e5982e6cd1e6ac450c57351aa13c6ba5c
