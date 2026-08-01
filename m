From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.markdown: loosen lua dependency to allow 5.4
Date: Sat, 01 Aug 2026 13:29:44 +0000
Message-ID: <547964.c5151633577@nixpkgs.nixlore.dev>
In-Reply-To: <547964@nixpkgs.nixlore.dev>
References: <547964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547964#issuecomment-5151633577
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's curious. According to [the rockspec](https://luarocks.org/manifests/gvvaughan/luaposix-36.3-1.rockspec), luaposix shouldn't have any dependencies, unless the `_MODREV` is `git`, which isn't the case in nixpkgs.
There's [an override](https://github.com/NixOS/nixpkgs/blob/5b4f72e1705a63aace42900610c4db82cb4af0ec/pkgs/development/lua-modules/overrides.nix#L719) that adds two dependencies, including `std-normalize`, which transitively depends on `markdown`.
@khaneliman @teto do you happen to know why those dependencies were added?
