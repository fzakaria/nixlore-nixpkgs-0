From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/tests/prometheus-exporters: migrate to nspawn
Date: Sun, 14 Jun 2026 10:37:33 +0000
Message-ID: <531599.rc3409397735@nixpkgs.nixlore.dev>
In-Reply-To: <531599.r4492785406@nixpkgs.nixlore.dev>
References: <531599@nixpkgs.nixlore.dev> <531599.r4492785406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531599#discussion_r3409397735
X-GitHub-Login: Ma27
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

This contains the paths to the keys and not the raw keys then, correct?

If I'm https://github.com/msroest/sabnzbd_exporter/blob/ffd707a13b11f32e798d21e178fb922c7452c144/sabnzbd_exporter.py#L39 correctly, this is not what the software expects.
