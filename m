From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: set provider configuration to initrc
Date: Wed, 11 Feb 2026 22:23:41 +0000
Message-ID: <487390.rc2795816510@nixpkgs.nixlore.dev>
In-Reply-To: <487390.rc2790594194@nixpkgs.nixlore.dev>
References: <487390@nixpkgs.nixlore.dev> <487390.rc2790594194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487390#discussion_r2795816510
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -125,12 +126,7 @@ let
>  
>          wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
>  
> -        generatedWrapperArgs = [
> -          # vim accepts a limited number of commands so we join all the provider ones
> -          "--add-flags"
> -          ''--cmd "lua ${providerLuaRc}"''
> -        ]

Before this PR, the neovim wrapper was invoked with

```sh
nvim --cmd ":lua ${providerLuaRc}" "$@"
```

`--cmd` flags are invoked _after_ `init.lua` (you can test this by adding `vim.g.foo = "hello"` to your `init.lua` and then running `nvim --cmd ":lua vim.print(vim.g.foo or 'foo unset')"`).

So this PR moves the sourcing of the `providerLuaRc` to an *earlier point of Neovim's startup sequence*.

Technically, a config could break if it tries to use one of the providers in the `init.lua` and the user doesn't know that they have it disabled.
I think it's highly unlikely, as providers are typically used by plugins and Neovim loads providers lazily using [`:h autoload` scripts](https://neovim.io/doc/user/userfunc.html#autoload).
For example, the python provider is only loaded if a user or a plugin calls the Vimscript function `provider#python3#Call` or `provider#python3#Require`.
