From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Thu, 07 May 2026 17:00:34 +0000
Message-ID: <516854.rc3203265911@nixpkgs.nixlore.dev>
In-Reply-To: <516854.rc3198152436@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.rc3198152436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3203265911
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -1240,6 +1240,42 @@ in
> [...]
> +      __structuredAttrs = true;
> +      strictDeps = true;
> +      src = fetchFromGitHub {
> +        owner = "BirdeeHub";
> +        repo = "tomlua";
> +        tag = "v${finalAttrs.version}";
> +        hash = "sha256-kdvMDU6pkB/AEmUKlcKyNLMgWbLC6A4454UnA+WlDkM=";
> +      };

It should not be wrapped because it wraps itself in its makefile.

If I do `lua.withPackages (lp: [ tomlua something else ])` and then run the binary  everything is still requireable as expected.

> Still does what?
> 
> We should probably disable `wrap_bin_scripts` in `buildLuarocksPackage`, not the overrides. And if that doesn't work, it's a luarocks issue. But neither should be a blocker for using luarocks to package tomlua or any other lua package that has bin scripts.
> 
> You can also add the following to your rockspec if it bothers you that much:
> 
> ```lua
> deploy = {
>     wrap_bin_scripts = false,
> }
> ```

Oh nice I had no idea about that.

My makefile wraps it itself, but by injecting the value right into the file... hence my desire to remove the extra wrapper scripts which aren't doing anything.

But maybe I can find a reason they should be wrapped still.

Will investigate and double check all the things.
