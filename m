From: "ClemensB" <ClemensB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] catppuccin-papirus-folders: keep the icon theme caches
Date: Fri, 06 Nov 2026 19:07:35 +0000
Message-ID: <584127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584127
X-GitHub-Login: ClemensB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Why:** with this theme selected, every GTK3 program start takes about 160 ms longer than with an icon cache (4 ms), measured on my desktop. That is long enough that a launcher such as wofi, opened and typed into straight away, loses the first keystrokes. GTK3 falls back to scanning the theme directories because the package ships no `icon-theme.cache`.

**Cause:** the package does build the caches: `installPhase` runs `gtk-update-icon-cache` for each Papirus theme. gtk3's setup hook (`drop-icon-theme-cache.sh`) then deletes every `icon-theme.cache` again in `preFixupPhases`, which `dontFixup` does not skip. Setting `dontDropIconThemeCache = true` keeps them, as `papirus-icon-theme` already does.

Checked: master's build has 0 `share/icons/*/icon-theme.cache` files, this branch's has 3 (Papirus, Papirus-Dark, Papirus-Light). I have carried the same `overrideAttrs` in my own config since 2026-10-25.

Disclosure: the change, the commit message and this description were drafted with Claude Code (Claude Opus 5.5); I reviewed the diff and the build result before submitting.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584127
base-commit: 343f61b48bed7407ee6fa7b901235a17df44b758
