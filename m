From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 02:28:51 +0000
Message-ID: <482512.rc2715072290@nixpkgs.nixlore.dev>
In-Reply-To: <482512.patch.ee9fdd67b9cb@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev> <482512.patch.ee9fdd67b9cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#discussion_r2715072290
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -5,164 +5,430 @@
> [...]
> +        TRAEFIK_CERTIFICATESRESOLVERS_<NAME>_ACME_EAB_HMACENCODED=
> +        TRAEFIK_CERTIFICATESRESOLVERS_<NAME>_ACME_EAB_KID=
> +        ```
> +        ::: {.warn}
> +        The traefik static configuration methods (env, CLI, and file) are mutually exclusive.
> +        Rather than setting secret values with the traefik environment variable syntax,
> +        it is recommended to set arbitray environment variables, then reference them with `$VARNAME` in e.g.
> +        {option}`services.traefik.static.settings`.

I'm not sure what formatting shows up on search.nixos.org, but it might be good to include an example of what this looks like:

```nix
services.traefik.static.settings.somesecretvalue = "$SECRETNAME";
```
