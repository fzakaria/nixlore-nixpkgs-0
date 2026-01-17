From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lasuite-docs{,-frontend,-collaboration-server}: 4.1.0 -> 4.2.0
Date: Sat, 17 Jan 2026 15:59:30 +0000
Message-ID: <473649.rc2701239649@nixpkgs.nixlore.dev>
In-Reply-To: <473649.rc2701237777@nixpkgs.nixlore.dev>
References: <473649@nixpkgs.nixlore.dev> <473649.rc2701237777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473649#discussion_r2701239649
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -346,6 +346,56 @@ in
> [...]
> +        Slice = "system-lasuite-docs.slice";
> +        Type = "oneshot";
> +        User = "postgres";
> +
> +        # lasuite-docs user cannot create a C function as it is unsafe.
> +        ExecStart = ''
> +          ${lib.getExe' config.services.postgresql.package "psql"} --port=${toString config.services.postgresql.settings.port} -d lasuite-docs -c "CREATE OR REPLACE FUNCTION public.immutable_unaccent(regdictionary, text) RETURNS text LANGUAGE c IMMUTABLE PARALLEL SAFE STRICT AS '$libdir/unaccent', 'unaccent_dict';"
> +        '';

Oh, my fault, sorry. Yes, I just overrode the packages using the unstable module. I think also I missed out on a needed patch.
