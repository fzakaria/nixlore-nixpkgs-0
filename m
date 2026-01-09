From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Fri, 09 Jan 2026 08:35:53 +0000
Message-ID: <475423.rc2675311985@nixpkgs.nixlore.dev>
In-Reply-To: <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2675311985
X-GitHub-Login: aciceri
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

Perhaps you want to put this under the same `mkIf`? Perhaps you didn't do it for readability because otherwise the condition would be too complex.

Feel free to ignore this comment.
