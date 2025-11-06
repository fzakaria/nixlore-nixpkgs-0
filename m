From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update AppArmor policies
Date: Thu, 06 Nov 2025 21:30:13 +0000
Message-ID: <443245.rc2500932538@nixpkgs.nixlore.dev>
In-Reply-To: <443245.patch.af42991dea42@nixpkgs.nixlore.dev>
References: <443245@nixpkgs.nixlore.dev> <443245.patch.af42991dea42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443245#discussion_r2500932538
X-GitHub-Login: tnias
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

Since apparmor 4.0 support for transparent hugepage is included via the
base abstraction.

https://gitlab.com/apparmor/apparmor/-/commit/3844e4522086897fa0ff2f5f049c61cffb845d80

(The line was dropped in https://github.com/NixOS/nixpkgs/pull/444413)
