From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 19:30:29 +0000
Message-ID: <544859.rc3640837852@nixpkgs.nixlore.dev>
In-Reply-To: <544859.rc3639786338@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.rc3639786338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3640837852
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

A good refresher. Then we should still use -e, in case someone is using a symlink to not overwrite it, but I do not think we need a new option for this.
