From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libertinus: use installFonts
Date: Sat, 18 Jul 2026 20:27:50 +0000
Message-ID: <515634.c5012805602@nixpkgs.nixlore.dev>
In-Reply-To: <515634@nixpkgs.nixlore.dev>
References: <515634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515634#issuecomment-5012805602
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see what's happening. When using latex and fonts installed system-wide, latex will also scan system font directories when specifying a font by its filename as opposed to just by name, so you can write `\setmathfont{LibertinusMath-Regular.otf}`

But, when doing it as part of a derivation like this, the only knowledge of font paths comes solely from fontconfig, which only gives out the ttf. At least that's my theory.

I really don't love the idea of splitting outputs a bunch, since it makes the general use case more annoying.

You can give Kpathsea a hand by setting `OSFONTDIR = pkgs.lib.makeSearchPath "share/fonts" [ pkgs.libertinus ];` which will let you refer to filenames again.
