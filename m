From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] font-{{arabic,cursor,daewoo,dec,jis,misc}-misc,ibm-type1,misc-meltho}: refactor, move to pkgs/by-name and rename from xorg namespace
Date: Sat, 27 Dec 2025 08:49:34 +0000
Message-ID: <462085.c3693840809@nixpkgs.nixlore.dev>
In-Reply-To: <462085@nixpkgs.nixlore.dev>
References: <462085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462085#issuecomment-3693840809
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up since I don't have time to debug this properly...

I'm quoting my [commit message](https://github.com/openlab-aux/vuizvui/commit/cecfae5bcf90182d89768a1b6eb5412816a1b74f) here:

> I've bisected the regression to the following nixpkgs commit:
>
> https://github.com/NixOS/nixpkgs/commit/f8a26c443a08644b37d0775bd637bc0901959190
> 
> The commit in question has changed the path to `$out/share/fonts/X11/misc/fonts.alias` and so EvilWM bails with the
following message when starting:
>
> ```
> couldn't find a font to use: try starting with -fn fontname
> ```

So essentially the path for fonts.alias has changed from `/lib/X11/fonts/misc/fonts.alias ` to `/share/fonts/X11/misc/fonts.alias`, but I'm not sure whether it's *supposed* to be `/share/fonts/X11` now, but EvilWM is unable to find the `variable` font.
