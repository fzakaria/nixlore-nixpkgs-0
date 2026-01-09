From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Fri, 09 Jan 2026 09:17:30 +0000
Message-ID: <475423.rc2675429144@nixpkgs.nixlore.dev>
In-Reply-To: <475423.rc2675311985@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.rc2675311985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2675429144
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -286,31 +521,61 @@ in
> [...]
>            StateDirectoryMode = "0700";
>          })
> +        (lib.mkIf (cfg.cache.storage.s3 != null && isSqlite && lib.strings.hasPrefix "/var/lib/ncps" dbDir)
> +          {
> +            StateDirectory = "ncps";
> +            StateDirectoryMode = "0700";
> +          }
> +        )

I think it's easier to read this way, happy to change it if you find a better way to write it.
