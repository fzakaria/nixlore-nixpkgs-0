From: "proski" <proski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Switch Prometheus to RFC42
Date: Wed, 14 Jan 2026 07:54:27 +0000
Message-ID: <471743.rc2689360443@nixpkgs.nixlore.dev>
In-Reply-To: <471743.patch.a54eaa129136@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev> <471743.patch.a54eaa129136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743#discussion_r2689360443
X-GitHub-Login: proski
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

Please consider using `optionals` to avoid making an empty file.
