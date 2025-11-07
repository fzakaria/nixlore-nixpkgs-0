From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update AppArmor policies
Date: Fri, 07 Nov 2025 16:49:22 +0000
Message-ID: <443245.rc2504555256@nixpkgs.nixlore.dev>
In-Reply-To: <443245.rc2500932538@nixpkgs.nixlore.dev>
References: <443245@nixpkgs.nixlore.dev> <443245.rc2500932538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443245#discussion_r2504555256
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -207,15 +207,19 @@ in
> [...]
>          include <abstractions/nameservice>
>          include <abstractions/ssl_certs>
>          include <abstractions/golang>
>          include "${pkgs.apparmorRulesFromClosure { name = "miniflux"; } cfg.package}"
> -        r ${cfg.package}/bin/miniflux,
> -        rw /run/miniflux/**,
> +        ${cfg.package}/bin/miniflux r,
> +        @{sys}/kernel/mm/transparent_hugepage/hpage_pmd_size r,

Fixed
