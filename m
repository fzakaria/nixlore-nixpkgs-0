From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: don't require DATABASE_URL if not createDatabaseLocally
Date: Sat, 29 Nov 2025 23:14:11 +0000
Message-ID: <466325.rc2573243490@nixpkgs.nixlore.dev>
In-Reply-To: <466325.rc2573151948@nixpkgs.nixlore.dev>
References: <466325@nixpkgs.nixlore.dev> <466325.rc2573151948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466325#discussion_r2573243490
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -64,12 +64,13 @@ in
>                example = "127.0.0.1:8080, 127.0.0.1:8081";
>              };
>              DATABASE_URL = mkOption {
> -              type = types.str;
> -              defaultText = "user=miniflux host=/run/postgresql dbname=miniflux";
> +              type = types.nullOr types.str;
> +              defaultText = "if createDatabaseLocally then \"user=miniflux host=/run/postgresql dbname=miniflux\" else null";

I explicitly do not want to have to set this. The database URL has secrets in it if doing authentication, e.g. a remote DB server.
