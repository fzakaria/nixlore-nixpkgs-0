From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fonts.enableDefaultPackages uses a bitmap font for CJK characters
Date: Fri, 03 Apr 2026 18:42:24 +0000
Message-ID: <504486.c4184710565@nixpkgs.nixlore.dev>
In-Reply-To: <504486@nixpkgs.nixlore.dev>
References: <504486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504486#issuecomment-4184710565
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To try & help make a more informed decision, I checked which fonts other Linux distributions use based on the script/langauge.

I've used the homepages of the [English](<https://en.wikipedia.org/>), [Chinese](<https://zh.wikipedia.org/>), [Japanese](<https://ja.wikipedia.org/>) and [Korean](<https://ko.wikipedia.org/>) Wikipedia websites for testing & determined the used font using the Fonts tab in Firefox DevTools.

If prompted, all distros are installed with GNOME, en-US locale & New York timezone.

My observations:
- Almost all distros tested use Noto Sans CJK for non-Latin scripts (except for NixOS, Debian & Arch Linux's archinstall script)
- Noto Sans sees a mixed usage for Latin across the tested distros.
- Noto Fonts CJK has JP, KR, SC and TC variants. The default fontconfig seems to prefer using the JP variant for all CJK scripts. Ubuntu(-based distros) ship with this.
- Fedora(-based distros) & openSUSE ship custom fontconfig files to change the above behavior: They select the variant based on the language of the content (determined by e.g. the `lang` HTML attribute.) Chinese content uses the SC variant, Japanese uses JP, etc. which can also be observed using the `fc-match sans:lang={en,zh-CN,ja,ko}` command.
  - This behavior seems to be recommended by [the Unicode Consortium](<https://www.unicode.org/faq/han_cjk.html#2>) and the [W3C i18n](<https://www.w3.org/International/questions/qa-lang-why.en.html#fonts>) FAQs

| **Distribution**             | Latin           | Chinese               | Japanese                  | Korean                |
|------------------------------|-----------------|-----------------------|---------------------------|-----------------------|
| **NixOS 25.11**   | DejaVu Sans     | Unifont [^1]          | Unifont [^1]              | Unifont [^1]          |
| **Debian 13**     | DejaVu Sans     | Droid Sans Fallback   | Droid Sans Fallback       | ~~DejaVu Sans~~ [^2]  |
| **Ubuntu 25.10**  | Noto Sans       | Noto Sans CJK JP      | Noto Sans CJK JP          | Noto Sans CJK JP      |
| **Pop!_OS 24.04** | Noto Sans       | Noto Sans CJK JP      | Noto Sans CJK JP          | Noto Sans CJK JP      |
| **Fedora 43**     | Noto Sans       | Noto Sans CJK SC [^3] | Noto Sans CJK JP [^3]     | Noto Sans CJK KR [^3] |
| **Bazzite**       | DejaVu Sans     | Noto Sans CJK SC [^3] | Noto Sans CJK JP [^3]     | Noto Sans CJK KR [^3] |
| **Arch**          | FreeSans        | ~~FreeSans~~ [^2]     | ~~FreeSans~~ [^2]         | ~~FreeSans~~ [^2]     |
| **CachyOS**       | Noto Sans       | Noto Sans CJK JP      | Noto Sans CJK JP          | Noto Sans CJK JP      |
| **openSUSE**      | Liberation Sans | Noto Sans CJK JP [^4] | Noto Sans CJK JP [^4]     | Noto Sans CJK KR [^4] |
| *Windows 11*      | Arial           | Microsoft YaHei       | Yu Gothic                 | Malgun Gothic         |
| *macOS 26*        | San Fransisco   | PingFang SC           | Hiragino Kaku Gothic ProN | Apple SD Gothic Neo   |

[^1]: This font is a bitmap font, instead of a vector font. The font will look pixelated, particularly at higher font sizes & DPI.
[^2]: This font does not have glyphs for this language & renders as tofu characters instead.
[^3]: Fedora(-based distributions) uses a fontconfig to select the appropriate variant (SC/JP/KR) based on the content's langugage.  See [Fedora source](https://src.fedoraproject.org/rpms/google-noto-sans-cjk-vf-fonts/blob/f44/f/65-google-noto-sans-cjk-vf-fonts.conf) and `/etc/fonts/conf.d/65-0-google-noto-sans-cjk-vf-fonts.conf` on a Fedora(-based) installation.
[^4]: openSUSE uses a fontconfig to select the appropriate variant (SC/JP/KR) based on the content's language. See [openSUSE source](https://github.com/openSUSE/fonts-config/blob/f7216ba7971ecf58a5002b899ce64c046b44d098/59-family-prefer-lang-specific-cjk.conf). This fontconfig appears to have a "bug" where it doesnt apply the correct font variant on the Chinese Wikipedia, because the Chinese Wikipedia's lang attribute is set to `zh` (instead of something more explicit like `zh-CN`) which makes the JP variant get selected instead of the SC variant.
