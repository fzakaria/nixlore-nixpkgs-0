From: "kpine" <kpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] scantpaper: 3.0.11 -> 4.0.5
Date: Wed, 18 Nov 2026 09:55:55 +0000
Message-ID: <588469.c6975094010@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469#issuecomment-6975094010
X-GitHub-Login: kpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've been running my own version of this package that I updated with assistance from Claude Code. Initially I was just trying to fix broken icons in 3.0.7 and then ended up migrating to 4.0.4. The results had some similarities with this PR so I've rebased my changes on top of this. Here's a summary of the additional changes (https://github.com/kpine/nixpkgs/compare/scantpaper...scantpaper-updates). Feel free to take what you like if you think any of it is worth adding.

1. [Add missing runtime dependencies](https://github.com/kpine/nixpkgs/commit/90c3d0443744258a27641e251deecbb6ff544839). In addition to `imagemagick` and `jbig2enc` already identified these are missing:
  a. ghostscript_headless: Optional pdf2ps backend for PostScript output
  b. poppler-utils: PDF import, prepend and append, and optional backend for PostScript output
  c. xdg-utils: Email as PDF requires xdg-email
  d. python3Packages.pillow: this is imported directly by scantpaper, but not listed in
  upstream's pyproject.toml, and picked up indirectly in the Nix package, better to be explicit?
  b. imagemagick: I don't think the "Big" version is required at runtime, only for test?
2. [Install Appstream metainfo](https://github.com/kpine/nixpkgs/commit/bb6a462e36fededa2fadfbb5ca0cd0a69f5329a0), per https://github.com/NixOS/nixpkgs/issues/574149
3. [Add documentation](https://github.com/kpine/nixpkgs/commit/630967778a8c6f152003ca422b3bee4a283d9db9): HTML help docs and manpage. With the HTML docs installed "Help" opens a browser to the local docs instead of going to the GitHub project.
4. [Improve test coverage by enabling DE locale tests](https://github.com/kpine/nixpkgs/commit/e97101e8eee62551484a7f97c7094b0c236f4a98): Adding DE locale means some skipped localization tests can now pass
5. [Silence "Fontconfig error" during tests](https://github.com/kpine/nixpkgs/commit/85b787e5840b9b4a5a03d9ce6e91b182d4b054ea): the error seems harmless, but annoying when you're looking at results
6. [Fix translations](https://github.com/kpine/nixpkgs/commit/12e39156930124f0895fa6317e03d7cbd8450dd5): install missing translation files and patch gettext to use them
7. Upgrade [4.0.3 -> 4.0.4](https://github.com/kpine/nixpkgs/commit/f855124ffc0d06a29229bc68a3da8cf450b404b1), this now requires adding adwaita icons for tests
8. [Add fallback to adwaita icons if none are configured](https://github.com/kpine/nixpkgs/commit/e5b1b067967ee09de8c7a549e74d06ad2fed72c7): append the adwaita icon theme to the binary's `XDG_DATA_DIRS` environment so any missing icons will use the default theme.

The only one I don't really understand is 6, specifically the gettext patching. Though without those patches less than half of the UI is properly translated.

Not sure how useful the icon fallback fix, is running without icons configured common enough to care?

Screenshot running in JP locale:

https://github.com/user-attachments/assets/d0cb11cd-a029-471d-aeaf-9959384c8965

These errors are gone with the translation files installed:
```text
DEBUG:scantpaper.i18n:No translations for 'scantpaper' in /nix/store/0l6rcb8cd5in4ddxgfns7n2l5b86hq75-scantpaper-4.0.3/lib/python3.14/site-packages/scantpaper/locale
DEBUG:scantpaper.i18n:No translations for 'scantpaper' in /usr/share/locale
DEBUG:scantpaper.i18n:No translations for 'scantpaper' in /usr/local/share/locale
WARNING:scantpaper.i18n:No translations found for 'scantpaper'; falling back to untranslated strings
```
but the patches are still needed to translate all the dialogs and menus.

I tested the translations with:
```fish
nix build .#scantpaper
# fish shell
set arch (nix build --no-link --print-out-paths .#glibcLocales)/lib/locale/locale-archive
env LOCALE_ARCHIVE=$arch LOCALE_ARCHIVE_2_27=$arch LANG=ja_JP.UTF-8 result/bin/scantpaper --debug
```
Icon toolbar fixes (no theme/icons set):

before fix:
https://github.com/user-attachments/assets/4e4b6ba4-07a0-4ed9-bc4d-2288935ca205

after fix:
https://github.com/user-attachments/assets/4d0dcc09-5a0d-43ab-a194-377646bc3f00
