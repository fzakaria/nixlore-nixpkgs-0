From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Fri, 15 May 2026 06:05:05 +0000
Message-ID: <519733.rc3246217287@nixpkgs.nixlore.dev>
In-Reply-To: <519733.rc3245042513@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev> <519733.rc3245042513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#discussion_r3246217287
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

oh whoops thanks. I must not have been paying attention when I updated it from extraConfig

And yes.

There are a bunch of things which were not added to this set due to this problem, which can now be converted with no issues with buildNeovimPlugin, or by adding them to the list of vimPlugins that come from luajitPackages

So, nothing that needs to change, just more stuff works well.

---

Basically, any lua package that offers something to put on the LUA_CPATH should now work with `buildNeovimPlugin { luaAttr }` directly with no extra overrides needed after this PR. Whereas before they would have needed to either set this themselves, or some kind of patch to extend the cpath themselves some other way.
