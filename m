From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: don't perform postgresql-setup when in standby mode
Date: Thu, 18 Dec 2025 10:07:19 +0000
Message-ID: <469863.rc2630391218@nixpkgs.nixlore.dev>
In-Reply-To: <469863.patch.b67248cd5911@nixpkgs.nixlore.dev>
References: <469863@nixpkgs.nixlore.dev> <469863.patch.b67248cd5911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469863#discussion_r2630391218
X-GitHub-Login: Ma27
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

I think it might be reasonable to print a log message here about why we're exiting.

Also, if I'm reading this correctly, the change would be even simpler by exiting immediately when `standby.signal` exists, right?
