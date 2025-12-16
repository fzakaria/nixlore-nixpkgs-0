From: "barsikus007" <barsikus007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libfprint-goodixtls-27c6-521d: init at 1.94.9
Date: Tue, 16 Dec 2025 20:42:57 +0000
Message-ID: <471454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471454
X-GitHub-Login: barsikus007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally made contribution with package, mentioned in #424877. Here is the summary:
1. There was a [fork of libfrint with 27c6-521d support](https://github.com/Infinytum/libfprint/tree/driver/goodix-521d), [AUR package of this fork](https://aur.archlinux.org/packages/libfprint-goodix-521d) and [nix package for 27c6-5110](https://github.com/lzc256/nur/blob/cfd1202a2b6988f408ef1116464c894f6d8d69be/pkgs/libfprint-27c6-5110/default.nix)
2. I made own 27c6-521d nix package, which stopped building after NixOS 25.05 release
3. To make it build I forked and merged original repo with libfrint upstream (1.94.9)

There is still a thing, that I don't know how to solve in terms of design:
Fingerprint firmware [needs to be patched](https://github.com/knauth/goodix-521d-explanation) after every boot to Windows with loaded goodix driver
[I made nix-shell with patching repo and correct tools](https://github.com/barsikus007/config/blob/75b5e3f33551909b22c30299afa740626013f06d/nix/packages/goodix-patch-521d.nix)
Maybe it is worth to make wiki entry [in corresponding section](https://wiki.nixos.org/wiki/Fingerprint_scanner) about that?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/471454
base-commit: fb256053d2781f68b79e443b3c4d7215de33cbf6
