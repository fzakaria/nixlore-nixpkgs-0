From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Switch Prometheus to RFC42
Date: Wed, 14 Jan 2026 19:14:02 +0000
Message-ID: <471743.rc2691712453@nixpkgs.nixlore.dev>
In-Reply-To: <471743.rc2689360443@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev> <471743.rc2689360443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743#discussion_r2691712453
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -1744,6 +131,49 @@ in
> [...]
> +      [ "services" "prometheus" "settings" "rule_files" ]
> +    )
> +    (mkChangedOptionModule
> +      [ "services" "prometheus" "rules" ]
> +      [ "services" "prometheus" "settings" "rule_files" ]
> +      (config: [
> +        (pkgs.writeText "prometheus.rules" (lib.concatStringsSep "\n" config.services.prometheus.rules))
> +      ])

I think in this case, it would only create an empty file when the user explicitly sets the would-be deprecated config `rules = [];`, but it can't hurt, so I did as you suggested.
