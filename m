From: "MEXAHOTABOP" <MEXAHOTABOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 02 Jul 2026 14:25:34 +0000
Message-ID: <535319.rc3513811497@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3513811497
X-GitHub-Login: MEXAHOTABOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
> @@ -63,18 +94,286 @@ in
> [...]
> +                      default = "${config_paths.data_dir}/console.yaml";
> +                      defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_paths.data_dir}/console.yaml";
> +                      description = "The path to the console configuration.";
> +                    };
> +
> +                    online_client.credentials_path = lib.mkOption {
> +                      type = lib.types.nullOr secret_path;
> +                      default = null;

settings.console.enrollKeyFile require this to be not null otherwise crowdsec-setup.service will fail on enrollment
