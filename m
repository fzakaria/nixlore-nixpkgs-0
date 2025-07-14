From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.rocks-dev-nvim: skip tests for lua>=5.2
Date: Mon, 14 Jul 2025 17:07:36 +0000
Message-ID: <425126.rc2205409923@nixpkgs.nixlore.dev>
In-Reply-To: <425126.rc2205406231@nixpkgs.nixlore.dev>
References: <425126@nixpkgs.nixlore.dev> <425126.rc2205406231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425126#discussion_r2205409923
X-GitHub-Login: khaneliman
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

That's what I was curious about after 

>LGTM. I'll push a release with a rockspec that only supports Lua 5.1 (for the whole rocks.nvim suite of plugins).

I thought it was just our test system dependency propagation issue.
