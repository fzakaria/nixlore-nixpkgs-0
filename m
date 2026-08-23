From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-restic-exporter: Fix cache dir and make it configurable
Date: Sun, 23 Aug 2026 12:26:28 +0000
Message-ID: <513633.rc3838490987@nixpkgs.nixlore.dev>
In-Reply-To: <513633.rc3834392233@nixpkgs.nixlore.dev>
References: <513633@nixpkgs.nixlore.dev> <513633.rc3834392233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513633#discussion_r3838490987
X-GitHub-Login: h7x4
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

It would maybe be nice to leave a link to any upstream docs explaining why you should set this, or alternatively leave a sentence or two explaining that the cache can be shared.

Maybe also some example like this, to explicitly state what the value is supposed to be.

```
example = lib.literalExpression ''
  config.systemd.services.restic-backup-example.serviceConfig.CacheDirectory
'';
```
