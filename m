From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.rocks-dev-nvim: skip tests for lua>=5.2
Date: Mon, 14 Jul 2025 17:59:58 +0000
Message-ID: <425126.rc2205504756@nixpkgs.nixlore.dev>
In-Reply-To: <425126.rc2205406231@nixpkgs.nixlore.dev>
References: <425126@nixpkgs.nixlore.dev> <425126.rc2205406231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425126#discussion_r2205504756
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -966,7 +966,8 @@ in
>  
>    rocks-dev-nvim = prev.rocks-dev-nvim.overrideAttrs (oa: {
>  
> -    doCheck = true;
> +    # E5113: Error while calling lua chunk [...] pl.path requires LuaFileSystem
> +    doCheck = luaOlder "5.2";

This explains the issue: https://github.com/nvim-neorocks/lux/issues/715#issuecomment-2895873648

TL;DR: it's because the tests use Neovim as the Lua interpreter and busted tries to `require` a Lua module written in C that was compiled against an incompatible Lua version.
