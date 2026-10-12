From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] scummvm: 2026.3.0 -> 2026.4.0, modernize, init games
Date: Mon, 12 Oct 2026 17:08:19 +0000
Message-ID: <573278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573278
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/scummvm/scummvm/releases/tag/v2026.4.0
- Diff: https://github.com/scummvm/scummvm/compare/v2026.3.0...v2026.4.0

# LLM DISCLAIMER

I used Claude Code to help me. It helped find all the undeclared dependencies, assessing optional features, creating the test block, determining if the `configurePlatforms` and `NIX_CFLAGS_COMPILE` were still needed, and assembling all the untracked freeware games and wrapper changes there. I had it look through upstream CI and documentation, Flatpak manifest, and AUR script to see where nixpkgs differed and made calls on what made sense. The bump and 'modernization' commits are 100% unassisted. I've tested everything as I normally do and feel these are good changes, and brings us to feature parity with other packaging systems.

I'm not particularly proud of it. I've added the necessary commit trailer.

- Bump to latest version
- Modernize it with new nixpkgs standards
- Run `pedantix` formatting
- Add untracked freeware games
- Fix unresolvable links for older games
- Add previously unsupported features: [text-to-speech](https://docs.scummvm.org/en/latest/settings/accessibility.html), [cloud save](https://docs.scummvm.org/en/latest/settings/cloud.html), [Discord RPC support](https://docs.scummvm.org/en/latest/settings/misc.html#miscellaneous), [LAN support](https://docs.scummvm.org/en/latest/settings/lan.html#lan)
- Add more audio options/libs: sndio, opempt
- Add upstream tests
- Add me to maintainers

@iedame Wiling to test Darwin?

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573278
base-commit: 8d71b6f9b2c06470b95ebbfa857cc70890976d07
