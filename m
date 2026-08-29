From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: add option to prebuild and bundle parsers
Date: Sat, 29 Aug 2026 19:55:17 +0000
Message-ID: <518336.c5464546791@nixpkgs.nixlore.dev>
In-Reply-To: <518336@nixpkgs.nixlore.dev>
References: <518336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518336#issuecomment-5464546791
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR adds a parameter to the kak-tree-sitter wrapper which indicates which parsers to automatically bundle. In order to make them available at runtime, it wraps the kak-tree-sitter binary to link them into the user's $XDG_DATA_HOME, which is the only place that it knows to look for them...

We could make this more "static" by building a config.toml using `sources.local`:

```nix
{ pkgs, lib, ... }:
with pkgs.tree-sitter-grammars;
{
  xdg.configFile."kak-tree-sitter/config.toml".text =
    lib.foldlAttrs
      (
        acc: name: vals:
        acc
        + ''
          [grammar.${name}.source.local]
          path = "${vals.parser}"
          [language.${name}.queries.source.local]
          path = "${vals.queries}"

        ''
      )
      ""
      {
        nix = {
          parser = tree-sitter-nix + "/parser";
          queries = tree-sitter-nix + "/queries";
        };
        rust = {
          parser = tree-sitter-rust + "/parser";
          queries = tree-sitter-rust + "/queries";
        };
      };
}
```

```toml
# ~/.config/kak-tree-sitter/config.toml
[grammar.nix.source.local]
path = "/nix/store/0nnr44x0ff2k20j82raggjs0l8iig3hs-tree-sitter-nix-0.3.0-unstable-2025-12-03/parser"
[language.nix.queries.source.local]
path = "/nix/store/0nnr44x0ff2k20j82raggjs0l8iig3hs-tree-sitter-nix-0.3.0-unstable-2025-12-03/queries"

[grammar.rust.source.local]
path = "/nix/store/p0ay7rm3n1ixqw8cdmlrzsy4zh8jzivh-tree-sitter-rust-0.24.2/parser"
[language.rust.queries.source.local]
path = "/nix/store/p0ay7rm3n1ixqw8cdmlrzsy4zh8jzivh-tree-sitter-rust-0.24.2/queries"
```

Note that not all default parsers from nixpkgs work here, so maybe we could replace `pkgs.tree-sitter-grammars.tree-sitter-foo` with something like `pkgs.kak-tree-sitter.languages.foo`.

This type of configuration would be a better fit for home-manager, so it would be nice to have the pinned parsers from kak-tree-sitter more accessible, as in the `pkgs.kak-tree-sitter.languages.foo` example.
