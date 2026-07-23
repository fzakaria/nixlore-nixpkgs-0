From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Thu, 23 Jul 2026 17:11:43 +0000
Message-ID: <544859.rc3640000845@nixpkgs.nixlore.dev>
In-Reply-To: <544859.rc3639786338@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev> <544859.rc3639786338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#discussion_r3640000845
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -51,6 +55,9 @@ let
>      set -o allexport # Export the following env vars
>      ${lib.toShellVars env}
>      ${lib.optionalString (cfg.environmentFile != null) "source ${cfg.environmentFile}"}
> +    if [[ -z "''${PAPERLESS_SECRET_KEY:-}" && -f '${secretKeyFile}' ]]; then

Hmm, I'm not fully sure I know what you mean? `secretKeyFile` is a constant defined in the top-level let-clause and thus always set

If the user wants to provide their own key, they need to do so via the `environmentFile`, but for the default location the mount should be guaranteed as it's under dataDir, right?

I suppose we could add a bool option to disable the generator for when you provide a secret in your env file?
