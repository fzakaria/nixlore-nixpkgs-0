From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Fri, 15 May 2026 10:32:21 +0000
Message-ID: <519733.rc3247552033@nixpkgs.nixlore.dev>
In-Reply-To: <519733.rc3245042513@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev> <519733.rc3245042513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#discussion_r3247552033
X-GitHub-Login: BirdeeHub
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

> We add luarocks packages' modules to the LUA_CPATH/LUA_PATH so Neovim can find them them when if they've not on the runtimepath.
> Does that get lost when converting them to Neovim plugins?

we do a search of the packpath for propagatedBuildInputs and add them to lua path but I am not sure if we update cpath at that time or not, but it wasn't working unless I moved them. That stuff should at least continue working the same way it had though.

Also, wasnt there a `_addToLuaPath` call somewhere in the wrapper? I can't seem to find it now?

So, like, actually, we might not be doing that anymore at all? Regardless, even with that (my wrapper still has that) it wasnt working.
