From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Fri, 15 May 2026 07:02:38 +0000
Message-ID: <519733.rc3246460934@nixpkgs.nixlore.dev>
In-Reply-To: <519733.rc3245042513@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev> <519733.rc3245042513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#discussion_r3246460934
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
> @@ -28,11 +28,12 @@ let
> [...]
>      __intentionallyOverridingVersion = true;
>      rockspecVersion = old.rockspecVersion;
> -
> -    extraConfig = ''
> -      -- to create a flat hierarchy
> -      lua_modules_path = "lua"
> -    '';
> +    luarocksConfig = {

Not a blocker, but: Since luarocks configs may have nested attributes, wouldn't it be better to use [`lib.recursiveUpdate`](https://nixos.org/manual/nixpkgs/stable/#function-library-lib.attrsets.recursiveUpdate)?
IIRC, `//` can drop nested attributes from the lhs.
Not sure if it matters as long as the rhs doesn't update any attributes that themselves are attrsets.

> Whereas before they would have needed to either set this themselves, or some kind of patch to extend the cpath themselves some other way.

We add luarocks packages' modules to the `LUA_CPATH`/`LUA_PATH` so Neovim can find them them when if they've not on the runtimepath.
Does that get lost when converting them to Neovim plugins?

@teto asked if any existing neovim plugins are broken because of this. 
We don't need to convert luarocks packages to Neovim plugins to be able to use them with Neovim, unless they have runtime scripts like `plugin/` or `ftplugin/`.
