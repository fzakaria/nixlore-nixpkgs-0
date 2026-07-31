From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 00:39:07 +0000
Message-ID: <547493.rc3687222392@nixpkgs.nixlore.dev>
In-Reply-To: <547493.r4824360554@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.r4824360554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3687222392
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2021,6 +2022,23 @@ assertNoAdditions {
>      ];
>    };
>  
> +  kenjutu = super.kenjutu.overrideAttrs (
> +    old:
> +    let
> +      package = (lib.importTOML "${kenjutu-bin.src}/src-nvim/Cargo.toml").package;

Please, don't do this. Set `pname` and `version` manually instead.
