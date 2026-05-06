From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: fix to allow overlay changes to affect queries packages
Date: Wed, 06 May 2026 09:36:03 +0000
Message-ID: <516929.rc3194412253@nixpkgs.nixlore.dev>
In-Reply-To: <516929.patch.a5c9d91fd368@nixpkgs.nixlore.dev>
References: <516929@nixpkgs.nixlore.dev> <516929.patch.a5c9d91fd368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516929#discussion_r3194412253
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix

Doesn't work for me using this overlay

```nix
{
  pkgsPath ? ./.,
}:
let
  # from https://sitr.us/2026/05/03/embedded-sql-highlighting-in-neovim/#finally-applying-the-nvim-treesitter-patch
  overlay = final: prev: {
    vimPlugins = prev.vimPlugins.extend (
      plugins-final: plugins-prev: {
        nvim-treesitter = plugins-prev.nvim-treesitter.overrideAttrs (oldAttrs: {
          postPatch = "echo '' > runtime/queries/nix/folds.scm";
        });
      }
    );
  };

  pkgs = import pkgsPath {
    overlays = [ overlay ];
  };
  inherit (pkgs) lib;

  nvim-treesitter = pkgs.vimPlugins.nvim-treesitter.withPlugins (g: [ g.nix ]);
  nix-query = lib.elemAt nvim-treesitter.dependencies 1;
in
with pkgs;
stdenv.mkDerivation {
  name = "test";

  src = nix-query;

  buildPhase = ''
    echo "" > $out
    cat $src/queries/nix/folds.scm
    exit 1
  '';
}
```

Can you send an MRE?
