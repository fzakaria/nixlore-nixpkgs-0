From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ace-of-penguins: help triggers segfault
Date: Thu, 09 Jul 2026 14:44:46 +0000
Message-ID: <538503.c4926282987@nixpkgs.nixlore.dev>
In-Reply-To: <538503@nixpkgs.nixlore.dev>
References: <538503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538503#issuecomment-4926282987
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue comes from `XLoadQueryFont` in the help function failing to pick up X11 fonts.
```c
...
    sprintf(name, "*-%s-%s-%s-*--*-%d-*-*-*-*-*-*",
	    i & STYLE_TT ? "courier" : use_helvetica ? "helvetica" : "times",
	    i & STYLE_B ? "bold" : "medium",
	    i & STYLE_I ? ((i & STYLE_TT || use_helvetica) ? "o" : "i") : "r",
	    i & STYLE_BIG ? bigpoints : smallpoints);
    fonts[i] = XLoadQueryFont(display, name);
  }
  fonts[MENU_FONT] =
    XLoadQueryFont(display, "*-helvetica-medium-r-normal--*-100-*-*-*-*-*-*");
  for (i=0; i<17; i++)
  {
    if (!fonts[i])
      fonts[i] = XLoadQueryFont(display, i & STYLE_TT ? "fixed" : "variable");
    thin_space[i] = XTextWidth(fonts[i], " ", 1);
...
```Those are loaded in X11 desktop environments, but not in Wayland ones (tested in your VM).

**X11: KDE Plasma**
```bash
[nix-shell:~]$ xlsfonts | grep -Ei '100dpi|adobe|helvetica|times|courier' | head
-adobe-courier-bold-o-normal--0-0-100-100-m-0-iso10646-1
-adobe-courier-bold-o-normal--0-0-100-100-m-0-iso8859-1
-adobe-courier-bold-o-normal--0-0-100-100-m-0-iso8859-10
-adobe-courier-bold-o-normal--0-0-100-100-m-0-iso8859-13
-adobe-courier-bold-o-normal--0-0-100-100-m-0-iso8859-14
-adobe-courier-bold-o-normal--0-0-100-100-m-0-iso8859-15
-adobe-courier-bold-o-normal--0-0-100-100-m-0-iso8859-2
-adobe-courier-bold-o-normal--0-0-100-100-m-0-iso8859-3
-adobe-courier-bold-o-normal--0-0-100-100-m-0-iso8859-4
-adobe-courier-bold-o-normal--0-0-100-100-m-0-iso8859-9
```
**Wayland: KDE Plasma**
```bash
[nix-shell:~]$ xlsfonts | grep '100dpi|adobe|helvetica|times|courier' | head

```
User has to specifically pass those via `xset` (I used [font-adobe-100dpi](https://search.nixos.org/packages?channel=unstable&query=font-adobe) here). Then they get picked up and the game won't crash.
