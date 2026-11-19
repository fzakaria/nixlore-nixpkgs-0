From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxibooru: init at 0.9.0; nixos/oxibooru: init at 0.9.0
Date: Thu, 19 Nov 2026 21:50:55 +0000
Message-ID: <533760.rc4635586186@nixpkgs.nixlore.dev>
In-Reply-To: <533760.rc3888199273@nixpkgs.nixlore.dev>
References: <533760@nixpkgs.nixlore.dev> <533760.rc3888199273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533760#discussion_r4635586186
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/oxibooru.nix b/nixos/tests/oxibooru.nix
> @@ -0,0 +1,51 @@
> [...]
> +      { config, ... }:
> +      {
> +        services.postgresql = {
> +          enable = true;
> +          initialScript = pkgs.writeText "init.sql" ''
> +            CREATE USER ${config.services.oxibooru.database.user} WITH PASSWORD '${dbpass}';
> +            CREATE DATABASE ${config.services.oxibooru.database.name} WITH OWNER ${config.services.oxibooru.database.user};
> +          '';

I added a `createLocally` option with a proper PostgreSQL setup
