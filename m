From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deprecate neovimUtils.makeNeovimConfig
Date: Fri, 20 Mar 2026 00:19:27 +0000
Message-ID: <499573.rc2963397515@nixpkgs.nixlore.dev>
In-Reply-To: <499573.rc2948564980@nixpkgs.nixlore.dev>
References: <499573@nixpkgs.nixlore.dev> <499573.rc2948564980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499573#discussion_r2963397515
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

wrapperArgs were set by `makeNeovimConfig` based on `extraLuaPackages` . In a previous PR, I've added `extraLuaPackages` directly to `wrapNeovimUnstable` so it should be backwards compatible, ie. we now forward the argument instead of converting it into wrapperArgs. My doubt is that it used to be a wrapping argument while now it appears in the generated config. I need to revisit to make sure it doesn't break this. Low prio so not sure when I'll do it.
