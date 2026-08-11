From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 11 Aug 2026 13:33:46 +0000
Message-ID: <535319.rc3758401068@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc3513811497@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc3513811497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3758401068
X-GitHub-Login: TornaxO7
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

May I ask how it can fail? There's a check that it's not null for the setup script?
