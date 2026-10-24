From: "ScatteredCognition" <ScatteredCognition@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/config/fonts: Bengali fonts have rendering issues with default font packages
Date: Sat, 24 Oct 2026 11:27:24 +0000
Message-ID: <578274.c6383644375@nixpkgs.nixlore.dev>
In-Reply-To: <578274@nixpkgs.nixlore.dev>
References: <578274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578274#issuecomment-6383644375
X-GitHub-Login: ScatteredCognition
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some additional information from a discussion on NixOS Matrix chat:

1. The `noto-fonts` package(s) do NOT ship any `fontconfig` .conf files (I checked https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/no/noto-fonts/package.nix)
2. The `fontconfig` .conf file naming rules are in [README.in](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/b25ffeabd15b76f86c0c6736f6df2f1b89858010/conf.d/README.in)
3. If the aforementioned `65-nonlatin.conf` references a font that is unavailable, fontconfig falls back to `69-unifont.conf`
4. CJK fonts are well covered by upstream `fontconfig`'s default [`65-nonlatin.conf`](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/blob/b25ffeabd15b76f86c0c6736f6df2f1b89858010/conf.d/65-nonlatin.conf) fallback configuration file. 
Only the CJK languages use the Noto fonts as fallbacks for `serif`,`serif-sans` and `mono`, all other languages use different fonts (incl. my own native language, Bengali)
However, upstream's `system-ui` category of fonts DO seem to use the Noto fonts for basically all the languages
5. I think, replacing the two `fontconfig` .conf files that upstream ships and using Noto Fonts by default [(basically what Fedora does)](https://fedoraproject.org/wiki/Changes/DefaultToNotoFonts)  would solve this whack-a-mole game between upstream `fontconfig` specifying fallback fonts that NixOS doesn't ship by default.
