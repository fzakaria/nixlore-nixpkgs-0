From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fonts.enableDefaultPackages uses a bitmap font for CJK characters
Date: Sat, 28 Mar 2026 20:39:27 +0000
Message-ID: <504486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504486
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue

Currently, `fonts.enableDefaultPackages` does not include any adequate fonts that cover CJK characters, except Unifont, which is a bitmap font. Bitmap fonts result in pixelated characters, especially at higher font sizes or DPI.

For reference, a screenshot of the NixOS installer image browsing Japanese Wikipedia on Firefox:

https://github.com/user-attachments/assets/5933fe04-ab5d-4ff4-880f-3401b0c508ad

Chromium recently stopped rendering Unifont (and presumably other bitmap fonts) for unknown reasons, which makes viewing CJK text impossible on the default font packages (see also #463615):

https://github.com/user-attachments/assets/af1707c1-b784-4b29-b363-66dc831108ba

## Adding a new CJK font

Adding a (vector-based) CJK (sans-)serif font to the default font packages would be the obvious solution here.

Currently,  `dejavu_fonts` is used as the default (sans-)serif font. There are no DejaVu fonts that cover CJK characters. Noto could be used instead, which provides CJK fonts `noto-fonts-cjk-sans` and `noto-fonts-cjk-serif`. I would propose adding both Noto CJK fonts to the default font packages, however, I'm unsure if mixing DejaVu & Noto Fonts like that makes much sense.

For reference, here is my NixOS installation browsing Japanese Wikipedia on Firefox using Noto Sans CJK:

https://github.com/user-attachments/assets/8a980090-522c-4f49-9d2d-2a1cbbaee1d1

## Replacing DejaVu?

Perhaps it would make sense to *also* replace `dejavu_fonts` with `noto-fonts`?

- Bitstream Vera used to be the default (sans-)serif font a very long time ago, but got replaced with DejaVu in 2014 on https://github.com/NixOS/nixpkgs/commit/57ba2093bf88720bc3bc3a8e3ac65260404df714 with the reasoning that DejaVu is a superior font & the default Fontconfig needed it.
- As of 2021, the default Fontconfig now prefers Noto over DejaVu. See this upstream commit: https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/ad70d785974992c569b30108923875e5b5e9dc5e
- Fedora has changed its default Font for various languages to Noto Sans for consistent text rendering: https://fedoraproject.org/wiki/Changes/DefaultToNotoFonts
- Although Debian [didn't seem to follow suit?](https://packages.debian.org/sid/fonts-recommended) changing the default font, there is a relevant message in the Debian mailing list which may be of interest: https://lists.debian.org/debian-desktop/2023/09/msg00001.html

Perhaps nixpkgs should replace DejaVu with Noto for the default (sans-)serif font? Would it make justifying adding `noto-fonts-cjk-{sans,serif}` to the default fonts easier?

## Closing

I believe a bitmap font for CJK scripts is not an acceptable default. The default font packages has to get updated to include a vector CJK font. I'm unsure whether the right choice is to just add Noto CJK, or to also replace DejaVu with Noto for consistency reasons. Hence I'm opening this issue, to hopefully spark a discussion & come to a satisfactory solution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504486
