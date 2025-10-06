From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Mon, 06 Oct 2025 06:07:13 +0000
Message-ID: <448444.rc2405010416@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc2403875949@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc2403875949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r2405010416
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -209,21 +219,6 @@ let
>  
>          installPhase = ''

Yes. If I remove the disabling of it, it makes it do this
```
       > luabitop 1.0.2-3 depends on lua >= 5.1, < 5.3 (5.1-1 provided by VM: success)
       > gcc -O2 -fPIC -I/nix/store/hdb1gz3qgcv904sbbla218dczjdrsbbm-luajit-2.1.1741730670/include/luajit-2.1 -c bit.c -o bit.o
       > gcc  -shared -o /build/luarocks_build-LuaBitOp-1.0.2-3-254528/bit.so bit.o
       > No existing manifest. Attempting to rebuild...
       > luabitop 1.0.2-3 is now installed in /nix/store/l2b1qb6dl5hf9wr36832hxavp1v8q5s9-luajit2.1-luabitop-1.0.2-3 (license: MIT/X license)
       >
       > Running phase: installPhase
       > install flags: SHELL=/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash install
       > install -p bit.so `lua installpath.lua bit`
       > install: cannot create regular file '/usr/local/lib/lua/5.1/bit.so': No such file or directory
       > make: *** [Makefile:42: install] Error 1
```
I honestly have no idea what it is running that is making it do that, but regardless, if I disable it as it was, works great. If I remove the whole phase, it does that.
