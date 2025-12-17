From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 19:32:09 +0000
Message-ID: <470883.rc2628382068@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2627987625@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2627987625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2628382068
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
> @@ -15,30 +14,47 @@ self: super:
> [...]
>    builtGrammars =
> -    generatedGrammars
> +    parsersWithMeta
>      // lib.concatMapAttrs (
>        k: v:
>        let
> -        replaced = lib.replaceStrings [ "_" ] [ "-" ] k;
> +        replaced = builtins.replaceStrings [ "_" ] [ "-" ] k;

[this is where I heard it](https://discourse.nixos.org/t/official-preference-when-multiple-aliases-are-available/69458/2)

> The advice I’ve seen is to prefer lib - assuming you’re developing in a context where using nixpkgs isn’t an unreasonable overhead - since those functions can sometimes be more efficient and let you benefit from improvements over time. This also matters especially in nixpkgs since changes to builtins can be taped over using lib. This only matters rarely, though, I only recall seeing one case where there is a meaningful difference.

But I don't think it's a hard requirement (hence the `quibble:` prefix).
