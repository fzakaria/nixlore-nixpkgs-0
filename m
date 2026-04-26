From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-restic-exporter: Fix cache dir and make it configurable
Date: Sun, 26 Apr 2026 11:09:05 +0000
Message-ID: <513633.rc3143383605@nixpkgs.nixlore.dev>
In-Reply-To: <513633.patch.b5185edd8f1f@nixpkgs.nixlore.dev>
References: <513633@nixpkgs.nixlore.dev> <513633.patch.b5185edd8f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513633#discussion_r3143383605
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
> @@ -125,6 +125,14 @@ in
> [...]
>        '';
>      };
> +
> +    cacheDirectory = mkOption {
> +      type = types.str;
> +      default = "restic-exporter";
> +      description = ''
> +        The directory where restic will store cache data below /var/cache.

I would write "in the system cache directory root (/var/cache)", but that's probably overly pedantic.
