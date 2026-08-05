From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.markdown: loosen lua dependency to allow 5.4
Date: Wed, 05 Aug 2026 13:46:00 +0000
Message-ID: <547964.c5192560078@nixpkgs.nixlore.dev>
In-Reply-To: <547964@nixpkgs.nixlore.dev>
References: <547964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547964#issuecomment-5192560078
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> std-normalize last version is 9 years old

No, it's 9 _days_ old. 

This is part of the source of what broke, as they added ldoc in the most recent release https://github.com/lua-stdlib/normalize/compare/v2.0.3...v2.0.4#diff-a4df804eeb29a9665dd0d90cd96bc31fbb779dc7ab6cd3a4e4a322bd902ce9a1R34, which we pulled in in https://github.com/NixOS/nixpkgs/commit/760ceada585f87bcc6d7b3bfff2f960f61fd16cd

luaposix's dependence on std.normalize is our own doing https://github.com/NixOS/nixpkgs/commit/d70a7b6eb825a308f5be09d3e8a13d4d2aaeb93a#diff-4a3312cc72a0a9ab688ae6d784dc3121e925682f2fdcdcd0790b4fef3c914ba7R617 but it appears that dependence was removed in 2019 https://github.com/luaposix/luaposix/commit/09295f929902ce7f4066c520d69a22deed025fcf. Removing that std.normalize from the override still allows luaposix to build for me on aarch64-linux.

Prior to the nixpkgs update, pinnacle worked fine, but luaposix->std.normalize->ldoc->markdown is now broken on 5.4. It's not just a pinnacle problem. Yes, I could downgrade (5.2+ is supported) or override luaPackages in pinnacle, and if y'all prefer not to fix this globally I will. But it seems to me we're causing our own breakage by introducing the override to luaposix, which both it and std.normalize advertise as supported on 5.4. 

fwiw, fixing this in the nixpkgs pinnacle package will not help upstream if/when they get around to updating their flake.lock. https://github.com/pinnacle-comp/pinnacle/blob/12d0241ea6ef612d7e31596e4b2efb4c38565e83/nix/packages/default.nix#L59 . I'll open a PR there if we want to hack this into the pinnacle package instead.
