From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.makeVimPackageInfo: to help deal with plugin dependencies
Date: Mon, 29 Dec 2025 01:49:49 +0000
Message-ID: <474920.rc2650057092@nixpkgs.nixlore.dev>
In-Reply-To: <474920.patch.84c982d44783@nixpkgs.nixlore.dev>
References: <474920@nixpkgs.nixlore.dev> <474920.patch.84c982d44783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474920#discussion_r2650057092
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -93,49 +90,36 @@ let
> [...]
> -          acc: p: if p.config != null then acc ++ [ p.config ] else acc
> -        ) [ ] pluginsNormalized;
> -
>          # a limited RC script used only to generate the manifest for remote plugins
>          manifestRc = "";
> +
> +        # plugin-related information
> +        ppInfo = neovimUtils.makePackpathInfo finalAttrs.plugins;

rename ppInfo to vimPackageInfo
