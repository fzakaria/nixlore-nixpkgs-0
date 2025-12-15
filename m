From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Mon, 15 Dec 2025 10:20:56 +0000
Message-ID: <470883.rc2618814912@nixpkgs.nixlore.dev>
In-Reply-To: <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.patch.71f1b82b973b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2618814912
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -57,17 +57,34 @@ let
> [...]
> +            fi
> +          done
> +
> +          rmdir runtime/queries 2>/dev/null || true
> +          rmdir runtime 2>/dev/null || true
> +        fi
> +      '';
>      };

suggestion: I don't think we should take this approach in the long run.

### Summary of the nvim-treesitter changes

nvim-treesitter (on the `master` branch) used to:

- Build parsers.
- `TSInstall` attempted to install them to the `parser/` directory in the plugin's installation root
  (this failed if the plugin was installed in the nix store).
- Provide all queries "pre-installed" in the plugin's installation root.
- Provide a Lua module API for extending its functionality via 3rd party plugins.

On the `main` branch, it has been changed to:

- Build parsers.
- `TSInstall` installs parsers + respective queries to `<datapath>/site/`
  (e.g. `~/.local/share/site/`).
  _This does not fail if the plugin lives in the nix store, so nix users
  can now use nvim-treesitter to install parsers + queries (I haven't tested this yet)_.
- It no longer provides the module system API.
  Instead, it now provides a Lua API for folds and indentation.
  Highlighting and injections have been upstreamed to Neovim core. _You don't need nvim-treesitter for those features; just the parsers and queries_.

### Problems with the current approach in nixpkgs

- Multiple `nvim-treesitter.withPlugins` declarations that have different sets of parsers
  will result in multiple installations of different nvim-treesitter derivations.
  I haven't observed this breaking anything, but it could lead to subtle issues.
  For this reason, plugins that depend on tree-sitter parsers should add
  `nvim-treesitter-parsers.foo` to their dependencies instead of `nvim-treesitter.withPlugins (ps: [ps.foo])`.
- Afaict (correct me if I'm wrong):
  Previously, this didn't actually result in multiple nvim-treesitter derivations,
  because the `withPlugins` override only modified the `passthru.dependencies`.
  But with the `postPatch` proposed in this PR, this would no longer be the case.
- Technically, the `postPatch` could break the plugin, because it modifies its directory tree.

### Proposed solution

- Create separate derivations for each set of queries in nvim-treesitter,
  e.g.: `nvim-treesitter-queries.haskell`, `nvim-treesitter-queries.html_tags`, ...
- Add the queries packages as dependencies of the respective `nvim-treesitter-parsers` packages.
  In the [NURR tree-sitter-parsers.json](https://github.com/lumen-oss/nurr/blob/00725adfd544a1c3fd3b25a5b85a1a03ec6f1fb3/tree-sitter-parsers.json#L25), and in the [nvim-treesitter parsers module](https://github.com/nvim-treesitter/nvim-treesitter/blob/d3218d988f72ed34414959c9ccd802d393432d6e/lua/nvim-treesitter/parsers.lua#L25)
  we keep track of these via the `requires` field.
  So maintaining parser/query dependencies should be quite easy to automate in nixpkgs.

This solution has the added bonus that people who don't need the extra nvim-treesitter features (folds, indentation) and are happy with just the built-in Neovim features wouldn't have to install nvim-treesitter. They could just install the parsers.

Long term, we could even get rid of the `nvim-treesitter.withPlugins` extension.

Note: I [agree with](https://github.com/NixOS/nixpkgs/pull/469912#discussion_r2611373188) @teto that `nvim-treesitter.parsers.foo` and `nvim-treesitter.queries.foo` feels nicer than `nvim-treesitter-parsers.foo`.
