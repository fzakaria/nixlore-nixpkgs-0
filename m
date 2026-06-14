From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tests/prometheus-exporters: migrate to nspawn
Date: Sun, 14 Jun 2026 12:18:49 +0000
Message-ID: <531599.rc3409517104@nixpkgs.nixlore.dev>
In-Reply-To: <531599.rc3409397735@nixpkgs.nixlore.dev>
References: <531599@nixpkgs.nixlore.dev> <531599.rc3409397735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531599#discussion_r3409517104
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/sabnzbd.nix b/nixos/modules/services/monitoring/prometheus/exporters/sabnzbd.nix
> @@ -48,23 +49,18 @@ in
> [...]
>  
>        environment = {
>          METRICS_PORT = toString cfg.port;
>          METRICS_ADDR = cfg.listenAddress;
>          SABNZBD_BASEURLS = lib.concatStringsSep "," servers.baseUrl;
> +        SABNZBD_APIKEYS = lib.concatMapStringsSep "," (
> +          key: "/run/credentials/prometheus-sabnzbd-exporter.service/${key.name}"
> +        ) credentials;

Gahhhhh, the test yelled about APIKEY/APIKEYS not being set properly. WIll take a closer look in a bit.
