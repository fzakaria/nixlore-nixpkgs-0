From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-docs: 5.7.0 -> 6.0.4
Date: Sun, 01 Nov 2026 19:56:07 +0000
Message-ID: <572618.rc4437113228@nixpkgs.nixlore.dev>
In-Reply-To: <572618.rc4405816904@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev> <572618.rc4405816904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618#discussion_r4437113228
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -156,9 +184,117 @@ in
> [...]
> +          options = {
> +            POSTGRES = mkOption {
> +              type = types.str;
> +              description = ''
> +                Connection URL to PostgreSQL.
> +                See the [upstream docs on the format](https://github.com/suitenumerique/docs/tree/v6.0.0/src/yhub-server#database-schema-yarn-init-db) for more information.
> +                It's possible to override parameters of this URL via
> +                [the supported environment variables](https://github.com/porsager/postgres/tree/v3.4.9#usage) of the client library.

I think it's still strictly better to be able to set an EnvironmentFile as a secret than having a single DB URL though. It's unfortuante, but IMHO the best we can get out of the ecosystem right now.
