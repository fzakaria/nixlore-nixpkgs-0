From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/snowflake: init
Date: Fri, 21 Aug 2026 15:17:47 +0000
Message-ID: <552038.rc3831420473@nixpkgs.nixlore.dev>
In-Reply-To: <552038.rc3815324399@nixpkgs.nixlore.dev>
References: <552038@nixpkgs.nixlore.dev> <552038.rc3815324399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552038#discussion_r3831420473
X-GitHub-Login: rhousand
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

Collapsed `ExecStart` to a single line — it now builds the argument list and joins it with spaces rather than using a multiline string with `\` continuations, so it no longer looks like a shell script. Thanks for the catch.
