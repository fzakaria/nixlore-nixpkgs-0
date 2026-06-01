From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brlcad: 7.38.2 -> 7.42.2
Date: Mon, 01 Jun 2026 06:04:06 +0000
Message-ID: <515775.c4589969921@nixpkgs.nixlore.dev>
In-Reply-To: <515775@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775#issuecomment-4589969921
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked deeper, and the problem is in the `bext` "source-dependency":
> 
> ```
> du -hs /nix/store/0q81diwx9i5y99pjhjfr09q96y15a0wn-source
> 5.2G    /nix/store/0q81diwx9i5y99pjhjfr09q96y15a0wn-source
> ```

I'm still too fresh in nixos to encounter this. I guess a `postFetch` stripping unused source code should help?

> BTW, `brlcad` hasn't succeeded once on Hydra since the end of 2024 (!) https://hydra.nixos.org/job/nixos/unstable/nixpkgs.brlcad.x86_64-linux/all
> 
> Maybe we should add `meta.hydraPlatforms = [ ];` to avoid the build which is bound to fail – at least until there's some chance.

I know, that's literally the reason I looked into this. This PR fixed the compilation issue. Now only needs to figure out the hydra problem...
