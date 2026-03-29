From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim[-unwrapped]: 0.11.6 -> 0.12.0
Date: Sun, 29 Mar 2026 21:18:32 +0000
Message-ID: <504078.c4151111568@nixpkgs.nixlore.dev>
In-Reply-To: <504078@nixpkgs.nixlore.dev>
References: <504078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504078#issuecomment-4151111568
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures:

### `grug-far-nvim`

~Uses API calls that have been removed in the test suite~ Test failure appears to be caused by a tree-sitter query incompatibility.

### `neotest`

This doesn't fail with Nvim 0.11:
```
       > Testing:       /build/source/tests/unit/lib/treesitter/init_spec.lua
       > Fail   ||      treesitter parsing finds all positions
       >             ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
       >             The coroutine failed with this message:
       >             ...wrapped-0.12.0/share/nvim/runtime/lua/vim/treesitter.lua:236: attempt to call method 'start' (a nil value)
       >             stack traceback:
       >                ...wrapped-0.12.0/share/nvim/runtime/lua/vim/treesitter.lua: in function 'get_node_text'
       >                ./lua/neotest/lib/treesitter/init.lua:29: in function 'build_position'
       >                ./lua/neotest/lib/treesitter/init.lua:66: in function 'collect'
       >                ./lua/neotest/lib/treesitter/init.lua:155: in function 'parse_positions_from_string'
       >                /build/source/tests/unit/lib/treesitter/init_spec.lua:85: in function </build/source/tests/unit/lib/treesitter/init_spec.lua:83>
       >
       >             stack traceback:
       >                ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function <...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31>
```
There is a v5.14.3 release of neotest, so perhaps updating that will fix it.
If it doesn't I'll open an issue in neotest and suggest we disable the checks for now.

### `rustaceanvim`

Fails because its test suite depends on `neotest`.
