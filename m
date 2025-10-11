From: "mcsimw" <mcsimw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: fix allowBitmaps option
Date: Sat, 11 Oct 2025 02:13:17 +0000
Message-ID: <450484.c3392750906@nixpkgs.nixlore.dev>
In-Reply-To: <450484@nixpkgs.nixlore.dev>
References: <450484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450484#issuecomment-3392750906
X-GitHub-Login: mcsimw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm curious, could we do a bisection of nixpkgs to find the commit which introduced this issue?
> 
> due to #422662 after fontconfig upgraded [Add bitmap-conf build option to choose default bitmap conf ](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/15cf5fb89701fd662231bc541e84696559fd26e0)

nixos-unstable branch had  https://github.com/NixOS/nixpkgs/pull/422662 for already a month, soo that can't be it. This problem was introduced in a very recent revision of nixpkgs.

The `/etc/fonts/conf.d`  directory did not contain a symlink to `70-no-bitmaps-except-emoji.conf` in older nixpkgs revisions where 2.17.1 was already used. 

Yes the nix store contained `70-no-bitmaps-except-emoji.conf`  but it was not symlinked to the /etc/fonts/conf.d (at least  under normal circumstances).    

The commit that started symlinking  `70-no-bitmaps-except-emoji.conf`  to `/etc/fonts/conf.d` as of the last few days is the problem as far as I can tell.
