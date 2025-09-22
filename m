From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: use freeformType
Date: Mon, 22 Sep 2025 09:14:41 +0000
Message-ID: <443744.rc2367239199@nixpkgs.nixlore.dev>
In-Reply-To: <443744.rc2355850638@nixpkgs.nixlore.dev>
References: <443744@nixpkgs.nixlore.dev> <443744.rc2355850638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443744#discussion_r2367239199
X-GitHub-Login: 999eagle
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

it would also be an option to remove the default here entirely and set `services.miniflux.config.DATABASE_URL = lib.mkIf cfg.createDatabaseLocally (lib.mkDefault ...);` in the `config` part of the module. that would look a lot cleaner while also making this a build-time failure to not configure this
