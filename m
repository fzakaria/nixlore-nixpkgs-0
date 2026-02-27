From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaPackages.teal-language-server: 0.0.5-1-main -> 0.1.1-1
Date: Fri, 27 Feb 2026 11:02:20 +0000
Message-ID: <494596.c3972248957@nixpkgs.nixlore.dev>
In-Reply-To: <494596@nixpkgs.nixlore.dev>
References: <494596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494596#issuecomment-3972248957
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woohoo :rocket:

Tested it on the LuaRocks codebase.
Currently, it fails with:
```sh
teal-language-server
/nix/store/k78v9h5z47qb7qigz2m1swififbcxgld-lua-5.1.5/bin/lua: Unable to load parser for teal
# ...
	Tried /nix/store/k78v9h5z47qb7qigz2m1swififbcxgld-lua-5.1.5/lib/lua/5.1/parser/teal.so: /nix/store/k78v9h5z47qb7qigz2m1swififbcxgld-lua-5.1.5/lib/lua/5.1/parser/teal.so: cannot open shared object file: No such file or directory
	Tried /nix/store/k78v9h5z47qb7qigz2m1swififbcxgld-lua-5.1.5/lib/lua/5.1/loadall.so: /nix/store/k78v9h5z47qb7qigz2m1swififbcxgld-lua-5.1.5/lib/lua/5.1/loadall.so: cannot open shared object file: No such file or directory
	Found , but unable to find symbol tree_sitter_teal
	Found /nix/store/8x9qbc3qx7gal6vd2jh985gdiqqx1l17-lua-5.1.5-env/lib/lua/5.1/parser/teal.so, but the version is too new, parser version: 15, maximum version: 14
	Tried /home/mrcjk/.luarocks/lib/lua/5.1/parser/teal.so: /home/mrcjk/.luarocks/lib/lua/5.1/parser/teal.so: cannot open shared object file: No such file or directory
```
This line looks interesting: `Found <...>/teal.so, but the version is too new, parser version: 15, maximum version: 14`

Found a related discussion in `ltreesitter` https://github.com/euclidianAce/ltreesitter/discussions/33.

`ltreesitter` already supports parser version 15 and [`ltreesitter-ts` has been archived](https://github.com/FourierTransformer/ltreesitter-ts).

So perhaps we can fix this by replacing the `ltreesitter-ts` dependency with a `ltreesitter` dependency.
