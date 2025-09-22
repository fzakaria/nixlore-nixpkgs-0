From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: use freeformType
Date: Mon, 22 Sep 2025 14:14:34 +0000
Message-ID: <443744.rc2368635445@nixpkgs.nixlore.dev>
In-Reply-To: <443744.rc2355850638@nixpkgs.nixlore.dev>
References: <443744@nixpkgs.nixlore.dev> <443744.rc2355850638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443744#discussion_r2368635445
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -44,25 +44,53 @@ in
> [...]
> +                Address to listen on. Use absolute path for a Unix socket.
> +                Multiple addresses can be specified, separated by commas.
> +              '';
> +              example = "127.0.0.1:8080, 127.0.0.1:8081";
> +            };
> +            DATABASE_URL = mkOption {
> +              type = types.str;
> +              default = "user=miniflux host=/run/postgresql dbname=miniflux";

I think that's the best solution, putting the default in `config`
