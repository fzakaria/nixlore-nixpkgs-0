From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deprecate neovimUtils.makeNeovimConfig
Date: Mon, 23 Mar 2026 15:59:24 +0000
Message-ID: <499573.rc2975983246@nixpkgs.nixlore.dev>
In-Reply-To: <499573.rc2948564980@nixpkgs.nixlore.dev>
References: <499573@nixpkgs.nixlore.dev> <499573.rc2948564980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499573#discussion_r2975983246
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -145,45 +144,36 @@ let
> [...]
> +          "LUA_PATH"
> +          ";"
> +          (neovim-unwrapped.lua.pkgs.luaLib.genLuaPathAbsStr luaEnv)
> +          "--prefix"
> +          "LUA_CPATH"
> +          ";"
> +          (neovim-unwrapped.lua.pkgs.luaLib.genLuaCPathAbsStr luaEnv)
> +        ];

I hesitated keeping the old behavior (aka no breaking change) but:
1. the problem should appear only if you set `wrapRc` to false, aka you run an already peculiar config
2. if we want to replace old wrapper with new one, it might be better to introduce little breaking changes gradually rather than all at once. I've documented instead the behavioral change in the release notes. Also it makes one single code path which is easier to reason about. If this raises complaints, it's easy enough to restore old behavior.
