From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libpkgconf: 2.5.1 -> 3.0.8, switch to meson; pkgconf-lite: init and use
Date: Sun, 27 Sep 2026 00:28:48 +0000
Message-ID: <567296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567296
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #536486
Closes #560548
Closes #564392

changelog: https://github.com/pkgconf/pkgconf/blob/pkgconf-3.0.8/NEWS

**complications:** pkgconf 3.0 deprecates¹ the autotools-based build system in favor of meson. this is all well and good, except for the fact that pkgconf is used at a very low part of the darwin stdenv. they provide two paths out of this: using muon as an alternative to meson, and using pkgconf-lite, which provides reduced functionality but is built using only standard make.

in the interest of reducing the number of packages utilized within stdenv, and given that we do not require functionality beyond that of standard pkg-config in the darwin stdenv, we opt for the latter approach. accordingly, this initializes pkgconf-lite in lockstep with libpkgconf and uses it in its place within the darwin stdenv. this breaks the cycle when using meson to build pkgconf.

we have done our best to verify that this does not completely explode things. specifically, on aarch64-darwin, we have built `stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv` (stage 2) on top of this change set, and things seem to have built fine. we do not have a darwin machine other than the community builder, and we don't want to strain those resources, so we're not going to do further. hopefully someone from darwin-core can weigh in on whether these changes make sense.

on x86_64-linux, we've also run some assorted pkgconf-using builds: `nodejs`, `mesonlsp`, `tzpfms`, `matio`, `cwal`, `liboprf`, `opensmtpd`, `onagre`, `proxmox-backup-client`, `cava`, `hyprland`, `jay`
note: `muon` and `build2` use `libpkgconf`, and are broken by the api changes here. there is an available update for at least `muon`, but i haven't checked this yet.

¹ slated for removal in 3.1: https://github.com/pkgconf/pkgconf/issues/481

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin (built a `pkgconfig-lite` from stdenv, but NOT top-level `libpkgconf` or `pkgconf-lite`)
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
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567296
base-commit: c667591a836cc52576584e803032fe32c9649fa8
