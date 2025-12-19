From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: don't perform postgresql-setup when in standby mode
Date: Fri, 19 Dec 2025 09:57:00 +0000
Message-ID: <469863.rc2634458801@nixpkgs.nixlore.dev>
In-Reply-To: <469863.rc2630391218@nixpkgs.nixlore.dev>
References: <469863@nixpkgs.nixlore.dev> <469863.rc2630391218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469863#discussion_r2634458801
X-GitHub-Login: bouk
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

Ah great, I'll make the change
