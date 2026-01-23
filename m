From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Fri, 23 Jan 2026 08:54:35 +0000
Message-ID: <481927.rc2720294493@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.364039cf2804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2720294493
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pdfding.nix b/nixos/modules/services/web-apps/pdfding.nix
> @@ -0,0 +1,484 @@
> [...]
> +        // optionalAttrs (usePostgres && cfg.database.createLocally) {
> +          # Django Uses the unix domain socket
> +          # if host is set to empty see https://docs.djangoproject.com/en/6.0/ref/settings/#host
> +          POSTGRES_HOST = "";
> +        }
> +      )
> +    )
> +  );

This may be a personal opinion, but I find this more readable (also see the [postgresql env var suggestion](https://github.com/NixOS/nixpkgs/pull/481927/changes#r2720274277)):

```nix
  envFile = pkgs.writeText "pdfding.env" (
    lib.pipe envVars [
      (filterAttrs (n: v: v != ""))
      (mapAttrsToList (name: value: "${name}=\"${toString value}\""))
      (concatStringsSep "\n")
    ]
  );
```
