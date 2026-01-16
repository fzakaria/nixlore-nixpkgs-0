From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: add parser and query dependencies
Date: Fri, 16 Jan 2026 21:04:04 +0000
Message-ID: <480516.c3761805647@nixpkgs.nixlore.dev>
In-Reply-To: <480516@nixpkgs.nixlore.dev>
References: <480516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480516#issuecomment-3761805647
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I read the diff. I initially assumed this had been tested, but it looks like it doesn’t fully resolve https://github.com/NixOS/nixpkgs/issues/478561 yet. The main issue is that dependencies are not resolved in `overrides.nix`. Since `symlinkJoin` doesn’t propagate dependencies, the wrapper ends up missing the dependency on the `ecma` queries.
```nix
nix-repl> p = vimPlugins.nvim-treesitter.withPlugins (p: [p.javascript])
Added p.

nix-repl> p.dependencies
[
  «derivation /nix/store/n442b78988a0hihnlb7yk133afgbhx98-nvim-treesitter-grammars.drv»
]

nix-repl> :b builtins.elemAt p.dependencies 0 

This derivation produced the following outputs:
  out -> /nix/store/d9kj83c5msvvdmb9j5slchpf2dd1iv4f-nvim-treesitter-grammars
```
https://github.com/user-attachments/assets/5baa29b1-2e61-43d8-b4a8-c481e990eaaa

And you cannot just propagate dependencies to `(symlinkJoin {...}).passthru.dependencies` because this eliminates the goal of that symlinkJoin - not clutter the runtimepath.
