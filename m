From: "dbast" <dbast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: add Prometheus exporter support
Date: Sat, 20 Jun 2026 07:03:51 +0000
Message-ID: <532714.rc3445611181@nixpkgs.nixlore.dev>
In-Reply-To: <532714.rc3439560023@nixpkgs.nixlore.dev>
References: <532714@nixpkgs.nixlore.dev> <532714.rc3439560023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532714#discussion_r3445611181
X-GitHub-Login: dbast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -46,6 +48,7 @@
>    enablePrinting ? false,
>    cups,
>    enableProfiling ? true,
> +  enablePrometheusExporter ? true,

Thanks, fair point. I agree this is mostly a packaging policy call.

This PR does not enable metrics collection by default: no exporter service, listener, firewall rule, scraping, or persistence is active unless `services.samba.prometheusExporter.enable = true`.

So the default impact is only the extra upstream binary/manpage plus `libevent`; the main Samba service behavior is unchanged.

If maintainers prefer the default `samba4` package to stay smaller, I can also make `enablePrometheusExporter` default to `false` and have the NixOS option require or select an exporter-enabled package.
