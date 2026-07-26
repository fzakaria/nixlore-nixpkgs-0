From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: fails to use Lua treesitter grammar
Date: Sun, 26 Jul 2026 09:29:26 +0000
Message-ID: <545818.c5082904056@nixpkgs.nixlore.dev>
In-Reply-To: <545818@nixpkgs.nixlore.dev>
References: <545818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545818#issuecomment-5082904056
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use a rather hacky setup which symlinks the nix store path into my nvim config to use the parsers.

That's most likely the cause of your issue.

> I think it isn't because the TS, JSON, TOML, and Python ones are all done the same way and all work.

If you have multiple versions of the same parser installed, Neovim will load the first one it finds. What I suspect is happening with your setup: Neovim finds the built-in parser before the nvim-treesitter parser.
The reason you're not having issues with TS, JSON, TOML, and Python is that Neovim doesn't bundle them.

See https://github.com/nvim-treesitter/nvim-treesitter/issues/3092#issue-1288690088.

> Since 0.9.0, Neovim bundles parsers and queries for `c`, `lua`, `vim`, `vimdoc`, and `markdown`. If you use nvim-treesitter, you must make sure these parsers are installed via nvim-treesitter so that both parser and queries (which are always installed) are taken from nvim-treesitter. (It's important for this that your `nvim-treesitter` plugin directory comes before both `/usr/local/share/nvim/*` and `/usr/lib/nvim` in your `runtimepath`.)

---

> This may be an issue with tree-sitter-grammars and thus would be out of scope for neovim maintainers. If so, please tell me and I will take appropriate action to notify them instead.

Please don't notify the nvim-treesitter maintainers if you're having issues with a nix-based setup.
