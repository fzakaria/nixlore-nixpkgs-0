From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: noto-fonts: Missing static formats
Date: Fri, 17 Jul 2026 03:24:52 +0000
Message-ID: <542796.c4998674326@nixpkgs.nixlore.dev>
In-Reply-To: <542796@nixpkgs.nixlore.dev>
References: <542796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542796#issuecomment-4998674326
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh btw, I think I spotted another subtle issue, by falling back to the `/unhinted/` folder, you're forcing the need to have autohinting enabled in fontconfig to have these fonts render correctly as well.

The documentation states this:


> In Noto, we produce unhinted and hinted versions of the font; hinted versions are produced by trying to run ttfautohint with an appropriate script (-D) flag. **(If autohinting fails, the unhinted font is copied to the hinted font path without erroring out.)**


We should be able to *just* copy both the `unhinted/variable-ttf`, and `hinted/ttf` in to the output, 

I'm also unsure what / how hinting is meant to be handled with variable fonts, there's no hinting on them, and they definitely look bad at 9pt on a 96dpi display.
