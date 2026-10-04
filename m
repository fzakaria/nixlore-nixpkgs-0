From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] grafana: 13.1.6 -> 13.2.3
Date: Sun, 04 Oct 2026 13:45:10 +0000
Message-ID: <569875.rc4177912360@nixpkgs.nixlore.dev>
In-Reply-To: <569875.patch.16c9b9b34844@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev> <569875.patch.16c9b9b34844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875#discussion_r4177912360
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -421,9 +421,10 @@ in
> [...]
> -        `grafana-metricsdrilldown-app`, `grafana-lokiexplore-app`, `grafana-exploretraces-app`
> -        and `grafana-pyroscope-app` to this option.
> +        Keep in mind that this overrides any app that Grafana might preinstall.
> +        This affects for instance Grafana Drilldown (`grafana-metricsdrilldown-app`,
> +        `grafana-lokiexplore-app`, `grafana-exploretraces-app` and `grafana-pyroscope-app`),
> +        but also data-sources like `prometheus`, `loki`, `tempo` and `jaeger`.
>        '';
>        example = literalExpression "with pkgs.grafanaPlugins; [ grafana-piechart-panel ]";

```suggestion
      example = literalExpression "with pkgs.grafanaPlugins; [ grafana-piechart-panel prometheus ]";
```
