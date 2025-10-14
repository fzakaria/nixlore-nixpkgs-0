From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Tue, 14 Oct 2025 02:28:47 +0000
Message-ID: <442722.rc2427753011@nixpkgs.nixlore.dev>
In-Reply-To: <442722.rc2426262627@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev> <442722.rc2426262627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#discussion_r2427753011
X-GitHub-Login: h7x4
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

`tree-sitter-grammars.tree-sitter-vim` seems to already be packaged, we could maybe use that. Alternatively we could package https://github.com/vim-jp/vim-vimlparser. Either way, it should probably have `doCheck` flag, so people can opt out in case the parser does something weird.
