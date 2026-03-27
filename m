From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {riseup,calyx}-vpn: migrate to by-name
Date: Fri, 27 Mar 2026 14:45:50 +0000
Message-ID: <503064.rc3001430055@nixpkgs.nixlore.dev>
In-Reply-To: <503064.rc3000052215@nixpkgs.nixlore.dev>
References: <503064@nixpkgs.nixlore.dev> <503064.rc3000052215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503064#discussion_r3001430055
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitmask-vpn/package.nix b/pkgs/by-name/bi/bitmask-vpn/package.nix
> @@ -5,22 +5,16 @@
> [...]
>    procps,
> -  qtbase,
> -  qtdeclarative,
> -  qtsvg,
> -  qttools,
> -  qtwayland,
> +  qt6Packages,
>    provider ? "riseup",

do you mean to have `provider ? "bitmask"`?
If yes, AFAIK `bitmask` is not the name of a provider, so I think we should either keep "riseup" (the historic provider) or not have any default if this does not break the `by-name` infrastructure, because `bitmask-vpn` is a help builder, not a package per se.
