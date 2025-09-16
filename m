From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-sddm: fix custom background substitution
Date: Tue, 16 Sep 2025 00:35:37 +0000
Message-ID: <442829.c3294439191@nixpkgs.nixlore.dev>
In-Reply-To: <442829@nixpkgs.nixlore.dev>
References: <442829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442829#issuecomment-3294439191
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we need to explicitly set `CustomBackground` to `false` if no background is provided, since it defaults to `true` now.
> 
> Something like this: https://github.com/NixOS/nixpkgs/pull/443138/files

@snorrwe Based on my review of the upstream code and testing of the theme, if you make the proposed change, the default upstream behavior of applying a transparent overlay background (https://github.com/catppuccin/sddm/blob/main/src/backgrounds/wall.png) is no longer applied as `CustomBackground` is set to `false`.

In my opinion, the default upstream behavior should be preserved.

That said, it would be nice to have the option to have no background at all. Therefore, I have added an option called `disableBackground` that defaults to `false`. If that option is set to `true`, no background will be used.
