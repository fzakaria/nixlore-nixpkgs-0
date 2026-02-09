From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lux-lua: fix darwin build
Date: Mon, 09 Feb 2026 22:23:26 +0000
Message-ID: <488884.rc2784824376@nixpkgs.nixlore.dev>
In-Reply-To: <488884.patch.be044264eaec@nixpkgs.nixlore.dev>
References: <488884@nixpkgs.nixlore.dev> <488884.patch.be044264eaec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488884#discussion_r2784824376
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
> @@ -62,6 +63,8 @@ toLuaModule (
>        LIBGIT2_NO_VENDOR = 1;
>        LIBSSH2_SYS_USE_PKG_CONFIG = 1;
>        LUX_SKIP_IMPURE_TESTS = 1; # Disable impure unit tests
> +      # Allow undefined symbols on Darwin - they will be provided by Neovim's LuaJIT runtime

Thanks 🙏 

```suggestion
      # Allow undefined symbols on Darwin - they must be provided by the Lua runtime
```

lux-lua isn't a Neovim plugin.

suggestion: Perhaps we should only enable these for x86_64-darwin? It seems to build fine on aarch64-darwin.
