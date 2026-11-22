From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildMozillaMach: enable Rust SIMD by default
Date: Sun, 22 Nov 2026 01:49:52 +0000
Message-ID: <591555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591555
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option has existed for quite a long time and has also been [enabled in Mozilla’s official build configuration](https://searchfox.org/firefox-main/source/build/mozconfig.rust#1) for a long while too. It’s [already gated upstream to supported architectures](https://searchfox.org/firefox-main/source/js/moz.configure#664-674), so I don't see any need to maintain our own allowlist of architectures for this.

More on the rationale for this change is that a ton of distros already enable this by default, including [Canonical in its Firefox Snap builds](https://github.com/canonical/firefox-snap/blob/stable/snapcraft.yaml#L323), [Arch Linux](https://gitlab.archlinux.org/archlinux/packaging/packages/firefox/-/blob/main/PKGBUILD?ref_type=heads#L137), [openSUSE](https://build.opensuse.org/projects/openSUSE:Factory/packages/MozillaFirefox/files/MozillaFirefox.spec), and [GNU Guix](https://codeberg.org/guix/guix/src/branch/master/gnu/packages/gnuzilla.scm#L536). [OpenBSD also enabled it recently, in September of this year.](https://www.mail-archive.com/ports-changes@openbsd.org/msg180912.html)

The only potential issue is our ESR builds, which may need to disable this feature when we update Rust in nixpkgs. The reason is that when this is enabled, Mozilla enables `portable_simd` in Rust, which hasn’t been stabilized yet. Realistically, though, this (probably) won’t cause any trouble since Mozilla already uses a few unstable features in Firefox even without enabling Rust SIMD.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591555
base-commit: 73c38e38fb74519300e45ff24029a6278f57e8af
