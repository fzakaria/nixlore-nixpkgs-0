From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-restic-exporter: Fix cache dir and make it configurable
Date: Sat, 22 Aug 2026 07:17:44 +0000
Message-ID: <513633.rc3835497390@nixpkgs.nixlore.dev>
In-Reply-To: <513633.rc3834392233@nixpkgs.nixlore.dev>
References: <513633@nixpkgs.nixlore.dev> <513633.rc3834392233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513633#discussion_r3835497390
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
> @@ -125,6 +125,14 @@ in
>          :::
>        '';
>      };
> +
> +    cacheDirectory = mkOption {

Yes it is possible (and I'm doing it on my own setup), but not automatically IMO. If you have multiple backups configured, you can't know which to configure here. It could also be that the restic module config and the prometheus restic exporter config are for completely different repos, so it doesn't make sense to automatically configure it.
