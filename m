From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {nixos/,}kvrocks: init at 2.15.0
Date: Tue, 17 Mar 2026 16:22:11 +0000
Message-ID: <494568.rc2948009720@nixpkgs.nixlore.dev>
In-Reply-To: <494568.patch.d15f46577cb1@nixpkgs.nixlore.dev>
References: <494568@nixpkgs.nixlore.dev> <494568.patch.d15f46577cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494568#discussion_r2948009720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/kvrocks.nix b/nixos/modules/services/monitoring/prometheus/exporters/kvrocks.nix
> @@ -0,0 +1,23 @@
> [...]
> +  port = 9121;
> +  serviceOpts = {
> +    serviceConfig = {
> +      RestrictAddressFamilies = [ "AF_UNIX" ];
> +      ExecStart = ''
> +        ${lib.getExe pkgs.prometheus-kvrocks-exporter} \
> +          -web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
> +          ${lib.concatStringsSep " \\\n  " cfg.extraFlags}

```suggestion
          ${lib.concatStringsSep " " cfg.extraFlags}
```
I would recommend to go the simple path here and maybe even escape shell args instead.
