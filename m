From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lasuite-docs{,-frontend,-collaboration-server}: 4.1.0 -> 4.2.0
Date: Sun, 04 Jan 2026 16:53:42 +0000
Message-ID: <473649.rc2659792504@nixpkgs.nixlore.dev>
In-Reply-To: <473649.patch.cdfc90c4e5b5@nixpkgs.nixlore.dev>
References: <473649@nixpkgs.nixlore.dev> <473649.patch.cdfc90c4e5b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473649#discussion_r2659792504
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -346,6 +346,30 @@ in
> [...]
> +      environment = {
> +        PSQL = "psql --port=${toString config.services.postgresql.settings.port}";
> +      };
> +
> +      # lasuite-docs user cannot create a C function as it is unsafe.
> +      script = ''
> +        $PSQL -d lasuite-docs -c "CREATE OR REPLACE FUNCTION public.immutable_unaccent(regdictionary, text) RETURNS text LANGUAGE c IMMUTABLE PARALLEL SAFE STRICT AS '\$libdir/unaccent', 'unaccent_dict';"
> +      '';

Can this be `serviceConfig.ExecStart` instead or do we need the shell script indirection for some reason?
