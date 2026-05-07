From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Thu, 07 May 2026 06:17:58 +0000
Message-ID: <516854.rc3199259334@nixpkgs.nixlore.dev>
In-Reply-To: <516854.rc3198152436@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.rc3198152436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3199259334
X-GitHub-Login: mrcjkb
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

> ^ this needs
>
> lib_modules_path = "lua";

I guess that would be true for any luarocks package that has a `lib` module.
But that raises another question: Is `tomlua` a neovim *plugin*?
I would say no, it's a Lua *library* (that can be added to Neovim via `extraLuaPackages`). I don't see a need to give `tomlua` special treatment here (cc @teto any thoughts on this?)

> Is there a way to tell buildLuarocksPackage to not wrap the main executable?

There is a [`wrap_bin_scripts` config option for that](https://github.com/luarocks/luarocks/blob/fc402072fca856f05e8ae09799cd6c2a2352dd17/src/luarocks/core/cfg.d.tl#L80), which is enabled by default.
We should probably disable it for `buildLuarocksPackage`.

> Alternatively, what if I put this in pkgs/by-name/to/tomlua/ and then add an override here instead? Then the normal pkgs/by-name updater can handle it? Or stick its own file in this dir and add a passthru.updateScript = nix-update-script { }; on it? (Ill try this first I guess, it sounds better)

A benefit of using the generated luarocks package set is that it'll get updated with all the other luarocks packages when we run the luarocks package updater. That means less work for the bot, less PRs and less maintainer pings.

Besides, we definitely shouldn't put Lua packages in the top-level package set.
