From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Wed, 17 Dec 2025 22:46:05 +0000
Message-ID: <470883.rc2628890805@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2627987625@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2627987625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2628890805
X-GitHub-Login: khaneliman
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

I think it's fair to say `lib` would be preferred *in nixpkgs* where the library itself is created to bandaid / improve the builtins themselves for in tree usage.
