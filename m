From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnutls: Fix gnulib test failure on ppc64
Date: Sun, 04 Jan 2026 16:00:52 +0000
Message-ID: <476885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476885
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix that was necessary in parts of the stdenv (Issue 1 in #421280, lots of details there) is now necessary in `gnutls` as well, due to GCC15 defaulting to C23.

The used upstream gnulib commits are listed in the patch's header.

- [`55a366a06fbd98bf13adc531579e3513cee97a32`](https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commit;h=55a366a06fbd98bf13adc531579e3513cee97a32)
- [`65ed9d3b24ad09fd61d326c83e7f1b05f6e9d65f`](https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commit;h=65ed9d3b24ad09fd61d326c83e7f1b05f6e9d65f)
- [`ce8e9de0bf34bc63dffc67ab384334c509175f64`](https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commit;h=ce8e9de0bf34bc63dffc67ab384334c509175f64)
- [`6164b4cb0887b5331a4e64449107decd37d32735`](https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commit;h=6164b4cb0887b5331a4e64449107decd37d32735)

---

The 3.8.11 GitLab tag on the gnutls repo already has a new-enough gnulib submodule, but the 3.8.11 tarball hosted on their website seems to include an older gnulib version. So I can't make a prediction when this can be dropped…

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] powerpc64-linux ([log](https://github.com/user-attachments/files/24422642/f0pyx6hw2wpap27jz1kxkb7xlwh668qs-gnutls-3.8.11-bin.log))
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/476885
base-commit: ecf227788a1ec7230ca1cbdaa2403e7d70cb32e6
