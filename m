From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethersync: use warnAlias
Date: Sat, 01 Nov 2025 19:24:45 +0000
Message-ID: <457608.rc2483871656@nixpkgs.nixlore.dev>
In-Reply-To: <457608.patch.5843ce3f4549@nixpkgs.nixlore.dev>
References: <457608@nixpkgs.nixlore.dev> <457608.patch.5843ce3f4549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457608#discussion_r2483871656
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
> @@ -73,7 +73,7 @@ mapAliases (
>      easymotion = vim-easymotion;
>      echodoc = echodoc-vim;
>      eighties = vim-eighties;
> -    ethersync = teamtype;
> +    ethersync = lib.warnOnInstantiate "'ethersync' has been renamed to 'teamtype'" teamtype; # Added 2025-10-31

`warnAlias` is only available in `pkgs/top-level/aliases.nix`, but it just uses `lib.warnOnInstantiate` on derivations
