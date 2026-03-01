From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: default temp directory to /tmp if too long
Date: Sun, 01 Mar 2026 15:04:25 +0000
Message-ID: <495501.c3980192926@nixpkgs.nixlore.dev>
In-Reply-To: <495501@nixpkgs.nixlore.dev>
References: <495501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495501#issuecomment-3980192926
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > LGTM. Let's wait until the tests run in CI.
> 
> I think we should lower it to ~30 or ~38. By only using `gettempdir()` we omit the path `nixos-rebuild.47i6dz8c` from the length, which would mean if we used 60, it should be 38 instead. If we imagine the case with the incredibly long FQDN, then it should be 30.
> 
> With a limit of 30, we should also be able to still use tmpdirs such as `/run/user/1000/tmp.X28g1DomJ5` (20 bytes).
> Could even be 35, just to give it some overhead :)
> 
> What makes sense to you @thiagokokada ?

30 looks fine.
