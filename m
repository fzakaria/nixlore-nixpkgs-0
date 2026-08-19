From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/snowflake: init
Date: Wed, 19 Aug 2026 17:37:43 +0000
Message-ID: <552038.rc3815324399@nixpkgs.nixlore.dev>
In-Reply-To: <552038.patch.88ca9d71ab82@nixpkgs.nixlore.dev>
References: <552038@nixpkgs.nixlore.dev> <552038.patch.88ca9d71ab82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552038#discussion_r3815324399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/snowflake.nix b/nixos/modules/services/monitoring/prometheus/exporters/snowflake.nix
> @@ -0,0 +1,94 @@
> [...]
> +      EnvironmentFile = mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
> +      LoadCredential = mkIf (cfg.privateKeyFile != null) [
> +        "snowflake-private-key:${cfg.privateKeyFile}"
> +      ];
> +      ExecStart = ''
> +        ${getExe pkgs.prometheus-snowflake-exporter} \
> +          ${concatStringsSep " \\\n  " args}
> +      '';

That is not a script, but a single line we exec. Maybe we put this onto one line or use script instead.
