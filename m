From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: master -> main update
Date: Thu, 25 Dec 2025 02:02:40 +0000
Message-ID: <470883.rc2646433659@nixpkgs.nixlore.dev>
In-Reply-To: <470883.rc2627987625@nixpkgs.nixlore.dev>
References: <470883@nixpkgs.nixlore.dev> <470883.rc2627987625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470883#discussion_r2646433659
X-GitHub-Login: HeitorAugustoLN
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

Done. Changed everything from `builtins` to `lib`
