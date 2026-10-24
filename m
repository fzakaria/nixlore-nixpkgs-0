From: "ScatteredCognition" <ScatteredCognition@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/config/fonts: Bengali fonts have rendering issues with default font packages
Date: Sat, 24 Oct 2026 10:35:43 +0000
Message-ID: <578274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578274
X-GitHub-Login: ScatteredCognition
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

## Description

For Bengali fonts, and most likely for other complex non-Latin scripts (such as Bengali, Devanagari, Arabic, Malayalam, Telugu, etc.) too, DEs and applications in NixOS tend to render deformed glyphs, broken conjuncts (e.g. Bengali `ক্ + ট = ক্ট`), and missing ligatures out-of-the-box when using `fonts.enableDefaultPackages = true;`

This is not caused by any missing fonts, but rather due to a fontconfig fallback caused by `freefont_ttf` and upstream fontconfig's [`69-unifont.conf`](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/b25ffeabd15b76f86c0c6736f6df2f1b89858010/conf.d/69-unifont.conf):

## How other distros handle this

By far, out of all the Linux distros I have tried, Fedora Linux has the best font rendering for non-Latin i18n scripts OOTB.
Looking in further, Fedora Linux has been using Noto Fonts since Fedora 36 ([Changelog](https://fedoraproject.org/wiki/Changes/DefaultToNotoFonts))
I believe It would be beneficial for NixOS to also do the same for the sake of Internationalization/Localization purposes, especially considering how non-Latin scripts can be borderline unusable OOTB on a default NixOS install with the default font packages installed.

### Steps to reproduce

1. Set `fonts.enableDefaultPackages = true;` and perform a NixOS rebuild via `nixos-rebuild`
2. Look at any Indic/CJK/Non-Latin text being rendered by anything that uses fontconfig (I specifically tested with Bengali as it is my native language)
2.1. The effect is most prominent at GNOME Shell's top bar, you can set `i18n = extraLocales = "bn_BD/UTF-8";`, then switch your Locale to `bn_BD` in GNOME Settings and after a logout/reboot, observe that the Date and Time section located at the middle of the top bar has now switched to Bengali, with extremely bad font rendering

### Expected behaviour

- The non-Latin fonts should atleast be readable and look acceptable, if not good.
- The non-Latin fonts for Bengali (and most likely other Indic languages) render so bad that they are borderline unreadable.

### Screenshots

Example (Using `fonts.enableDefaultPackages = true;` ) (Bengali, cropped screenshot taken of GNOME's top bar):
https://github.com/user-attachments/assets/b835fab3-2c6b-44c9-a7da-d48a8db992f0

Fixed (While using `fonts.enableDefaultPackages = false;` and Noto fonts being explicitly set as default in `fonts.fontconfig.defaultFonts`)

https://github.com/user-attachments/assets/761c5bed-191d-471b-a7bb-b75395bb8379

### Relevant log output
```console

```
### Additional context

## Technical Root Cause ("What Happens Where")

1. **Issue with GNU Freefonts**: `freefont_ttf` (GNU FreeFont, last released in 2012, couldn't attach permalink for the claim as their upstream git kept refusing to connect) seem to be the main culprit, for some reason the font rendering of Freefonts is extremely ugly for Bengali (and likely other Indic/non-Latin scripts too).

According to an AI inquiry by Gemini (might be wrong, need to factcheck further) "Freefonts contain basic glyph outlines for non-Latin Unicode blocks, but **completely lack modern OpenType Layout tables (`GSUB` / `GPOS`)** required by HarfBuzz to assemble complex conjuncts, ligatures, and vowel signs".

2. **Upstream `fontconfig`'s default config**: Upstream fontconfig ships [`69-unifont.conf`](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/b25ffeabd15b76f86c0c6736f6df2f1b89858010/conf.d/69-unifont.conf):, which injects `FreeSans` and `FreeSerif` directly into the generic `sans-serif` and `serif` `<prefer>` lists.

3. **The result**: When an interface font like `Adwaita Sans`, `Cantarell`, or the default `DejaVu Sans` that lacks glyphs for non-Latin text is given non-Latin text like Bengali, Fontconfig looks through the fallback chain, sees `69-unifont.conf` declaring GNU Freefonts as default, and uses those as substitutions over other fonts like Noto Fonts, which results in the horrendous rendering.

Furthermore, [`fonts.enableDefaultPackages`](https://github.com/NixOS/nixpkgs/blob/da6dc0e7b26060f2f71ce3ef7088fb56ee44fa36/nixos/modules/config/fonts/packages.nix#L41-L55) already includes `noto-fonts-cjk-sans`, `noto-fonts-cjk-serif`, and `noto-fonts-color-emoji`, but has omitted the `pkgs.noto-fonts` package (the primary package providing coverage for all other "living" and "historic" scripts).

---

## How it currently impacts NixOS

1. **GNU Freefonts being installed in [`nixos/modules/config/fonts/packages.nix`](https://github.com/NixOS/nixpkgs/blob/da6dc0e7b26060f2f71ce3ef7088fb56ee44fa36/nixos/modules/config/fonts/packages.nix#L42-L54)**:
   * **Lines 42–54**: When `fonts.enableDefaultPackages = true` (or defaulted), `pkgs.freefont_ttf` is placed in `fonts.packages`, registering `FreeSans.ttf`, `FreeSerif.ttf`, and `FreeMono.ttf` into the system font cache.
   * `noto-fonts-cjk-sans` (line 50), `noto-fonts-cjk-serif` (line 51), and `noto-fonts-color-emoji` (line 52) are installed, but `pkgs.noto-fonts` is omitted.

2. **Upstream fontconfig using ``69-unifont.conf`` in [`nixos/modules/config/fonts/fontconfig.nix`](https://github.com/NixOS/nixpkgs/blob/ce05065a6f2266691187419ff020c7947f562a6d/nixos/modules/config/fonts/fontconfig.nix#L202-L225)**:
   * **Lines 202–205**: All `*.conf` files from `pkgs.fontconfig` are symlinked into `/etc/fonts/conf.d/`.
   * This unconditionally links `69-unifont.conf`, an upstream config dating back to 2003 that explicitly forces `FreeSans` into `<prefer>` for `sans-serif`, and `FreeSerif` into `serif`.
   * Even if a user does not enable `freefont_ttf` directly, any transitive dependency pulling it in (e.g. TeX Live or container sandboxes) falls back on `69-unifont.conf` and has ugly Bengali/Indic non-Latin font rendering of GNU Freefonts as a result.

---

### System metadata

faeizmahrus@dell-nixos ~
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.05 (Yarara), 26.05.20261013.a033e66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/mcw86k11xl4bnd6mhb7b93l34kxr13lz-source`

### Notify maintainers

@SandaruKasa

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578274
