From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Wed, 15 Oct 2025 21:53:56 +0000
Message-ID: <442722.rc2434075858@nixpkgs.nixlore.dev>
In-Reply-To: <442722.rc2426262627@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev> <442722.rc2426262627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#discussion_r2434075858
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1025,6 +1027,95 @@ optionalAttrs allowAliases aliases
> [...]
> +            in
> +            {
> +              inherit rawVim vimOr;
> +            }
> +            // mapAttrs (_name: type: vimOr type) types;
> +        };
> +
> +      generate = name: value: pkgs.writeText name (toVim value);

Tree-sitter I think is an AST generator and would require additional glue code to be a validator, or am I wrong thinking?

Also as this patch is currently intended to be generic, it does not assume it'll be used with `let b:varName = <results>` or _inventively_ injected elsewhere within Vim scripts/plugins/RC/etc files, so I'm not sure that checking results here is gonna be a winning strat.
