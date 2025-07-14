From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.rocks-dev-nvim: skip tests for lua>=5.2
Date: Mon, 14 Jul 2025 17:14:36 +0000
Message-ID: <425126.rc2205422442@nixpkgs.nixlore.dev>
In-Reply-To: <425126.rc2205406231@nixpkgs.nixlore.dev>
References: <425126@nixpkgs.nixlore.dev> <425126.rc2205406231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425126#discussion_r2205422442
X-GitHub-Login: MattSturgeon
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

I'm not familiar with this package, so I'll defer to your judgement.

If this package was untested (but apparently working) until recently, and then a checkPhase (incompatible with older versions) was recently added, then disabling it seems fine.

I guess the proof will be in whether users report issues with the older versions.
