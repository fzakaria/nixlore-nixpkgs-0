From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] triangle: init at 1.6 and octavePackages.femoctave: init at 2.1.8
Date: Fri, 13 Mar 2026 14:24:58 +0000
Message-ID: <499569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499569
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hesiod @KarlJoad
I am sorry I do not know what happened to https://github.com/NixOS/nixpkgs/pull/497588. I cannot open it.

## Things done
Triangle is a two-dimensional quality mesh generator and Delaunay
triangulator by Jonathan Shewchuk. This adds:

    triangle binary
    showme viewer (Linux only, requires X11)
    triangle.o and triangle.h in the dev output for use as a library

I packaged this application because it was needed for femoctave, an octave packages I am also packaging.
femoctave does not use Triangle as a library.
It uses it as a binary on the path.

The showme viewer hardcodes the 9x15 bitmap font which is not
available in all X11 setups and causes a null pointer dereference on
startup. A small patch adds a fallback to the fixed font.

Note: Triangle has a custom non-commercial license.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/499569
base-commit: d946b10d2385622f0cc60bbfbdb90e2e49aba841
