From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages: update on 2025-11-21
Date: Mon, 24 Nov 2025 15:52:17 +0000
Message-ID: <463867.c3571500905@nixpkgs.nixlore.dev>
In-Reply-To: <463867@nixpkgs.nixlore.dev>
References: <463867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463867#issuecomment-3571500905
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/msgcjdf7icjl3nw7l6ckh7cz51y0jyrm-lualine.nvim-scm-1.rockspec.drv':
>          specified: sha256-IkQHHmdZh6957qiQTYJSXN7yOWjxJzZMhq6An79yBo4=
>             got:    sha256-+ru34zasfJCJOS0z38RnqE2wMGeLfw2GIB/guy1RmAU=
> error: Cannot build '/nix/store/gw12ydlh0rccyx3mjqb30nh887b127qa-vimplugin-luajit2.1-lualine.nvim-scm-1-unstable-scm-1.drv'.
> ```
> 
> :/

Rockspec got updated again upstream after PR and there's no rev to pin to for them with git rockspecs. Assuming it never got a chance to cache in hydra before it got updated. Seems like a flaw in the `knownRockspec` generation based on a never changing url name...
