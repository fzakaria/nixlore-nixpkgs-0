From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapNeovim: symlink treesitter grammars in the wrapper
Date: Sun, 18 Jan 2026 13:38:31 +0000
Message-ID: <479049.rc2702420666@nixpkgs.nixlore.dev>
In-Reply-To: <479049.patch.eadca93f21c3@nixpkgs.nixlore.dev>
References: <479049@nixpkgs.nixlore.dev> <479049.patch.eadca93f21c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479049#discussion_r2702420666
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -343,7 +343,9 @@ let
>  
>            nativeBuildInputs = [ toNvimTreesitterGrammar ];
>  
> -          passthru = grammar.passthru or { };
> +          passthru = (grammar.passthru or { }) // {

quibble: these parentheses aren't needed

```suggestion
          passthru = grammar.passthru or { } // {
```
