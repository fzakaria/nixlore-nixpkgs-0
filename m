From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] gnome-themes-extra: disable the GTK2 engine
Date: Wed, 30 Sep 2026 03:20:31 +0000
Message-ID: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome-themes-extra` is listed for removal in #410814, but that should only apply to its
GTK2, which can be disabled with  `--disable-gtk2-engine`.

Otherwise we would lose the `Adwaita`, `Adwaita-dark` and `HighContrast` GTK3 themes, and
the ` HighContrast` icon theme, which is used by various greeters. Keeping the GTK3 parts should also avoid the dark-theme regressions reported in a [comment](https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-2908794741).

### Reverse dependencies

**gimp**: Only uses the GTK2 engine to silence a warning (see #60918). Nothing is actually visibly broken without it.

**Five themes**: These actually only depend on the rendering engine for their GTK2 theme, so removing only the GTK2 part of the theme still allows us to use them under GTK3 and GTK4.

`nixpkgs-review`: 7 packages built, the full closure.

cc @jtojnar @bobby285271, listed for this package on #410814.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---

Written with assistance from Claude Code (Claude Opus 5); reviewed and built locally by me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568480
base-commit: cc4eee35670f596649dc89be3b8a7e255196457b
