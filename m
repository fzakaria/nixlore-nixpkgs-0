From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Fri, 15 May 2026 10:25:02 +0000
Message-ID: <519733.rc3247516683@nixpkgs.nixlore.dev>
In-Reply-To: <519733.rc3245042513@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev> <519733.rc3245042513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#discussion_r3247516683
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

lib_modules_path and lua_modules_path only take strings. I don't need to recursively update, the only valid thing I could overwrite would be a string.

If lib_modules_path and lua_modules_path could optionally be nested further, or I was overriding a set within luarocksConfig, then yes.
