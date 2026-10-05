From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Bump Lua dependencies
Date: Mon, 05 Oct 2026 20:28:19 +0000
Message-ID: <570322.c6002339702@nixpkgs.nixlore.dev>
In-Reply-To: <570322@nixpkgs.nixlore.dev>
References: <570322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570322#issuecomment-6002339702
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For nvimpager:
> 
> Yes, busted is a test only dependency but my reasoning is that it loads and tests the lua code that should be executed by lua 5.1 at runtime (inside neovim). It seems that neovim will not change their lua version (see [`:help lua-compat`](https://neovim.io/doc/user/lua/#lua-compat)).
> 
> For that reason I would argue not to switch.
> 
> Should I annotate the nix code to explain this?

That makes sense. Keeping the tests compatible with Neovim’s Lua 5.1 interface seems preferable to switching them to 5.5.

Could we use `neovim-unwrapped.lua.pkgs.busted` instead? [Neovim recommends LuaJIT on supported platforms](https://neovim.io/doc/user/lua/#lua-luajit), and this would follow the interpreter selected by our Neovim package, including its plain Lua 5.1 fallback.
