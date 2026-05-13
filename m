From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.buildNeovimPlugin: fix lua c modules
Date: Wed, 13 May 2026 13:43:24 +0000
Message-ID: <519733.rc3234731176@nixpkgs.nixlore.dev>
In-Reply-To: <519733@nixpkgs.nixlore.dev>
References: <519733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519733#discussion_r3234731176
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -973,15 +973,23 @@ in
> [...]
> +        substituteInPlace lua/orgmode/config/init.lua \
> +          --replace-fail \
> +          "require('orgmode.utils.treesitter.install').install()" \
> +          "pcall(function() vim.treesitter.language.add('org', { path = '${parser}/parser/org.so'}) end)" \
> +          --replace-fail \
> +          "require('orgmode.utils.treesitter.install').reinstall()" \
> +          "pcall(function() vim.treesitter.language.add('org', { path = '${parser}/parser/org.so'}) end)"
> +      '';

we're already providing a direct path in a patch here. what does having to rebuild `tree-sitter-orgmode` again give us for this case? just trying to understand the change better
