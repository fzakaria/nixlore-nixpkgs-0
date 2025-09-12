From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Fri, 12 Sep 2025 17:33:14 +0000
Message-ID: <442387.rc2345006444@nixpkgs.nixlore.dev>
In-Reply-To: <442387.patch.80f12557f586@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev> <442387.patch.80f12557f586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#discussion_r2345006444
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
> @@ -100,19 +100,19 @@ let
>        # interfaces
>      ${forEach "  ip-address: " cfg.interfaces}
>  
> -      ip-freebind:         ${yesOrNo cfg.ipFreebind}
> -      hide-version:        ${yesOrNo cfg.hideVersion}
> +      ip-freebind:         ${boolToYesNo cfg.ipFreebind}

This file still has `with lib;` at the top hence this is pulling from `lib` :+1:
