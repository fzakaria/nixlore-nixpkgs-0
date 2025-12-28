From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] font-{{arabic,cursor,daewoo,dec,jis,misc}-misc,ibm-type1,misc-meltho}: refactor, move to pkgs/by-name and rename from xorg namespace
Date: Sun, 28 Dec 2025 11:16:12 +0000
Message-ID: <462085.c3694665519@nixpkgs.nixlore.dev>
In-Reply-To: <462085@nixpkgs.nixlore.dev>
References: <462085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462085#issuecomment-3694665519
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well [the font directory was changed in xorg in the X11R7.7 release in 2012](https://www.x.org/releases/X11R7.7/doc/xorg-docs/ReleaseNotes.html#Default_font_installation_directory)
X11R6 used `/lib/X11/fonts/`
everything after that uses `$prefix/share/fonts`
the old unloved nixpkgs xorg packages have just stayed on the old path for 13 more years.

I tried looking into the evilwm source code, but that just calls `XLoadQueryFont` from `libx11`, so i have no clue why that fails.
Maybe a Xorg bug, maybe something is misconfigured somewhere in nixpkgs.
I'm unsure on how to track this down further.
