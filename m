From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Thu, 25 Jun 2026 17:16:04 +0000
Message-ID: <535319.rc3476278935@nixpkgs.nixlore.dev>
In-Reply-To: <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.patch.54382a56eac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r3476278935
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -63,18 +94,285 @@ in
> [...]
> +                    defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_dir}/notifications";
> +                    description = "Path to directory where configuration files for notification plugins are kept.";
> +                  };
> +
> +                  plugin_dir = lib.mkOption {
> +                    type = lib.types.path;
> +                    default = "${config_paths.config_dir}/plugins";
> +                    defaultText = lib.literalExpression "\${config.services.crowdsec.settings.config.config_paths.data_dir}/plugins";

`default` says something different than `defaultText`, first one is `config_dir`, second one is `data_dir`.
