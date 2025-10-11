From: "kimine" <kimine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: fix allowBitmaps option
Date: Sat, 11 Oct 2025 04:13:27 +0000
Message-ID: <450484.c3392886660@nixpkgs.nixlore.dev>
In-Reply-To: <450484@nixpkgs.nixlore.dev>
References: <450484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450484#issuecomment-3392886660
X-GitHub-Login: kimine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > > I'm curious, could we do a bisection of nixpkgs to find the commit which introduced this issue?
> > > > 
> > > > 
> > > > due to #422662 after fontconfig upgraded [Add bitmap-conf build option to choose default bitmap conf ](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/15cf5fb89701fd662231bc541e84696559fd26e0)
> > > 
> > > 
> > > nixos-unstable branch had #422662 for already a month, soo that can't be it. This problem was introduced in a very recent revision of nixpkgs.
> > > The `/etc/fonts/conf.d` directory did not contain a symlink to `70-no-bitmaps-except-emoji.conf` in older nixpkgs revisions where 2.17.1 was already used.
> > > Yes the nix store contained `70-no-bitmaps-except-emoji.conf` but it was not symlinked to the /etc/fonts/conf.d (at least under normal circumstances).
> > > The commit that started symlinking `70-no-bitmaps-except-emoji.conf` to `/etc/fonts/conf.d` as of the last few days is the problem as far as I can tell.
> > 
> > 
> > fontconfig 2.17.1 was merged to nixos-unstable last week. my nix config repo pin rev [7df7ff7d8e00218376575f0acdcc5d66741351](https://github.com/NixOS/nixpkgs/tree/7df7ff7d8e00218376575f0acdcc5d66741351). you can see the [fontconfig.nix](https://github.com/NixOS/nixpkgs/blob/7df7ff7d8e00218376575f0acdcc5d66741351/pkgs/development/libraries/fontconfig/default.nix) version was 2.16.2.
> 
> https://github.com/NixOS/nixpkgs/tree/nixos-unstable/pkgs/development/libraries/fontconfig
> 
> it looks to me like it happened last month, unless I am not reading something correctly or lacking some understanding.
> 
> [fontconfig: 2.16.2 -> 2.17.1](https://github.com/NixOS/nixpkgs/commit/027094de97fd6dfe9ba1fa44c57d75701b5f1c35)
> 
> last month on github
> 
> Also I am on nixpkgs master and noticed it I think the day before I opened the issue which was 3 days ago. And I update multiple times a day my flake, and rebuild multiple times a day.

#444862 was merged into master last week, this PR contain the fontconfig upgrade commit.
https://github.com/NixOS/nixpkgs/pull/444862/files#diff-c8a5cfa1910f5659b9151b8826f55ee4c4ad0ab12475e1a3b43a63d6273bfe1f
