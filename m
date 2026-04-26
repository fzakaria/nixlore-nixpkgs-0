From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-restic-exporter: Fix cache dir and make it configurable
Date: Sun, 26 Apr 2026 09:30:14 +0000
Message-ID: <513633.rc3143277160@nixpkgs.nixlore.dev>
In-Reply-To: <513633.patch.b5185edd8f1f@nixpkgs.nixlore.dev>
References: <513633@nixpkgs.nixlore.dev> <513633.patch.b5185edd8f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513633#discussion_r3143277160
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
> @@ -158,7 +166,7 @@ in
>          LISTEN_ADDRESS = cfg.listenAddress;
>          LISTEN_PORT = toString cfg.port;
>          REFRESH_INTERVAL = toString cfg.refreshInterval;
> -        RESTIC_CACHE_DIR = "/var/cache/restic-exporter";
> +        RESTIC_CACHE_DIR = "/var/cache/${cfg.cacheDirectory}";

You could use %C here to replace /var/cache.

"Cache directory root	This is either /var/cache (for the system manager) or the path "$XDG_CACHE_HOME" resolves to (for user managers)"
