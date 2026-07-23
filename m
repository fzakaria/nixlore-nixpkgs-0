From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 16:36:37 +0000
Message-ID: <544859.rc3639790034@nixpkgs.nixlore.dev>
In-Reply-To: <544859.rc3639786338@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.rc3639786338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3639790034
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -51,6 +55,9 @@ let
>      set -o allexport # Export the following env vars
>      ${lib.toShellVars env}
>      ${lib.optionalString (cfg.environmentFile != null) "source ${cfg.environmentFile}"}
> +    if [[ -z "''${PAPERLESS_SECRET_KEY:-}" && -f '${secretKeyFile}' ]]; then

Also I think we should rather check if secretKeyFile is set as due to boot up race conditions it could be missing and we do not want to roll a new key if the user has other plans.
