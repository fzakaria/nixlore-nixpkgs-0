From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: {luaPackages, vimPlugins}.tree-sitter-<lang>: automatically convert to plugin
Date: Tue, 16 Jun 2026 20:46:13 +0000
Message-ID: <532461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532461
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently don't convert dependencies of `luaPackages` to `vimPlugins`.
That makes sense for most dependencies, because we usually don't want transitive dependencies unexpectedly running `plugin/` scripts.

However, for tree-sitter parsers that are packaged using LuaRocks (e.g. tree-sitter-norg, tree-sitter-kulala_http, tree-sitter-orgmode, ...), we have to map it with `neovimUtils.grammarToPlugin` so that the plugin can find the parser on the runtimepath.

Example:

```nix
# Lua package:
propagatedBuildInputs = [ tree-sitter-kulala_http ];
```

... requires the override:

```nix
kulala-nvim = super.kulala-nvim.overrideAttrs (
  old:
  let
    kulala-http-grammar = neovimUtils.grammarToPlugin (
      tree-sitter.buildGrammar {
        language = "kulala_http";
        inherit (luaPackages.tree-sitter-kulala_http) version src meta;
        generate = false;
      }
    );
  in
   {
    dependencies = [ kulala-http-grammar ];
  }
);
```

It would be neat if `buildNeovimPlugin` could take care of this automatically.

Related:

- https://github.com/NixOS/nixpkgs/issues/477599
- https://github.com/NixOS/nixpkgs/pull/303927
  (My prior attempt at doing this for all Lua dependencies, which I gave up on because I don't think it makes sense for `plugin/` scripts of dependencies to be executed.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532461
