From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-clap: don't build xtask
Date: Mon, 11 Aug 2025 14:35:25 +0000
Message-ID: <432828.rc2266982818@nixpkgs.nixlore.dev>
In-Reply-To: <432828.patch.d7d6c0f3429c@nixpkgs.nixlore.dev>
References: <432828@nixpkgs.nixlore.dev> <432828.patch.d7d6c0f3429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432828#discussion_r2266982818
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-clap/default.nix
> @@ -48,6 +48,8 @@ let
>        })
>      ];
>  
> +    cargoBuildFlags = [ "-p maple" ];

quibble: I don't know if there are any conventions for rust packages in nixpkgs, but I prefer the long flag for readability.


```suggestion
    cargoBuildFlags = [ "--package maple" ];
```
