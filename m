From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: compute LUA_PATH/LUA_CPATH used in makeWrapper with Nix directly
Date: Thu, 17 Sep 2026 15:02:20 +0000
Message-ID: <564206.c5716564973@nixpkgs.nixlore.dev>
In-Reply-To: <564206@nixpkgs.nixlore.dev>
References: <564206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564206#issuecomment-5716564973
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LUA_PATH and LUA_CPATH vary just a bit between the interpreters as can be seen in our golden tests: https://github.com/NixOS/nixpkgs/blob/52c53828948d89b3a26dc08a595bb5d218c557f4/pkgs/development/interpreters/lua-5/tests/default.nix#L39
Neovim should just care about lua5.1 and luajit but even those differ. The `lua.pkgs.luaLib.luaPathList` being a mess that doesn't respect these differences, I would like to avoid using it until someone fixes it (that wont be me, especially with a deadline because of staging) so if a whitelist is doable it has my vote until someone comes up with a better idea. 

As a last resort, your change might work but I beleive it could break 5% of the setups (depending on the neovim plugins used/interpreter).
