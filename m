From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Thu, 07 May 2026 02:15:00 +0000
Message-ID: <516854.rc3198576391@nixpkgs.nixlore.dev>
In-Reply-To: <516854.rc3198152436@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev> <516854.rc3198152436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3198576391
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

https://github.com/NixOS/nixpkgs/blob/7e9055bbf908b5aedcbd809b09c9316e5f53ee9d/pkgs/applications/editors/neovim/build-neovim-plugin.nix#L34

^ this needs

`lib_modules_path = "lua";`

also

Otherwise, (in addition to the override to move the checks to installCheckPhase) I still need the override there for vim plugins, but it would look like this instead

```nix
.overrideAttrs (prev: {
  luarocksConfig = (prev.luarocksConfig or {}) // {
    lua_modules_path = "lua";
    lib_modules_path = "lua";
  };
})
```

Otherwise nvim won't be able to require it

It also makes this plugin rely on luarocks for no reason, but I suppose all of them are like that so it is ok

Is there a way to tell buildLuarocksPackage to not wrap the main executable? It is wrapped in like 3 wrapper scripts when I build it this way, when normally it is just the cli script directly with the path to the library injected into it.

Alternatively, what if I put this in `pkgs/by-name/to/tomlua/` and then add an override here instead? Then the normal pkgs/by-name updater can handle it? Or stick its own file in this dir and add a `passthru.updateScript = nix-update-script { };` on it? (Ill try this first I guess, it sounds better)
