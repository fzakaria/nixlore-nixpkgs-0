From: "dbast" <dbast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: add Prometheus exporter support
Date: Fri, 19 Jun 2026 08:29:56 +0000
Message-ID: <532714.rc3441225543@nixpkgs.nixlore.dev>
In-Reply-To: <532714.rc3439560023@nixpkgs.nixlore.dev>
References: <532714@nixpkgs.nixlore.dev> <532714.rc3439560023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532714#discussion_r3441225543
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

The NixOS runtime behavior stays opt-in: `services.samba.prometheusExporter.enable` defaults to `false`, so no exporter service, port, firewall rule, or profiling config is enabled unless requested.

The package-level cost is small: one upstream binary/manpage plus `libevent`. A dry-run comparison on `x86_64-linux` showed about `+0.11 MiB` download and `+0.47 MiB` unpacked.

Also, metrics/observability feels like a first-class operational feature rather than a “full Samba” feature. Users of small Samba installs may still want `/metrics`; requiring `samba4Full` would pull in unrelated functionality like LDAP, printing, mDNS, AD DC, regedit, and CephFS just to expose metrics.
