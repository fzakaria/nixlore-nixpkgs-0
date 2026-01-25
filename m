From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.orgmode: enable tests
Date: Sun, 25 Jan 2026 17:20:10 +0000
Message-ID: <483694.rc2725748160@nixpkgs.nixlore.dev>
In-Reply-To: <483694.patch.255b9d1a8333@nixpkgs.nixlore.dev>
References: <483694@nixpkgs.nixlore.dev> <483694.patch.255b9d1a8333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483694#discussion_r2725748160
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -901,6 +914,31 @@ in
>          "require('orgmode.utils.treesitter.install').reinstall()" \
>          "pcall(function() vim.treesitter.language.add('org', { path = '${final.tree-sitter-orgmode}/lib/lua/${final.tree-sitter-orgmode.lua.luaversion}/parser/org.so'}) end)"
>      '';
> +
> +    preCheck = ''LUA_PATH="lua/?.lua;lua/?/init.lua;$LUA_PATH"'';
> +
> +    # rm plenary/capture/capture_spec.lua  # because clipboard not available/configured

todo remove
