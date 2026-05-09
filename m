From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dawarich: add Prometheus exporter configuration
Date: Sat, 09 May 2026 22:18:22 +0000
Message-ID: <517957.rc3213970819@nixpkgs.nixlore.dev>
In-Reply-To: <517957.patch.74d17e5439ab@nixpkgs.nixlore.dev>
References: <517957@nixpkgs.nixlore.dev> <517957.patch.74d17e5439ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517957#discussion_r3213970819
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -624,6 +655,27 @@ in
> [...]
> +          environment = env;
> +          serviceConfig = {
> +            ExecStart = lib.concatStringsSep [
> +              "${lib.getExe' cfg.package "prometheus_exporter"}"
> +              "--bind ${cfg.prometheus.listenAddress}"
> +              "--port ${cfg.prometheus.port}"
> +              "--prefix ${cfg.prometheus.metricPrefix}"
> +            ];

Can we use `lib.escapeShellArgs` here? Something like
```suggestion
            ExecStart = let
              args = [
                "--bind" cfg.prometheus.listenAddress
                "--port" (toString cfg.prometheus.port)
                "--prefix" cfg.prometheus.metricPrefix
              ];
            in
              "${lib.getExe' cfg.package "prometheus_exporter"} ${lib.escapeShellArgs args}";
```
