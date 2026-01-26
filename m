From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.wrapLua: Fix the wrapper on cross
Date: Mon, 26 Jan 2026 08:26:30 +0000
Message-ID: <481464.c3798391322@nixpkgs.nixlore.dev>
In-Reply-To: <481464@nixpkgs.nixlore.dev>
References: <481464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481464#issuecomment-3798391322
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> funnily enough I just had a rocks.nvim failure when rebuilding that disappeared on second attempt.
>
> Do you remember if this was similiar to :
>
> ```
>        > Running phase: buildPhase
>        > Running phase: checkPhase
>        > ●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●✱
>        > 30 successes / 0 failures / 1 error / 0 pending : 0.429583 seconds
>        >
>        > Error → ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua @ 66
>        > Rocks pin/unpin pin/unpin plugin with only version
>        > ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
>        > The coroutine failed with this message:
>        > spec/operations/pin_commands_spec.lua:31: Expected objects to be the same.
>        > Passed in:
>        > (table: 0x7ffff52fddb8) {
>        >  *[1] = 'rocks.nvim' }
>        > Expected:
>        > (table: 0x7ffff52fdf48) { }
>        > stack traceback:
>        >       [C]: in function 'throw'
>        >        ...6-luajit2.1-busted-2.3.0-1/share/lua/5.1/busted/core.lua:149: in function 'error'
>        >    ...it2.1-luassert-1.9.0-1/share/lua/5.1/luassert/assert.lua:51: in function 'same'
>        >      spec/operations/pin_commands_spec.lua:31: in function <spec/operations/pin_commands_spec.lua:26>
>        >
>        > stack traceback:
>        >       ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function <...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31>
>        >
>        > E5113: Error while calling lua chunk: [NULL]
> ```
>
> cc @mrcjkb

Hmm, looks like it could be a flaky test.
I'll look into it...

Edit: https://github.com/lumen-oss/rocks.nvim/commit/0a194de16d65398618994b5d50a3af7978503ca0
