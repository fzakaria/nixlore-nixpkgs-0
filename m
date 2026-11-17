From: "dlarochette" <dlarochette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] brother-pe-core, brother-pe-cli, brother-pe-fuse, embroid, inkscape-extensions.brother-pe: init
Date: Tue, 17 Nov 2026 18:57:44 +0000
Message-ID: <589613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589613
X-GitHub-Login: dlarochette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New packages for the Brother USB embroidery card reader/writer (USB ID `04f9:2100`, sold with PED-Basic and PE-Design), which has no Linux support upstream:

- `brother-pe-core` — `libbrother-pe`: card writer protocol (libusb), card image codec, embroidery formats (PES, PEC, DST, EXP, JEF, VP3, XXX, G-code, SVG), PNG rendering. Also ships the udev rule (`lib/udev/rules.d/70-brother-pe.rules`, `TAG+="uaccess"`); on NixOS: `services.udev.packages = [ pkgs.brother-pe-core ];`. Homepage: https://gitlab.com/dlarochette/brother-pe-core
- `brother-pe-cli` — the `brother-pe` command (read, back up, compose and write cards, convert designs, freedesktop thumbnailer). https://gitlab.com/dlarochette/brother-pe-cli
- `brother-pe-fuse` — the card mounted read-only with FUSE, with generated previews. https://gitlab.com/dlarochette/brother-pe-fuse
- `embroid` — Qt 6 application replacing PED-Basic (browse, preview, transform, print, compose and write cards). https://gitlab.com/dlarochette/embroid
- `inkscape-extensions.brother-pe` — Inkscape extension writing Ink/Stitch designs to a card, for `inkscape-with-extensions` next to `inkscape-extensions.inkstitch`. https://gitlab.com/dlarochette/brother-pe-inkstitch

All are GPL-3.0-or-later; I am the upstream author and add myself as maintainer. The card protocol was obtained for interoperability; no Brother code or data is shipped (the few fixed data blocks needed to compose cards are extracted at run time from the user's own `CardIO.dll`).

Each package runs its upstream test suite in `checkPhase` (the FUSE mount test skips itself without `/dev/fuse`; the GUI test runs offscreen).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

**Automation disclosure:** these packages and this PR description were prepared with Claude Code (Claude Opus 5.5); each commit carries an `Assisted-by:` trailer. Opened as a draft: I will review it myself before marking it ready.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01YHuDiyGuTuvVS78S5fmKsF

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589613
base-commit: 6e62665457c2aec20f5f981ecf1f2f1a05538c24
