From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages: update on 2026-02-04
Date: Wed, 04 Feb 2026 19:55:49 +0000
Message-ID: <487007.c3849452334@nixpkgs.nixlore.dev>
In-Reply-To: <487007@nixpkgs.nixlore.dev>
References: <487007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487007#issuecomment-3849452334
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing an `arch` mismatch in a test for `rocks-nvim` on aarch64. Want me to skip the tests on `aarch64-linux` and `aarch64-darwin` ?
```
> ●●●●●●●●●●●●●✱
       > 13 successes / 0 failures / 1 error / 0 pending : 0.071122 seconds
       >
       > Error → ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua @ 66
       > luarocks config extra luarocks_config
       > ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
       > The coroutine failed with this message:
       > spec/luarocks_config_spec.lua:24: Expected objects to be the same.
       > Passed in:
       > (table: 0x0105aab968) {
       >  *[arch] = 'macosx-aarch64'
       >   [external_deps_dirs] = {
       >     [1] = '/some/path' }
       >   [lua_version] = '5.1'
       >   [rocks_trees] = {
       >     [1] = {
       >       [name] = 'rocks.nvim'
       >       [root] = '/nix/var/nix/builds/nix-14613-1151000530/nvim._nixbld1/ijRMhl/4' } } }
       > Expected:
       > (table: 0x0105b11c58) {
       >  *[arch] = 'linux-x86_64'
       >   [external_deps_dirs] = {
       >     [1] = '/some/path' }
       >   [lua_version] = '5.1'
       >   [rocks_trees] = {
       >     [1] = {
       >       [name] = 'rocks.nvim'
       >       [root] = '/nix/var/nix/builds/nix-14613-1151000530/nvim._nixbld1/ijRMhl/4' } } }
       > stack traceback:
       >         [C]: in function 'throw'
       >         ...2-luajit2.1-busted-2.3.0-1/share/lua/5.1/busted/core.lua:149: in function 'error'
       >         ...it2.1-luassert-1.9.0-1/share/lua/5.1/luassert/assert.lua:51: in function 'same'
       >         spec/luarocks_config_spec.lua:24: in function <spec/luarocks_config_spec.lua:4>
       >
       > stack traceback:
       >         ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function <...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31>
       >
       > E5113: Error while calling lua chunk: [NULL]
       For full logs, run:
         nix log /nix/store/m3l3yx3p0hwklkm8pygp8j7sw6zbm2zv-luajit2.1-rocks.nvim-2.47.3-1.drv
```
