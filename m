From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/yace: init
Date: Fri, 21 Aug 2026 15:16:51 +0000
Message-ID: <551955.rc3831413114@nixpkgs.nixlore.dev>
In-Reply-To: <551955.rc3815396918@nixpkgs.nixlore.dev>
References: <551955@nixpkgs.nixlore.dev> <551955.rc3815396918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551955#discussion_r3831413114
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/yace.nix b/nixos/modules/services/monitoring/prometheus/exporters/yace.nix
> @@ -0,0 +1,57 @@
> [...]
> +        instance role.
> +      '';
> +    };
> +  };
> +  serviceOpts = {
> +    serviceConfig = {
> +      EnvironmentFile = mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
> +      ExecStart = ''

Collapsed `ExecStart` to a single line — it now builds the argument list and joins it with spaces rather than using a multiline string with `\` continuations, so it no longer looks like a shell script. Thanks for the catch.
