From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: don't perform postgresql-setup when in standby mode
Date: Mon, 22 Dec 2025 10:01:20 +0000
Message-ID: <469863.rc2639331667@nixpkgs.nixlore.dev>
In-Reply-To: <469863.rc2638003499@nixpkgs.nixlore.dev>
References: <469863@nixpkgs.nixlore.dev> <469863.rc2638003499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469863#discussion_r2639331667
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -911,6 +911,11 @@ in
>  
>        # Wait for PostgreSQL to be ready to accept connections.
>        script = ''
> +        # If we're in standby mode, don't perform any setup
> +        if [[ -f "${cfg.dataDir}/standby.signal" ]]; then
> +          exit 0

done
