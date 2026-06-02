From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: serve assets below `...nginx.location`
Date: Tue, 02 Jun 2026 01:22:30 +0000
Message-ID: <526873.rc3338053091@nixpkgs.nixlore.dev>
In-Reply-To: <526873.patch.ba893d1e4381@nixpkgs.nixlore.dev>
References: <526873@nixpkgs.nixlore.dev> <526873.patch.ba893d1e4381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526873#discussion_r3338053091
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -300,12 +309,27 @@ in
> [...]
> +                  logo = "cgit.png";
> +                }
> +              )
> +            # robots.txt
> +            // lib.optionalAttrs (cfg.nginx.location == "/") {
> +              "= /robots.txt".alias = lib.mkDefault "${cfg.package}/cgit/robots.txt";
> +            }
> +            # Git HTTP backend

This might be my personal preference, but can we rewrite this as a list using *lib.pipe*?
It is very hard to read this compared to a list of transformations IMHO.
