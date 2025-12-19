From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: don't perform postgresql-setup when in standby mode
Date: Fri, 19 Dec 2025 08:34:04 +0000
Message-ID: <469863.rc2634189043@nixpkgs.nixlore.dev>
In-Reply-To: <469863.rc2630391218@nixpkgs.nixlore.dev>
References: <469863@nixpkgs.nixlore.dev> <469863.rc2630391218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469863#discussion_r2634189043
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -919,7 +919,20 @@ in
> [...]
> +            set -e
> +            if [[ $exit_status -eq 0 ]]; then
> +                break
> +            fi
> +
> +            # If we're in recovery but we're in standby mode, don't perform any setup
> +            if [[ $exit_status -eq 3 && -f "${cfg.dataDir}/standby.signal" ]]; then
> +                exit 0

I believe, but my memory might be wrong, that the pure fact of "is PG ready to accept connections?" is already baked into "`postgresql.service` is 'ready'". That means the comment above this script is actually wrong / outdated.

Just found the issue where I dug into that: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2439962118 - seems like it should be enough to just exit immediately, imho.
