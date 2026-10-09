From: "assawalhy" <assawalhy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: init
Date: Fri, 09 Oct 2026 21:12:15 +0000
Message-ID: <571532.c6089341884@nixpkgs.nixlore.dev>
In-Reply-To: <571532@nixpkgs.nixlore.dev>
References: <571532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571532#issuecomment-6089341884
X-GitHub-Login: assawalhy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NixOS, x86_64-linux, built from 3fc4bd2 (PR head).

**Result: works.** System fonts passed through `extraFontPackages` now show up in ONLYOFFICE Desktop's own font list, including the Arabic families that were previously missing entirely, which is the condition that makes Arabic render instead of `.notdef` boxes.

Before / after, from the app's own font list (`~/.local/share/onlyoffice/desktopeditors/data/fonts/fonts.log`):

| | entries | system fonts |
|---|---|---|
| `nixpkgs` 9.1.0 (no module) | 16 | 0, only `share/desktopeditors/fonts` |
| this PR | 275 | 259 under `/usr/share/fonts` |

(Entries are font files; the log's 281 lines are 275 font files plus the version header and bundled `LICENSE` files.) The objective half of the same evidence: the built FHS env's `/usr/share/fonts` is a symlink to `onlyoffice-fonts-dir`, and that directory contains **259 real font files and 0 symlinks**, exactly the dereferenced set the scanner needs.

Families present after the change include Noto Sans Arabic, Noto Naskh Arabic, Noto Kufi Arabic, Amiri, DejaVu Sans, which is exactly what was missing.

Config used:

```nix
programs.onlyoffice.enable = true;
programs.onlyoffice.extraFontPackages = with pkgs; [ noto-fonts amiri dejavu_fonts ];
```

**Feedback**

- The module defaults to all of `config.fonts.packages`. On this machine that pulled Nerd Fonts and icon fonts into the document font picker, which they have no business being in (and adds a lot of dereferenced disk). A `programs.onlyoffice.fontPackages` option that defaults to `config.fonts.packages` would let people narrow it without changing the default for anyone else. (Same point @joonhoekim raised on the previous PR.)
- Worth a doc note that `programs.onlyoffice` is the desktop app and is distinct from `services.onlyoffice` (the web build), easy to confuse.
- Disk cost of dereferencing is real but reclaimed by `nix store optimise`, as the PR body says. Fine.

Would love to see this land. It fixes a four-year-old problem (ONLYOFFICE/DocumentServer#1859), and the wrapper-only rebuild is a nice touch.
