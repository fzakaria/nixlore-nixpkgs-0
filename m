From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codesnap-nvim: 1.6.3 -> 2.0.0
Date: Wed, 03 Dec 2025 20:32:11 +0000
Message-ID: <467565.rc2586526025@nixpkgs.nixlore.dev>
In-Reply-To: <467565.patch.1c8d0a5332a6@nixpkgs.nixlore.dev>
References: <467565@nixpkgs.nixlore.dev> <467565.patch.1c8d0a5332a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467565#discussion_r2586526025
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/codesnap-nvim/default.nix
> @@ -2,56 +2,68 @@
> [...]
>      in
>      ''
> -      rm -r $out/lua/*.so
> -      cp ${codesnap-lib}/lib/libgenerator.${extension} $out/lua/generator.so
> +      substituteInPlace lua/codesnap/fetch.lua \
> +        --replace-fail \
> +          "local lib_name = get_platform_lib_name()" \
> +          "local lib_name = 'libgenerator.${extension}'" \

This shouldn't have changed, did it? 

> Note: the destination should be generator.so, even on darwin
> https://github.com/mistricky/codesnap.nvim/blob/main/scripts/build_generator.sh

Oh, nvm I see you're replacing the lua code finding the file itself so we don't rely on neovim finding it.
