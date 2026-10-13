From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: Package `fennel` separately from luarocks packages, replacing `luaPackages.fennel`
Date: Tue, 13 Oct 2026 23:49:51 +0000
Message-ID: <572037.rc4265287238@nixpkgs.nixlore.dev>
In-Reply-To: <572037.patch.f492fd6c9dd5@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev> <572037.patch.f492fd6c9dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037#discussion_r4265287238
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -111,6 +111,10 @@ rec {
>      }
>    ) { };
>  
> +  fennel = lib.dontDistribute (
> +    lib.warnOnInstantiate "`luaPackages.fennel` was moved to `fennel`. Specifying a lua version for the compiler should not be necessary" pkgs.fennel
> +  ); # Added 2026-10-08

issue (blocking): `pkgs.fennel` has no `luaModule` attribute, so `lua.withPackages` silently drops this alias and the warning never fires. `require("fennel")` now fails in lua5_1, luajit and lua5_5 `withPackages` envs and in Neovim with `extraLuaPackages = ps: [ ps.fennel ]`. All of these worked before.

Could we keep it as a thin Lua module around the new package?

```suggestion
  # fennel.lua runs on every supported Lua version, so expose the standalone
  # compiler and its library to each package set without rebuilding it.
  fennel = toLuaModule (
    pkgs.runCommand "lua${lua.luaversion}-fennel-${pkgs.fennel.version}" { inherit (pkgs.fennel) meta; }
      ''
        mkdir -p $out/share/lua/${lua.luaversion}
        ln -s ${pkgs.fennel}/bin $out/bin
        ln -s ${pkgs.fennel}/share/lua/*/fennel.lua $out/share/lua/${lua.luaversion}/
      ''
  );
```

With this, `require("fennel")` works in those envs (and lua5_4) and in Neovim, and the `fennel` command still works, running on Lua 5.5. If you'd rather drop the attribute, a `throw` would at least fail at evaluation. Either way, the release note needs a tweak.
