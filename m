From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamzen: use installFonts
Date: Sat, 20 Jun 2026 01:50:02 +0000
Message-ID: <522827.c4755963289@nixpkgs.nixlore.dev>
In-Reply-To: <522827@nixpkgs.nixlore.dev>
References: <522827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522827#issuecomment-4755963289
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the absense; this PR came at a bad time.
```sh
$ # With the patch:
$ fc-match "tamzen for Powerline"
TamzenForPowerline10x20r.ttf: "TamzenForPowerline" "Medium"
$ fc-match "tamzen"
Tamzen10x20r.ttf: "Tamzen" "Medium"
$ # Without the patch:
$ fc-match "tamzen for Powerline"
TamzenForPowerline6x12r.pcf: "TamzenForPowerline" "Regular"
$ fc-match "tamzen"
Tamzen6x12r.pcf: "Tamzen" "Regular"
```
With the patch enabled, I've managed to approximate the correct look by using `tamzen:weight=regular:antialias=false`. This isn't exactly the same in `st` as there are some spacing differences, but with this, the font at least looks like how it should. In my bar (`lemonbar-xft`), the situation is more complicated. Here is how the Powerline separator `u+e0b2` looks like in my setup:

- Without the patch; `tamzen for Powerline:size=14` (fc-match `TamzenForPowerline8x15r.pcf: "TamzenForPowerline" "Regular"`): https://github.com/user-attachments/assets/651cde35-36f1-4d1b-9146-23f41ab3af07 This is how it's meant to be.

- With the patch; `tamzen for Powerline:size=14` (fc-match `TamzenForPowerline10x20r.ttf: "TamzenForPowerline" "Medium"`): https://github.com/user-attachments/assets/3b077e2c-0f7b-4b81-9190-0d1dfc89f862 Here there is some added spacing that shouldn't be there.

- With the patch; `tamzen for Powerline:size=14:weight=regular:antialias=false` (fc-match: `TamzenForPowerline10x20r.ttf: "TamzenForPowerline" "Medium"`) https://github.com/user-attachments/assets/b6d81988-3af9-44ad-bcac-c68ca87b7c96 Now the glyph has a bulge(???), but the spacing is correct.

I patched the patch to delete the `ttf` files before installing the font. Now fc-match reports `bdf` files and I can't see any difference with my setup without the patch (using the `pcf` files). So maybe the `ttf` files are somehow problematic?
