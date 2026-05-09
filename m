From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dawarich: add Prometheus exporter configuration
Date: Sat, 09 May 2026 22:14:59 +0000
Message-ID: <517957.rc3213967406@nixpkgs.nixlore.dev>
In-Reply-To: <517957.patch.74d17e5439ab@nixpkgs.nixlore.dev>
References: <517957@nixpkgs.nixlore.dev> <517957.patch.74d17e5439ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517957#discussion_r3213967406
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -508,6 +513,32 @@ in
> [...]
> +          type = lib.types.port;
> +          default = 9394;
> +        };
> +
> +        metricPrefix = lib.mkOption {
> +          description = "Prefix prepended to the exported metrics";
> +          type = lib.types.str;
> +          default = "ruby_";

Is there any other field in the metrics that can be used to filter them from dawarich? I know that with node_exporter I can filter by `nodename`, at least in Grafana.

If not, I think I'm happy with defaulting this to `dawarich_` even though it's different than upstream. It might make sense to open an issue upstream asking to change the default as well.
