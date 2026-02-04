From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildLuarocksPackage: fix cross compilation wrapping
Date: Wed, 04 Feb 2026 16:51:11 +0000
Message-ID: <481511.rc2764967907@nixpkgs.nixlore.dev>
In-Reply-To: <481511.rc2748250593@nixpkgs.nixlore.dev>
References: <481511@nixpkgs.nixlore.dev> <481511.rc2748250593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481511#discussion_r2764967907
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -203,6 +204,20 @@ let
> [...]
> +            # build platform's luarocks_bootstrap is added to `LUA_PATH` as
> +            # well, so we just perform all substitutions after wrapping.
> +            find "$out/bin" -executable -type f | while read f; do
> +              echo fixing lua interpreter path in "$f"
> +              substituteInPlace "$f" \
> +                --replace-quiet ${lua.luaOnBuild} ${lua} \
> +                --replace-quiet ${lua.luaOnBuild.pkgs.luarocks_bootstrap} ${luarocks_bootstrap}
> +            done

> Seems like this will work.

I tested it locally with `lua.pkgs.cjson`.

> But, I'm not familiar with this bootstrapping.

Just to make it clear, bootstrapping (in the sense of bootstrapping a C compiler and all that jazz, v.s creating a Lua builder), is not the topic here.

> But, I am curious about the note and if we can do it that simpler way eventually.

Yea well you are right - Ideally `wrapLuaProgramsIn` should use the host platform's lua naturally - just like `wrapPythonProgramsIn`. I think I don't have the spoons for this right now, and it will be easier for me to go back to this once https://github.com/NixOS/nixpkgs/pull/481464 reaches branch `master`. Hence I'm marking this as a draft.
