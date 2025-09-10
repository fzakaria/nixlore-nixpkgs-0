From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages: update on 2025-09-08
Date: Wed, 10 Sep 2025 12:48:35 +0000
Message-ID: <441377.c3274838532@nixpkgs.nixlore.dev>
In-Reply-To: <441377@nixpkgs.nixlore.dev>
References: <441377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441377#issuecomment-3274838532
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The last failure is `/nix/store/bdhpb11ah5m51rfzslwx23iybygzw6xb-luajit2.1-neotest-5.11.1-1.drv`, which I can't build, even if I try multiple times. There is a single test failing:
>
> ```
> Fail    ||      integrated strategy streams output
>             ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
>             The coroutine failed with this message:
>             ...ry.nvim-scm-1-unstable-scm-1/lua/luassert/assertions.lua:115: the 'equals' function requires a minimum of 2 arguments, got: 1
>             stack traceback:
>                 [C]: in function 'error'
>                 ...lenary.nvim-scm-1-unstable-scm-1/lua/luassert/assert.lua:169: in function 'assert'
>                 ...ry.nvim-scm-1-unstable-scm-1/lua/luassert/assertions.lua:115: in function 'callback'
>                 ...lenary.nvim-scm-1-unstable-scm-1/lua/luassert/assert.lua:43: in function 'equal'
>                 .../source/tests/unit/client/strategies/integrated_spec.lua:58: in function <.../source/tests/unit/client/strategies/integrated_spec.lua:48>
> 
>             stack traceback:
>                 ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function <...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31>
> ```
Looks like it could be a mismatched version of either the plenary.nvim or luaassert package. The latter is a dependency of plenary.nvim's test library.
