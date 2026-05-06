From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: fix to allow overlay changes to affect queries packages
Date: Wed, 06 May 2026 16:32:24 +0000
Message-ID: <516929.rc3196497885@nixpkgs.nixlore.dev>
In-Reply-To: <516929.rc3194412253@nixpkgs.nixlore.dev>
References: <516929@nixpkgs.nixlore.dev> <516929.rc3194412253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516929#discussion_r3196497885
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix

> buildQueries links from src, not the final nvim-treesitter derivation

Oh, you are right, this works

```nix
        nvim-treesitter = plugins-prev.nvim-treesitter.overrideAttrs (old: {
          src = final.applyPatches {
            src = old.src;
            postPatch = "echo '' > runtime/queries/nix/folds.scm";
          };
        });
```
