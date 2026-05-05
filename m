From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Tue, 05 May 2026 13:53:06 +0000
Message-ID: <516854.rc3188964824@nixpkgs.nixlore.dev>
In-Reply-To: <516854@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#discussion_r3188964824
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/tomlua/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/tomlua/default.nix
> @@ -0,0 +1,7 @@
> +{ vimUtils, neovim-unwrapped, ... }:
> +vimUtils.toVimPlugin (
> +  neovim-unwrapped.lua.pkgs.tomlua.overrideAttrs rec {
> +    LUADIR = placeholder "out" + "/lua";
> +    LIBDIR = LUADIR;
> +  }

```suggestion
  neovim-unwrapped.lua.pkgs.tomlua.overrideAttrs (old: {
    env = (old.env or {}) // (rec {
      LUADIR = placeholder "out" + "/lua";
      LIBDIR = LUADIR;
    });
  })
```
