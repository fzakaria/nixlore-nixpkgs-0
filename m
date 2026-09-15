From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hindsight-api: init at 0.8.4
Date: Tue, 15 Sep 2026 17:48:30 +0000
Message-ID: <544604.rc4018565997@nixpkgs.nixlore.dev>
In-Reply-To: <544604.patch.1f27f624970b@nixpkgs.nixlore.dev>
References: <544604@nixpkgs.nixlore.dev> <544604.patch.1f27f624970b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544604#discussion_r4018565997
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/hindsight-api.nix b/nixos/modules/services/misc/hindsight-api.nix
> @@ -0,0 +1,226 @@
> [...]
> +  # breaking alembic. NixOS patches DEFAULT_PGSOCKET_DIR to /run/postgresql.
> +  dbUri =
> +    if cfg.database.uri != null then
> +      cfg.database.uri
> +    else if cfg.database.createLocally then
> +      "postgresql://hindsight-api@/${cfg.database.name}"
> +    else
> +      null;

```suggestion
  dbUri =
    if cfg.database.createLocally then
      "postgresql://hindsight-api@/${cfg.database.name}"
    else
      cfg.database.uri;
```
