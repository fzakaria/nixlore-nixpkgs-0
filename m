From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lux-lua: not added to `LUA_CPATH` when used with `withPackages`
Date: Sat, 18 Oct 2025 03:59:14 +0000
Message-ID: <452815.c3417776680@nixpkgs.nixlore.dev>
In-Reply-To: <452815@nixpkgs.nixlore.dev>
References: <452815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452815#issuecomment-3417776680
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > in my experience installing lux-lua via nix will print the warning 100% of the time.
> >
> >
> > It doesn't if you enter a devShell (`nix develop`) with both lux-lua and pkg-config.
>
> $ nix shell nixpkgs#lua5_4 nixpkgs#lux-cli nixpkgs#lua54Packages.lux-lua --command lx lua
> ⚠️ WARNING: lux-lua library not found.
> Cannot use the `lux.loader`.
> To suppress this warning, set the `--no-loader` option.
>
> Welcome to the lux Lua repl.
> Run `lx lua --help` for options.
> To exit type 'exit()' or <C-d>.
>
> Lua 5.4.7  Copyright (C) 1994-2024 Lua.org, PUC-Rio
> > exit()

`nix shell` is different than `nix develop` (and you're missing pkg-config). It doesn't invoke the setup hook.
But this is off topic...
