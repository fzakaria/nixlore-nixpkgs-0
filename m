From: "xoddiel" <xoddiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luacov: fix HTML report generation
Date: Sun, 30 Nov 2025 18:39:28 +0000
Message-ID: <466150.c3593068592@nixpkgs.nixlore.dev>
In-Reply-To: <466150@nixpkgs.nixlore.dev>
References: <466150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466150#issuecomment-3593068592
X-GitHub-Login: xoddiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto to answer your questions...

> could you explain ? maybe it's worth fixing datafile instead.

Right, so the way `datafile` works (as far as I can glean from the code) is that when given a path it runs through a list of "openers" and returns the first path the it finds. One of these openers is a LuaRocks opener, which is supposed to scan for the rockspec of the calling function.

Very crudely, this works by splitting the source path (let's say, `/nix/store/c4ipgi5fqa3sxb809qx24aan7m3rnkpk-lua-5.4.7-env/share/lua/5.4/luacov/runner.lua`) into a prefix (`/nix/store/c4ipgi5fqa3sxb809qx24aan7m3rnkpk-lua-5.4.7-env`), a lua version (`5.4`), and a module path (`luacov/runner.lua`). So far so good. However, it then expects to find the rockspec in `<prefix>/lib/luarocks/rocks-<lua version>`, which is not something `nixpkgs` generates. We do have the actual rock file structure (for example, `/nix/store/88kp0jgd0wwy44xf1n119a0ichli5paj-lua5.4-luacov-0.16.0-1/luacov-0.16.0-1-rocks`) and the rockspec, however it is not generated at the path LuaRocks would expect it (`<prefix>/lib/luarocks/rocks-<lua version>/...`).

To top it all off, the LuaRocks opener is only used when `luarocks.path` exists in Lua PATH. That is to say, when `luarocks` exists as a Lua package. This is not the case when you use `pkgs.lua5_4.withPackages (ps: with ps; [ ... ])` (assuming you don't include `luarocks`, for some reason).

Theoretically, we could fix this by generating `/lib/luarocks` and always including the `luarocks` package, but that feels like a fairly large change to how `nixpkgs` deals with Lua packages. Alternatively, we could submit a patch to `datafile` to look for `<prefix>/*-rocks` directories we generate for the Lua environment derivation. However this is specific to `nixpkgs`, so we would have to convince the maintainer of `datafile` to accept changes specifically for `nixpkgs`.

What this patch does is that it skips the LuaRocks opener all together and relies on the source-relative opener.

**EDIT:** Only now realizing the we could also just add a `packageOverride` patch to `datafile` (probably what you meant in the first place). The package receives very few updates, so I suppose it would not be that bad.

> Also anyway we can test the package ?

Yep, I think I can add a package test for this.
