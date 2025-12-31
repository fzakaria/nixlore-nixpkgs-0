From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Wed, 31 Dec 2025 14:32:05 +0000
Message-ID: <475423.rc2655482635@nixpkgs.nixlore.dev>
In-Reply-To: <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2655482635
X-GitHub-Login: aciceri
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

You may consider using `systemd.tmpfiles.settings` to in order to optionally create this directory in a more declarative fashion.
