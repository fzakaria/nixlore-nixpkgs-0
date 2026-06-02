From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamzen: use installFonts
Date: Tue, 02 Jun 2026 02:42:00 +0000
Message-ID: <522827.c4598247713@nixpkgs.nixlore.dev>
In-Reply-To: <522827@nixpkgs.nixlore.dev>
References: <522827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522827#issuecomment-4598247713
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems to break some setups that previously worked, like mine.  For instance, with this change, when I run (on X11)
```bash
st -f 'tamzen:size=14'
```
I now get a blurry anti-aliased(?) version of the font, ruining the point of it being a bitmap font. Also there seems to be some kind of different spacing that is noticeable when using Powerline symbols (using `tamzen for Powerline`).  The antialiasing issue is mitigated by instead using `tamzen:size=14:antialias=false`, which also improves the spacing, but does some weird stuff with the Powerline symbols.

The font seems to be as it should be when loaded into a TTY.

I don't know enough about fonts or `install-fonts.sh` to have any idea of what the issue could be, or how it could be fixed so as to not break current setups.
