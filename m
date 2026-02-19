From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/man-db: add option to generate cache at runtime
Date: Thu, 19 Feb 2026 07:31:40 +0000
Message-ID: <488395.rc2826098201@nixpkgs.nixlore.dev>
In-Reply-To: <488395.rc2822908209@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev> <488395.rc2822908209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395#discussion_r2826098201
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -273,6 +273,16 @@ in
> [...]
> +        default = false;
> +        description = ''
> +          Whether to generate the manual page index caches at runtime using
> +          a systemd service. Note that this is currently only supported by the
> +          man-db module.
> +        '';
> +      };
> +

I think the rename makes sense. While we're at it, I would also update the fish module to use `man.cache.generateAtRuntime`, which will solve the grievances reported in the [forum](https://discourse.nixos.org/t/slow-build-at-building-man-cache/52365).
