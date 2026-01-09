From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Fri, 09 Jan 2026 07:17:28 +0000
Message-ID: <475423.rc2675115082@nixpkgs.nixlore.dev>
In-Reply-To: <475423.rc2655482635@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.rc2655482635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2675115082
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -256,10 +381,10 @@ in
> [...]
> -            mkdir -p ${cfg.cache.dataPath}
> -            chown ncps:ncps ${cfg.cache.dataPath}
> +        (lib.optionalString (cfg.cache.storage.s3 == null && cfg.cache.storage.local != "/var/lib/ncps") ''
> +          if ! test -d ${cfg.cache.storage.local}; then
> +            mkdir -p ${cfg.cache.storage.local}
> +            chown ncps:ncps ${cfg.cache.storage.local}
>            fi
>          '')

Oh thanks for the hint! This is now addressed.
