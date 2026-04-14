From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neorg: enable tests
Date: Tue, 14 Apr 2026 21:06:50 +0000
Message-ID: <495851.rc3082521904@nixpkgs.nixlore.dev>
In-Reply-To: <495851.patch.eb70ca30dfa8@nixpkgs.nixlore.dev>
References: <495851@nixpkgs.nixlore.dev> <495851.patch.eb70ca30dfa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495851#discussion_r3082521904
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -885,6 +885,14 @@ in
>    });
>  
>    neorg = prev.neorg.overrideAttrs {
> +
> +    doCheck = true;

I don't remember build failures on last PR maybe this was hiding the neovim check? 

```
       >
┃        > Require check failed for the following modules:
┃        >   - neorg.modules.core.ui.module
┃        >   - neorg.modules.core.dirman.tests
┃        >   - neorg.modules.core.concealer.module
┃        >
┃        > Checkout https://nixos.org/manual/nixpkgs/unstable/#testing-neovim-plugins-neovim-require-check
┃        > ======================================================
┃        For full logs, run:
┃          nix log /nix/store/gyp4w4ffxqkz8sddvpdsl6jh41qhr27r-vimplugin-luajit2.1-neorg-9.6.4-1-unstable-9.6.4-1.drv

...

 E5108: Lua: ...eorg-9.6.4-1-unstable-9.6.4-1/lua/neorg/core/modules.lua:268: attempt to call field 'info' (a nil value)
vimplugin-luajit2.1-neorg-9.6.4-1-unstable> stack traceback:
vimplugin-luajit2.1-neorg-9.6.4-1-unstable> 	...eorg-9.6.4-1-unstable-9.6.4-1/lua/neorg/core/modules.lua:268: in function 'load_module'
vimplugin-luajit2.1-neorg-9.6.4-1-unstable> 	...eorg-9.6.4-1-unstable-9.6.4-1/lua/neorg/core/modules.lua:195: in function 'create'
vimplugin-luajit2.1-neorg-9.6.4-1-unstable> 	...able-9.6.4-1/lua/neorg/modules/core/concealer/module.lua:68: in main chunk
vimplugin-luajit2.1-neorg-9.6.4-1-unstable> 	[C]: in function 'require'
vimplugin-luajit2.1-neorg-9.6.4-1-unstable> 	[string ":lua"]:1: in main chunk

```
